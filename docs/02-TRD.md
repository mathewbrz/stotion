# Stotion — TRD (Requisitos Técnicos)

Versão: 1.2 — 18/12/2026
Status: aprovado com revisão

## 1. Base já decidida

- Plataforma: Android nativo.
- Linguagem e framework: Flutter + Dart.
- Sem web, sem iOS, sem desktop.
- Dados só no aparelho. Sem login. Sem pagamento. Sem analytics.
- Idioma: português do Brasil.
- Visual: tema escuro fixo na versão 1. Modo claro fica para o futuro.
- Tela principal única chamada Hábitos.

## 2. Peças do app

| Peça | Escolha | Por quê |
| --- | --- | --- |
| Framework | Flutter (canal stable) + Dart | Já decidido. Um código para Android e bom desempenho nativo. |
| Estado da tela | `provider` com `ChangeNotifier` | Simples, maduro e suficiente para um app de uma tela principal. |
| Banco local | `sqflite` (SQLite) | Dados estruturados (hábitos e check-ins), consultas por data e transações. |
| Datas | `intl` | Formatar datas e nomes de dias em pt-BR. |
| Ícones | `Material Icons` (embutido) | Sem pacote extra. |
| Tema | `ThemeData` escuro fixo, sem alternância | Decisão do PRD. |
| Notificações | Fora do MVP | Lembretes ficam para a versão futura. |
| Login / autenticação | Nenhum | Decisão do PRD: dados só no aparelho. |
| Pagamento | Nenhum | App grátis na versão 1. |
| Hospedagem | Nenhuma (app offline) | Distribuição do APK por GitHub Releases do repo público. |
| CI | GitHub Actions | Workflow `apk.yml` já criado: gera APK a cada commit. |
| Integrações externas | Nenhuma | Sem rede, sem SDK de terceiros, sem rastreamento. |

## 3. Alternativas e custo-benefício

- **Banco:** `sqflite` contra `drift` contra `hive`.
  `sqflite` é simples e direto para poucas tabelas. `drift` dá mais segurança de tipos e migrações, mas adiciona geração de código. `hive` não é SQL e complica consultas por data. Escolha: `sqflite`.
- **Estado:** `provider` contra `riverpod` contra `bloc`.
  `provider` resolve com pouco código e é fácil de entender. `riverpod` e `bloc` são melhores em apps grandes, mas não são necessários aqui. Escolha: `provider`.
- **Distribuição:** GitHub Releases contra Google Play.
  Releases é grátis, imediato e já está no workflow. Play Store exige conta, revisão e assinatura própria; fica para depois. Escolha: GitHub Releases.

## 4. Requisitos técnicos

### Android

- Android mínimo: 8.0 (API 26), conforme o PRD. API alvo: a padrão do Flutter stable.
- ID do app (applicationId): `com.mathewbrz.stotion`.
- Nome exibido: Stotion.
- Permissões: nenhuma além das padrão. Sem internet.

### Tema e visual

- Tema escuro fixo na versão 1 (`ThemeData` escuro, `darkTheme`), sem opção de troca.
- Cores e estilos ficam centralizados no tema do app, para permitir modo claro no futuro.
- Modo claro fica fora da versão 1.

### Arquitetura

Arquitetura em 3 camadas simples dentro de `lib/`:

1. **Apresentação** — telas, widgets e `ChangeNotifier`.
2. **Domínio** — regras puras em Dart: cálculo de streak e validação de hábito. Sem Flutter e sem banco.
3. **Dados** — repositório e banco SQLite (`sqflite`).

Regra: a regra de streak e de data fica na camada de domínio, testável sem aparelho.

### Dependências

- Produção: `sqflite`, `path`, `provider`, `intl`.
- Desenvolvimento: `flutter_test`, `flutter_lints`.
- Nada além disso sem necessidade aprovada.

### Dados e persistência

- Banco SQLite local no diretório do app.
- Tabelas: `habits` e `checkins` (detalhadas no documento 5).
- Check-in é identificado por hábito + data (`AAAA-MM-DD`). Aceita hoje e dias passados; não aceita datas futuras.
- Migrações: número de versão do banco e script de atualização desde a versão 1.
- Data local do aparelho.
- Sem backup e sem exportação na versão 1.

### Qualidade

- `flutter analyze` sem erros.
- Testes unitários para streak, validação de nome e cálculo de "hábitos de hoje".
- Testes de widget para os fluxos principais.
- Sem cobertura mínima obrigatória na versão 1.

### Build e entrega

- `main`: cada push gera Release `v1.0.<run>` com `app-release.apk` renomeado para `stotion-<versão>.apk`.
- `test-builds`: cada push gera pré-release `test-<data>-<run>` com o APK de teste.
- Versão do app: `build-name` = `1.0.<run>`, `build-number` = `<run>` do GitHub Actions.
- Assinatura: chave de debug do Flutter na versão 1, suficiente para instalar por fora da Play Store. Chave própria fica para publicação na Play Store.

### Fora do escopo técnico da versão 1

- Modo claro, notificações locais, banco remoto, API, sincronização, autenticação, pagamento, analytics e flavors.

## 5. Decisões aprovadas

- `sqflite` + `provider` + `intl`, com `flutter_lints`.
- ID do app `com.mathewbrz.stotion`.
- Arquitetura em 3 camadas simples.
- Assinatura com chave de debug na versão 1.
- Distribuição só por GitHub Releases do repo público.
- Tema escuro fixo na versão 1; modo claro no futuro.
