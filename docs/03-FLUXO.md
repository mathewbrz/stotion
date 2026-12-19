# Stotion — Fluxo do App

Versão: 1.3 — 18/12/2026
Status: **EM CONSTRUÇÃO** — escopo atual: apenas a tela principal Hábitos.

> Alteração de escopo: não existe tela Hábitos separada nem abas. Tudo fica na tela principal, chamada **Hábitos**. O formulário de criação será detalhado depois. Agora o foco é a tela principal.

## 1. Navegação (atual)

- Tela principal única: **Hábitos**.
- O app abre direto nela.
- Formulário de criação e edição: existe como destino, mas o fluxo dele fica **em construção**.
- Abas: removidas.
- Boas-vindas / tutorial de primeira abertura: **futuro** (em construção). Vai coletar o nome da pessoa.

## 2. Tela principal Hábitos

Elementos, de cima para baixo:

1. **Cabeçalho**:
   - **Saudação com o nome**: "Bom dia, Ana" (5h a 11h59), "Boa tarde, Ana" (12h a 17h59), "Boa noite, Ana" (18h a 4h59). A hora é a local do aparelho.
   - Sem nome salvo: mostra só "Bom dia", "Boa tarde" ou "Boa noite".
   - O nome é salvo no aparelho, sem login. Ele será pedido na tela de boas-vindas / tutorial da primeira abertura (futura).
   - Título "Hábitos" logo abaixo ou ao lado da saudação.
   - A saudação se atualiza ao abrir ou retomar o app.
2. **Seletor de dia**: faixa horizontal com os 7 dias da semana atual (Seg a Dom) e o número da data. Ex.: "Seg 14 · Ter 15 · ... · Dom 20".
   - O dia de hoje vem destacado.
   - O dia selecionado fica marcado de forma clara.
   - Dias futuros: aparecem, mas não permitem check-in (proposta).
   - Tocar em um dia muda a lista para os hábitos agendados naquele dia.
3. **Lista de hábitos do dia selecionado**, na ordem de criação. Cada item mostra:
   - nome do hábito;
   - caixa de check-in: vazada (não feito) ou marcada (feito) para o dia selecionado;
   - streak atual (ex.: "Sequência: 3").
4. **Botão +** para criar hábito.

Ações:

- Tocar no item ou na caixa marca o check-in do dia selecionado. Tocar de novo desmarca. Sem confirmação.
- Em dia passado, marcar ou desmarcar recalcula o streak na hora.
- Edição do hábito: fica em construção junto com o formulário. Proposta: toque e segurar no item.

Estados vazios:

- Nenhum hábito criado: "Você ainda não tem hábitos" + botão **Criar primeiro hábito**.
- Hábitos existem, mas nenhum é do dia selecionado: "Nenhum hábito neste dia" + orientação para escolher outro dia ou criar hábito.

## 3. Regras de tempo

- O dia de hoje é a data local do aparelho.
- Ao abrir ou voltar para o app, a data e a faixa de dias são recalculadas, e a seleção volta para hoje (proposta).
- Se o dia virar com o app aberto, a tela atualiza quando o app volta para a frente.
- A faixa mostra apenas a semana atual. Navegar para semanas anteriores fica para depois (proposta).

## 4. Fluxos principais (atual)

- **Primeiro uso:** tela Hábitos vazia → Criar primeiro hábito → Formulário (em construção) → Salvar → lista de hoje com o hábito novo.
- **Check-in de hoje:** tela Hábitos → toque no hábito → caixa marcada e streak atualizado. Toque de novo desmarca.
- **Check-in de dia passado:** tela Hábitos → tocar no dia no seletor → toque no hábito → check-in marcado e streak recalculado.
- **Trocar de dia:** toque em outro dia no seletor → lista muda para os hábitos daquele dia.

## 5. Erros e limites

- Falha ao gravar no banco: aviso "Não foi possível salvar. Tente novamente." e a tela é mantida.
- Sem permissões do sistema, sem conta e sem tutorial na versão atual.
- Nome longo quebra em até duas linhas na lista. Nome da pessoa muito longo no cabeçalho quebra em até duas linhas, com reticências.

## 6. Em construção (a definir depois)

- Tela de boas-vindas / tutorial da primeira abertura, com a pergunta "Como você quer ser chamado?".
- Formulário de criação de hábito (campos, validade, etapas).
- Formulário de edição e exclusão de hábito.
- Acesso ao formulário de edição a partir da tela principal.
- Navegação para semanas anteriores.

## 7. Fora da versão 1

Tutorial, login, lembretes, metas numéricas, calendário/gráficos, arquivar sem excluir, reordenar hábitos e tema claro.

## 8. Decisões propostas para aprovação (tela principal)

- Saudação com o nome conforme a hora: "Bom dia, Ana", "Boa tarde, Ana" ou "Boa noite, Ana". Sem nome salvo, só a saudação.
- Nome pedido no tutorial de primeira abertura (futuro) e guardado no aparelho.
- Seletor de dia em faixa horizontal com os 7 dias da semana atual.
- Dias futuros aparecem, mas não aceitam check-in.
- Ao abrir ou retomar o app, o dia selecionado volta para hoje.
- Edição por toque e segurar no item (proposta, em construção).
