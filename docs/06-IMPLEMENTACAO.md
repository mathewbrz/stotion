# Stotion — Plano de Implementação

Versão: 1.0 — 18/12/2026
Status: em aprovação

## 1. Visão geral

O app será construído em fases curtas, na ordem abaixo. Cada fase termina com um critério de pronto verificável. Nenhum código foi escrito antes deste plano.

Base: Flutter (stable) + Dart, `provider`, `sqflite`, `intl`, `flutter_lints`. Arquitetura em 3 camadas (apresentação, domínio, dados). Esquema do banco conforme o doc 5. Visual conforme o doc 4.

## 2. Antes de começar

| Pendência | Dono | Impacto se faltar |
| --- | --- | --- |
| Enviar a tela de referência visual | Usuário | A fase 3 usa o visual atual do doc 4 e pode ser ajustada depois |
| Fechar o doc 3: formulário de criação/edição/exclusão, acesso à edição e tutorial do nome | Usuário + assistente | Adia a fase 5; as fases 0 a 4 seguem sem isso |
| Definir ícone do app | Usuário + assistente | Adia só a fase 6 (entrega final) |

Fontes e arquivos da Xmind (TTF + licença OFL 1.1) entram na fase 0. Baixar da fonte oficial e registrar a licença no repositório.

## 3. Fases

### Fase 0 — Base do projeto

- Criar o projeto Flutter com ID `com.mathewbrz.stotion`, nome exibido "Stotion", Android mínimo API 26.
- `pubspec.yaml` com as dependências do TRD (`sqflite`, `path`, `provider`, `intl`; `flutter_test`, `flutter_lints`).
- Estrutura `lib/` em 3 camadas: `apresentacao/`, `dominio/`, `dados/`, mais `tema/` com cores, tipografia e `ThemeData` escuro fixo.
- Embutir a fonte Xmind e a licença OFL.
- Remover o código de exemplo do Flutter.

Pronto quando: `flutter analyze` sem erros; `flutter test` roda; app abre com tema escuro e sem permissões extras; o workflow `apk.yml` deixa de ignorar o build e gera o primeiro APK.

### Fase 1 — Domínio

- Modelos de hábito e check-in.
- Máscara de dias (`days_mask`): ligar, desligar, testar dia agendado.
- Validação de hábito: nome 1–40 aparado, sem duplicado (ignorando maiúsculas), pelo menos 1 dia.
- Lista de hábitos de um dia, em ordem de criação.
- Cálculo de streak atual e melhor streak, conforme a seção 7 do doc 5.
- Saudação pela hora local: 5h–11h59, 12h–17h59, 18h–4h59.

Pronto quando: testes unitários de todas as regras passam, incluindo casos de borda (hoje não agendado, hoje agendado sem check-in, editar dias, marcar dia passado).

### Fase 2 — Dados

- Banco `stotion.db` versão 1 com `habits`, `checkins` e `settings`.
- Repositório com as operações de leitura e gravação do doc 5, chaves estrangeiras ativadas e transações.
- Mapeamento de falha de banco para erro comum, sem detalhe técnico.

Pronto quando: criar, ler, editar e excluir hábito e marcar/desmarcar check-in funcionam; excluir hábito apaga os check-ins; nome repetido é recusado; os dados continuam depois de fechar e abrir o app.

### Fase 3 — Tela principal (visual)

- Fundo com pontos fixo atrás do conteúdo.
- Cabeçalho: saudação (com ou sem nome) e título "Hábitos".
- Seletor de dia: 7 dias da semana atual, hoje com ponto, selecionado com destaque, futuro com 40% de opacidade e sem toque.
- Lista de cards com caixa de check-in e "Sequência: N"; card feito com borda de destaque e nome a 70%.
- Botão + flutuante.
- Estados vazios (nenhum hábito / nenhum hábito no dia).
- SnackBar de erro.
- Seletor e cabeçalho fixos; só a lista rola.

Pronto quando: testes de widget dos estados (carregado, vazio geral, vazio do dia, feito/não feito, futuro bloqueado) passam e a tela confere com o doc 4 (ou com a tela de referência, se já enviada).

### Fase 4 — Tela principal (dados e ações)

