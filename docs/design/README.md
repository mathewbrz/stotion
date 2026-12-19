# Sotion — Design da home

Referência visual enviada do Stitch em 18/12/2026. As telas HTML ficam em `stitch-home/` e não devem ser removidas até um pedido explícito. Este arquivo guarda o resumo do que elas mostram. Os símbolos originais estão embutidos nas telas HTML de `stitch-home/`.

## Assets

| Arquivo | Uso |
| --- | --- |
| `stitch-home/streak-acesa.html` | Tela com o símbolo da streak acesa (1024 × 1024). Aparece ao lado do número da sequência quando o hábito tem dias concluídos. |
| `stitch-home/streak-apagada.html` | Tela com o símbolo da streak apagada (1024 × 1024). Aparece ao lado de `0`. |

No card de hábito o símbolo é renderizado com 22 px. Em card concluído, a imagem cai para 55% de opacidade. O fundo das imagens originais é o mesmo `#08080A` da tela.

No app, os mesmos símbolos estão em `assets/streak/` com o fundo removido (PNG com transparência), em 128 × 128 px (o símbolo é exibido com 22 px). O tema do export usa `mix-blend-mode: lighten`; com o fundo transparente o símbolo se integra ao card sem esse recurso.

## Cores

| Uso | Cor |
| --- | --- |
| Fundo | `#08080A` |
| Grade de pontos | branco a 4,5% (1 px a cada 22 px) + laranja `rgb(224, 109, 68)` a 5,5% (1 px a cada 44 px) |
| Superfície de card | `rgba(24, 24, 27, 0.78)` |
| Borda | `rgba(255, 255, 255, 0.1)` |
| Texto principal | `#FAFAFA` |
| Texto secundário | `#A1A1AA` |
| Texto terciário | `#71717A` |
| Ícones | `#D4D4D8` (ícone de hábito: `#E4E4E7`) |
| Ação primária e seleção | fundo `#FAFAFA`, texto `#08080A` |
| Streak acesa (número) | `#FDBA74` |
| Streak apagada (número) | `#71717A` |
| Anel de progresso | gradiente `#A16207` → `#EAB308` → `#FDE047` → `#FEF9C3` |
| Card concluído | fundo `rgba(24, 24, 27, 0.52)`, borda `rgba(255, 255, 255, 0.07)`, itens a 48% de opacidade, nome tachado |

Observação: esta referência usa preto/branco com laranja no símbolo da streak. O `docs/04-DESIGN.md` aprovado ainda está na paleta verde-menta (`#4ADE80`) e no fundo `#0E1116`. Revisar o doc 4 antes de implementar o tema.

## Tipografia

- Títulos, nome do hábito, números e saudação: **Plus Jakarta Sans** (600/700).
- Texto de apoio, botões, filtros e descrições: **Inter** (400–600).
- No export, as duas fontes vêm do Google Fonts. O doc 4 prevê a fonte Xmind embutida no app.

## Estrutura da home

De cima para baixo:

1. **Cabeçalho**
   - Data por extenso: "Sexta-feira, 18 de dezembro".
   - Saudação: "Boa noite," em texto secundário e o nome em destaque: "Boa noite, Matheus".
   - Botão de ícone "Recolher ou expandir" com dois chevrons (para cima e para baixo).
   - Botão "Novo" em pílula clara, com ícone de `+`.
2. **Faixa da semana**
   - 7 itens, de Seg a Dom, cada um com o dia abreviado em cima e o número em um círculo.
   - Passado: círculo claro (`#FAFAFA`) com número escuro.
   - Hoje: círculo vazado com borda `#FAFAFA`.
   - Futuro: apagado (opacidade 0,65) e com texto a 30%.
3. **Card "Progresso de hoje"**
   - Texto: "4 de 6 hábitos concluídos. Faltam apenas 2 para fechar o dia."
   - Anel de progresso dourado com o número e o `%` no centro (exemplo: 67%).
4. **Seletor de período**
   - Três botões: Semana, Mês e Ano. O ativo tem fundo claro.
5. **Filtros de categoria**
   - Pílulas: Todos, Fitness, Mindset, Work, Development, mais um botão de ícone "Mais filtros".
   - A pílula ativa tem fundo claro.
6. **Lista de hábitos de hoje**
   - Card com: ícone do hábito (quadrado arredondado), nome, símbolo da streak + número, separador, categoria e botão de check.
   - O check fica à direita; marcado, tem fundo `#FAFAFA` com ✓ escuro.
7. **Seção "Concluídos (1)"**
   - Botão com seta que recolhe e expande a lista.
   - Card concluído com o visual descrito na tabela de cores.

