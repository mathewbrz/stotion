# Stotion — Esquema do Back-end

Versão: 1.0 — 18/12/2026
Status: em aprovação

## 1. Escopo e aviso de nome

O Stotion não tem servidor. Não há API, login, conta, nuvem, sincronização nem rede.

Neste documento, "back-end" significa a **camada de dados local**: o banco SQLite no aparelho, via `sqflite`, e as regras de leitura e gravação usadas pelo app. O banco fica no diretório privado do app.

- Sem permissão de internet.
- Sem backup e sem exportação na versão 1.
- Desinstalar o app apaga o banco e todos os dados.

## 2. Arquivo e versão do banco

| Item | Valor |
| --- | --- |
| Tecnologia | SQLite via `sqflite` (já decidido no TRD) |
| Nome do arquivo | `stotion.db` |
| Local | `getDatabasesPath()` do `sqflite` (área privada do app) |
| Versão do esquema | 1 |
| Criação | Na primeira abertura, quando o banco ainda não existe |
| Chaves estrangeiras | Ativadas em toda conexão (`PRAGMA foreign_keys = ON`) |
| Fuso | Datas de check-in usam a data local do aparelho |

## 3. Tabelas

São 3 tabelas: `habits`, `checkins` e `settings`.

### 3.1 `habits`

Um registro por hábito criado.

| Coluna | Tipo | Regra | Para que serve |
| --- | --- | --- | --- |
| `id` | INTEGER | Chave primária, autoincremento | Identificador interno e ordem da lista |
| `name` | TEXT | Obrigatório, 1 a 40 caracteres depois de aparar os espaços | Nome do hábito |
| `days_mask` | INTEGER | Obrigatório, de 1 a 127 | Dias da semana agendados |
| `created_at` | TEXT | Obrigatório, data e hora em UTC (ISO 8601) | Ordem de criação e auditoria |
| `updated_at` | TEXT | Obrigatório, data e hora em UTC (ISO 8601) | Última edição |

**`days_mask`:** um número de 7 bits, um bit por dia da semana. Segunda = 1, Terça = 2, Quarta = 4, Quinta = 8, Sexta = 16, Sábado = 32, Domingo = 64. Pelo menos um bit ligado (por isso o mínimo é 1). Exemplo: Seg, Qua e Sex = 1 + 4 + 16 = 21. É simples de consultar ("o dia está agendado?") e de gravar.

**Ordem da lista:** a lista usa `id` crescente, que é a ordem de criação (regra do PRD).

**Nome único:** o índice único na coluna `name` com comparação sem diferenciar maiúsculas (`COLLATE NOCASE`) impede dois hábitos com o mesmo nome, ignorando maiúsculas e minúsculas. A validação também roda na camada de domínio, antes de gravar, para dar a mensagem certa. O nome é aparado (sem espaços no início e no fim) antes de validar e salvar.

**Exclusão:** é exclusão de verdade. O hábito e os check-ins dele saem do banco, dentro de uma transação. O `ON DELETE CASCADE` na tabela `checkins` apaga os check-ins junto.

### 3.2 `checkins`

Um registro por hábito feito em um dia.

| Coluna | Tipo | Regra | Para que serve |
| --- | --- | --- | --- |
| `habit_id` | INTEGER | Obrigatório, chave estrangeira para `habits(id)` com exclusão em cascata | Hábito marcado |
| `date` | TEXT | Obrigatório, data local no formato `AAAA-MM-DD` | Dia do check-in |
| `created_at` | TEXT | Obrigatório, data e hora em UTC (ISO 8601) | Momento em que foi marcado |

- Chave primária composta: `habit_id` + `date`. Assim não existe check-in duplicado para o mesmo hábito no mesmo dia.
- Índice extra em `date`, para buscar os check-ins de um dia ou de uma semana.
- Check-in é sim ou não: marcar insere o registro; desmarcar apaga o registro. Não existe coluna de "feito" nem histórico de alterações.
- Só existe check-in para dia agendado e para hoje ou passado. O app valida isso antes de gravar (regras na seção 5).

### 3.3 `settings`

Pares de chave e valor para preferências simples do aparelho.

| Coluna | Tipo | Regra | Para que serve |
| --- | --- | --- | --- |
| `key` | TEXT | Chave primária | Nome do ajuste |
| `value` | TEXT | Obrigatório | Valor do ajuste |

Chaves da versão 1:

| Chave | Valor | Observação |
| --- | --- | --- |
| `user_name` | Texto, 1 a 40 caracteres, aparado | Nome da saudação ("Bom dia, Ana"). Opcional: sem a chave, a saudação aparece sem nome |

A tabela `settings` já existe na versão 1 mesmo com o tutorial fora do MVP. Assim, quando o tutorial de primeira abertura entrar, ele só grava `user_name` e não precisa de migração.

## 4. Datas e horas

- **`date` do check-in:** data local do aparelho, formato `AAAA-MM-DD`. Ordena como texto e não depende de fuso.
- **`created_at` e `updated_at`:** data e hora em UTC, formato ISO 8601. Servem só para auditoria e ordem; a tela não mostra esses campos.
- **Hoje:** é a data local do aparelho no momento da leitura. O app recalcula ao abrir ou retomar.
- **Dia futuro:** data local maior que hoje. Não aceita check-in.

## 5. Regras de gravação

Valem na camada de domínio (validação pura) e são repetidas na camada de dados como proteção.