- `ChangeNotifier` (provider) ligado ao repositório.
- Abrir ou retomar o app: recalcular data, faixa da semana e saudação; seleção volta para hoje.
- Tocar no dia muda a lista; tocar no card alterna o check-in e recalcula o streak na hora.
- Erro de gravação: SnackBar e estado anterior mantido.

Pronto quando: os fluxos principais do doc 3 funcionam no aparelho; check-in de hoje e de dia passado; futuro não aceita toque; dados persistem após fechar, abrir e reiniciar.

### Fase 5 — Criar, editar e excluir hábito (e nome)

- Depende de fechar o doc 3 (formulário, acesso à edição por toque e segurar, confirmação de exclusão) e do tutorial do nome.
- Formulário de criação e edição ligado ao domínio e ao repositório.
- Exclusão com confirmação, apagando histórico.

Pronto quando: criar, editar e excluir hábito funcionam sem ajuda; regras de nome e dias valem no formulário; streak recalcula ao editar dias.

### Fase 6 — Polimento e entrega

- Acessibilidade: rótulos de leitor de tela, contraste AA, alvo de toque 48 x 48, texto do sistema até 1,3x sem cortar.
- Animações de 150 ms (caixa de check-in e seleção de dia).
- Ícone do app e nome final.
- Checklist do PRD (seção 7).
- Teste do APK em Android 8.0 ou superior.

Pronto quando: checklist do PRD aprovado, APK instala e roda em Android 8+, e a versão de teste está publicada em `test-builds`.

## 4. Testes

| Tipo | O que cobre |
| --- | --- |
| Unitário (domínio) | streak atual e melhor, validação de nome e dias, hábitos do dia, máscara de dias, saudação pela hora |
| Widget | tela Hábitos: seletor, card, check-in, vazios, futuro bloqueado, SnackBar de erro |
| Manual no aparelho | persistência após fechar e reiniciar, instalação em Android 8+, leitor de tela, texto 1,3x |

Sem cobertura mínima obrigatória na versão 1 (TRD). `flutter analyze` sem erros em toda entrega.

## 5. Branches e entregas

- **`test-builds`:** cada push gera pré-release `test-<data>-<run>` com o APK de teste. É onde cada fase vai para teste.
- **`main`:** cada push gera Release `v1.0.<run>` com `stotion-<versão>.apk`. Só recebe fase considerada pronta.
- Versão do app: `build-name` = `1.0.<run>`, `build-number` = `<run>` do GitHub Actions.
- O workflow `apk.yml` já existe e roda sozinho a cada commit.

## 6. Ordem resumida

| Fase | Entrega | Critério principal |
| --- | --- | --- |
| 0 | Projeto + tema + fonte + APK | `analyze` limpo e primeiro APK gerado |
| 1 | Regras de domínio | Testes unitários passando |
| 2 | Banco local + repositório | Dados persistem e regras de gravação valem |
| 3 | Tela Hábitos visual | Widget tests e conferência visual |
| 4 | Tela Hábitos ligada ao banco | Fluxos principais funcionando no aparelho |
| 5 | Formulário criar/editar/excluir + nome | Fluxos completos do PRD |
| 6 | Polimento e entrega | Checklist do PRD e APK em teste |

## 7. Riscos e cuidados

- **Sem backup:** dados só no aparelho; desinstalar apaga. Já comunicado no PRD.
- **Mudança de dia com o app aberto:** atualizar ao retomar; testar a virada de data.
- **Editar dias:** recalcula streak pelos dias atuais; não apagar check-ins antigos.
- **Fonte Xmind:** licença OFL 1.1 vai junto no repositório; troca de fonte é só arquivo e família no tema.
- **Tela de referência:** se chegar depois da fase 3, o visual é ajustado no tema e nos widgets, sem mexer no domínio nem no banco.

## 8. Decisões propostas para aprovação

- Construção em 7 fases (0 a 6), na ordem acima, cada uma com critério de pronto.
- Fases 0 a 4 saem sem depender do formulário e do tutorial; fase 5 espera fechar o doc 3.
- Cada fase vai primeiro para `test-builds`; `main` recebe quando estiver pronta.
- Testes: unitários no domínio, widget na tela e roteiro manual no aparelho. Sem cobertura mínima.
- Tela de referência do usuário pode ajustar o visual na fase 3 ou depois.
