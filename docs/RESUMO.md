# Stotion — Resumo dos 6 documentos

18/12/2026 — 1 página

## O que é

Habit tracker Android nativo, em Flutter + Dart, em português do Brasil. Grátis, sem anúncios, sem login e sem nuvem. Os dados ficam só no aparelho.

## Decisões principais

| Documento | Decisões |
| --- | --- |
| 1. PRD | Tela principal única **Hábitos**. Hábitos com nome (1–40 caracteres, sem duplicado) e dias da semana escolhidos. Check-in sim/não por hábito e dia, inclusive em dias passados; dia futuro não aceita. Streak atual e melhor streak; editar dias recalcula pelos dias atuais e mantém check-ins antigos. Sem metas numéricas, lembretes, modo claro, conta, nuvem, backup e analytics na v1. |
| 2. TRD | Flutter stable + Dart; `provider` (ChangeNotifier), `sqflite`, `path`, `intl`, `flutter_lints`. Arquitetura em 3 camadas: apresentação, domínio e dados. ID `com.mathewbrz.stotion`; Android mínimo 8.0 (API 26); sem permissões extras. Tema escuro fixo. APK assinado com chave de debug, distribuído por GitHub Releases. |
| 3. Fluxo | Sem abas. Cabeçalho com saudação ("Bom dia, Ana" / "Boa tarde" / "Boa noite") e título "Hábitos"; sem nome salvo, só a saudação. Seletor horizontal dos 7 dias da semana atual; hoje com ponto, dia selecionado destacado, futuro bloqueado. Lista de cards do dia com check-in e "Sequência: N"; tocar alterna sem confirmação. Botão +. Ao abrir ou retomar, a seleção volta para hoje. Formulário, tutorial e semanas anteriores ainda em construção. |
| 4. Design | Fundo `#0E1116` com grade de pontos fixa (`#2A303B` a 60%, 1 px a cada 24 px). Card `#171B22`, borda `#2A303B`, texto `#F2F4F8`, secundário `#9AA3B2`, destaque `#4ADE80`, erro `#F87171`. Fonte Xmind embutida (OFL 1.1). Saudação 28 Bold, nome do hábito 16 Medium, streak 13. Raio 16 no card, alvo de toque 48 x 48, contraste AA, texto do sistema até 1,3x. A tela de referência do usuário pode ajustar o visual. |
| 5. Back-end | Sem servidor: camada de dados local SQLite (`stotion.db`, versão 1). Tabelas `habits` (`id`, `name`, `days_mask`, datas), `checkins` (hábito + data `AAAA-MM-DD`, cascata) e `settings` (`user_name` já previsto). Streak calculado na hora, nunca gravado. Exclusão definitiva com confirmação. Sem criptografia, backup ou exportação. |
| 6. Implementação | 7 fases (0 a 6): base, domínio, dados, tela visual, tela ligada ao banco, formulário/nome, polimento e entrega. Testes unitários de domínio, widget da tela e roteiro manual no aparelho. Cada fase vai para `test-builds` (pré-release); `main` gera Releases `v1.0.<run>`. |

## Status

Todos os 6 documentos estão aprovados. O código começa na Fase 0 do doc 6.

## Pendências para as próximas etapas

1. Tela de referência visual (usuário vai enviar quando tiver tempo).
2. Fechar o doc 3: formulário de criar/editar/excluir, acesso à edição e tutorial do nome.
3. Ícone do app.