Medidas da referência: margem lateral de 20 px no cabeçalho, raio de 14 px no card, 16 px no card de progresso, 11 px no ícone do hábito e 9 px no check. Espaço entre cards: 10 px.

## Cards por período

O mesmo card de hábito muda conforme o período selecionado.

### Compacto

- **Semana:** o card padrão da home (ícone, nome, streak, categoria, check).
- **Mês:** o card padrão mais uma faixa com os 31 dias do mês.
- **Ano:** o card padrão mais 12 retângulos, um por mês, com intensidade de 1 a 4.

### Expandido

O card expandido mantém o cabeçalho do hábito e acrescenta uma visualização abaixo de um divisor. O cabeçalho do card expandido também mostra a barra de progresso e o percentual ao lado do nome.

- **Semana:** 7 colunas com o dia abreviado e a bolinha do dia. Dias concluídos ficam marcados; o dia de hoje é destacado. Cada bolinha aceita toque.
- **Mês:** calendário com título "Dezembro 2026", linha de dias `S T Q Q S S D` e a grade de dias. Dias concluídos ficam marcados, hoje é destacado, dias futuros ficam apagados. Cada dia até hoje aceita toque. Rodapé: "13 de 31 dias no mês".
- **Ano:** mapa de calor de 365 dias em grade de 53 colunas por 7 linhas, com os meses abreviados embaixo (Jan, Mar, Mai, Jul, Set, Nov). Rodapé: "194 de 365 dias concluídos".

### Ativação do card expandido

- No export, cada card tem o botão `<>`/`><` no cabeçalho do card.
- Por pedido do usuário, no app o botão fica no topo, ao lado de "Novo", e vale para todos os cards: um toque expande todos e outro toque recolhe todos.
- Por pedido do usuário, o ícone não é mais lateral (`<>`/`><`): usa setas para cima e para baixo, com um leve espaço entre elas. Expandir mostra as setas afastando-se do centro; recolher mostra as setas aproximando-se do centro.
- Os cards não têm mais botão de expandir no próprio cabeçalho.

## Animações

Motion segue a skill `animate` do repo de skills (curvas fortes de saída e entrada/saída, durações abaixo de 300 ms nas interações e movimento reduzido respeitado). Tokens em `lib/apresentacao/widgets/animacoes.dart`.

- **Montagem da tela:** o fundo faz fade e cada seção entra em fade + subida curta de 8 px, com atrasos progressivos entre seções (sem bloquear o toque).
- **Cabeçalho letra por letra:** a data e a saudação aparecem letra por letra (fade por caractere), mantendo o texto completo na árvore e na largura da linha.
- **Faixa da semana e cards:** os itens entram em cascata; cada card tem um atraso um pouco maior que o anterior.
- **Anel de progresso:** o arco dourado cresce e o percentual conta de 0 até o valor ao abrir a tela.
- **Interações:** toque com escala 0,97 (120 ms); check, botão de expandir/recolher, abas de período e pílulas de filtro com transição de cor/ícone (180 ms); cards expandidos usam acordeão (altura + fade, 180 ms); a lista de concluídos abre e fecha com altura + fade e o chevron gira.
- **Movimento reduzido:** com a opção do sistema ligada, o deslocamento e a escala são removidos e ficam só os fades/transições de estado, no mesmo tempo.

## Ícone do app

O ícone da tela inicial usa o símbolo S escuro sobre um quadrado branco arredondado, com fundo azul-claro. Em `android/app/src/main/res/`:

- `mipmap-anydpi-v26/ic_launcher.xml`: ícone adaptativo (fundo `#E8EEF9` em `values/colors.xml` e o tile branco com o S em `mipmap-*/ic_launcher_foreground.png`).
- `mipmap-*/ic_launcher.png`: ícone legado com a imagem completa (48 a 192 px).

## Implementação no app

- Tela: `lib/apresentacao/home_tela.dart`. Widgets: `lib/apresentacao/widgets/`. Tema e cores: `lib/tema/`.
- Dados de exemplo: `lib/dados/dados_exemplo.dart` (mesmos textos, datas e números do export).
- Fontes embutidas: Inter e Plus Jakarta Sans, com licença OFL 1.1 em `assets/fonts/`. Os arquivos são subsets (ASCII + Latin-1 + pontuação) para reduzir o tamanho do repositório.
- O botão de check alterna o visual; a seção Concluídos abre e fecha; o seletor Semana/Mês/Ano troca a visualização de cada card; o botão de setas do topo expande e recolhe todos os cards.
- O botão "Novo" está presente como no export, mas o export não define ação para ele.
- A linha cinza abaixo de Concluídos foi removida por pedido do usuário.