### Criar hábito
- Nome obrigatório, de 1 a 40 caracteres depois de aparar os espaços.
- Nome não pode repetir outro hábito (sem diferenciar maiúsculas).
- Pelo menos 1 dia da semana marcado (`days_mask` de 1 a 127).
- Grava também `created_at` e `updated_at`.

### Editar hábito
- Mesmas regras de nome e dias, ignorando o próprio hábito na checagem de nome repetido.
- Os check-ins antigos são mantidos, mesmo os de dias que deixaram de ser agendados.
- Atualiza `updated_at`.
- O streak atual e o melhor streak passam a ser calculados pelos dias atuais do hábito (regra do PRD).

### Excluir hábito
- Pede confirmação na tela (fluxo do app).
- Apaga o hábito e os check-ins dele em uma transação.

### Marcar check-in
- Só para hábito existente.
- Só para dia agendado no hábito (`days_mask`).
- Só para hoje ou dia passado.
- Se já existe, não duplica.
- Recalcula o streak na tela na hora.

### Desmarcar check-in
- Apaga o registro do hábito naquele dia, se existir.
- Recalcula o streak na tela na hora.

### Salvar o nome da pessoa (quando o tutorial existir)
- Apara os espaços.
- Guarda de 1 a 40 caracteres. vazio ou só espaços remove a chave.

## 6. Regras de leitura

- **Hábitos de um dia:** todos os hábitos cujo bit do dia da semana está ligado em `days_mask`, em ordem de `id` (criação).
- **Check-ins de um dia:** registros de `checkins` com `date` igual ao dia escolhido.
- **Check-ins de um hábito:** todos os registros do hábito, para calcular streak atual e melhor streak.
- **Check-in de hoje ou do dia selecionado:** busca o par hábito + data, para desenhar a caixa marcada.
- **Dias da semana atual:** a faixa do seletor é montada em memória (segunda a domingo da semana de hoje), sem consulta ao banco.
- **Nome da pessoa:** lê `settings` na chave `user_name`. Se não existir, a saudação fica sem nome.
- **Próximo id (ordem):** não precisa de consulta extra; a ordem é o `id`.

## 7. Cálculo de streak

O streak não é gravado no banco. Ele é calculado na camada de domínio, a partir de `days_mask` e das datas de check-in do hábito. Assim nunca fica desatualizado quando o usuário edita dias ou marca um dia passado.

### Sequência atual
1. Ponto de partida: hoje.
2. Se hoje é agendado e ainda não tem check-in, começa a contar de ontem (o streak de ontem continua valendo até o fim do dia).
3. Se hoje é agendado e tem check-in, conta hoje.
4. Se hoje não é agendado, começa do último dia agendado antes de hoje.
5. Anda para trás, um dia por vez:
   - dia não agendado: ignora e continua;
   - dia agendado com check-in: soma 1 e continua;
   - dia agendado sem check-in: para.
6. O resultado é o número somado.

### Melhor sequência
1. Usa a mesma regra da sequência atual, mas olha todo o histórico.
2. Começa do primeiro dia agendado com check-in, em ordem crescente.
3. Percorre os dias agendados até hoje: check-in soma 1; dia agendado sem check-in zera a contagem corrente. Dias não agendados são ignorados.
4. O maior valor atingido é o melhor streak.
5. Como a regra usa os dias atuais do hábito, editar os dias recalcula os dois streaks.

## 8. Migrações

- Versão atual do esquema: 1.
- O banco abre com a versão 1 e roda a criação das 3 tabelas e dos índices na primeira abertura.
- Toda mudança futura no esquema sobe a versão em 1 e ganha um passo de migração que transforma o banco da versão anterior na nova, sem perder dados.
- O tutorial futuro não exige migração, porque `settings` já existe.

## 9. Erros e transações

- Toda gravação que mexe em mais de uma tabela roda em transação: ou grava tudo, ou nada.
- Falha de banco (disco cheio, arquivo corrompido, constraint violada) vira um erro comum que a tela traduz para "Não foi possível salvar. Tente novamente."
- Nenhum detalhe técnico do banco aparece para o usuário.
- A tela mantém o estado anterior quando a gravação falha.

## 10. Privacidade e segurança

- Sem criptografia na versão 1: os dados ficam na área privada do app, que só o app acessa. O conteúdo é nome de hábito e nome da pessoa.
- Sem envio de dados para fora.
- Sem cópia em nuvem.

## 11. Camadas (resumo)

1. **Apresentação:** tela e `ChangeNotifier` (provider). Pede dados e ações ao repositório.
2. **Domínio:** regras puras em Dart — calcular hábitos do dia, validar hábito e nome, calcular streak atual e melhor streak. Não conhece Flutter nem banco.
3. **Dados:** repositório e banco `sqflite`. Só ele fala com o SQLite.

## 12. Decisões propostas para aprovação

- Nenhum servidor: "back-end" é o banco SQLite local (`stotion.db`, versão 1).
- Três tabelas: `habits`, `checkins` e `settings`.
- `habits`: `id`, `name`, `days_mask` (bits Seg a Dom), `created_at`, `updated_at`. Nome único sem diferenciar maiúsculas.
- `checkins`: chave `habit_id` + `date` (`AAAA-MM-DD` local), exclusão em cascata, índice em `date`.
- `settings`: chave e valor; `user_name` já previsto na versão 1.
- Streak calculado na hora, nunca gravado.
- Exclusão de hábito é definitiva, com confirmação na tela.
- Sem criptografia, sem backup e sem exportação na versão 1.
