# Stotion — Briefing de Design

Versão: 1.3 — 18/12/2026
Status: aprovado com revisão — fonte Xmind até chegar a tela de referência
Escopo atual: tela principal **Hábitos** em tema escuro. Telas de formulário e tutorial ficam para depois.

## 1. Direção visual

- Tema escuro fixo, calmo e discreto. O conteúdo manda, o visual não disputa atenção.
- Pouco ornamento: sem imagens, sem gradientes, sem sombras fortes.
- Fundo quase preto com uma grade de pontos muito discreta, só para dar textura e contraste.
- Uma cor de destaque só, usada para ação concluída e seleção.
- Cantos arredondados e bastante espaço entre os elementos.
- Estilo: limpo, moderno, legível à noite e de dia.

## 2. Cores (proposta)

| Uso | Cor |
| --- | --- |
| Fundo da tela | `#0E1116` (quase preto azulado) |
| Superfície de item (card) | `#171B22` |
| Borda e divisores | `#2A303B` |
| Texto principal | `#F2F4F8` |
| Texto secundário (streak, legendas) | `#9AA3B2` |
| Destaque (check-in feito, dia selecionado) | `#4ADE80` (verde-menta) |
| Texto sobre o destaque | `#0B1220` |
| Erro | `#F87171` |

### Fundo com pontos

- Fundo base: `#0E1116`.
- Pontos: 1 px de diâmetro, em grade de 24 px, cor `#2A303B` com 60% de opacidade (equivale a cerca de `#20252E` sobre o fundo).
- Fixo atrás do conteúdo: não rola e não anima.
- Os cards são opacos (`#171B22`), então os pontos só aparecem nas margens e nos espaços entre cards.
- Os pontos são sutis de propósito: dão contraste sem competir com o texto.

Regras:

- Contraste mínimo AA (4,5:1 para texto comum, 3:1 para texto grande e ícones).
- A cor de destaque não é a única forma de indicar estado.
A caixa de check-in muda de forma (vazada para marcada com ✓).
- Nenhuma cor fixa dentro de widget. Tudo vem de `ColorScheme` / `ThemeData`, para permitir o modo claro no futuro.

## 3. Tipografia (proposta)

- Fonte: **Xmind**, embutida no app (arquivos TTF + licença OFL 1.1 no repositório). Escolhida entre as 5 candidatas testadas: tem 9 pesos (100 a 900), é geométrica e humanista, calma e legível em texto pequeno.
- Pesos usados: Regular (400), Medium (500) e Bold (700). Os outros pesos ficam disponíveis para o futuro.
- Sem dependência nova: a fonte vai como arquivo e é declarada em `pubspec.yaml`.
- Se a tela de referência pedir outra fonte, a troca é só o arquivo e a família no tema.

| Elemento | Tamanho | Peso | Cor |
| --- | --- | --- | --- |
| Saudação com nome ("Bom dia, Ana") | 28 | Bold | Texto principal |
| Título "Hábitos" | 16 | Medium | Texto secundário |
| Dia da semana (no seletor) | 12 | Medium | Secundário (ou destaque quando selecionado) |
| Número da data (no seletor) | 16 | Bold | Principal ou destaque |
| Nome do hábito | 16 | Medium | Texto principal |
| Streak ("Sequência: 3") | 13 | Regular | Texto secundário |
| Texto de estado vazio | 16 | Regular | Texto secundário |
| Botão principal | 15 | Medium | Conforme botão |

- O app respeita o tamanho de texto do sistema até 1,3x. Acima disso, o conteúdo rola sem cortar.
- Nome da pessoa muito longo no cabeçalho: até duas linhas, com reticências.

## 4. Grade e espaçamento

- Múltiplos de 4. Valores usuais: 4, 8, 12, 16, 24, 32.
- Margem lateral da tela: 16.
- Espaço entre seções: 24. Entre itens da lista: 8.
- Padding interno do item: 16 na horizontal, 12 na vertical.
- Altura mínima de item: 60.
- Raio de canto: 16 no item, 12 no seletor de dia, 28 no botão +.
- Alvo de toque mínimo: 48 x 48.

## 5. Layout da tela Hábitos

De cima para baixo:

1. **Cabeçalho** (margem superior 24):
   - Saudação em 28 Bold: "Bom dia, Ana", "Boa tarde, Ana" ou "Boa noite, Ana". Sem nome salvo: "Bom dia", "Boa tarde" ou "Boa noite".
- Título "Hábitos" em 16 Medium, logo abaixo, na cor secundária.
2. **Seletor de dia** (24 abaixo do cabeçalho):
   - Faixa horizontal com 7 itens, um por dia da semana atual, da esquerda para a direita: Seg a Dom.
   - Cada item é uma pílula vertical com o dia abreviado em cima ("Seg") e o número da data embaixo ("14").
- Tamanho do item: 44 de largura por 64 de altura. Espaço entre itens: 8.
   - Se a largura da tela não comportar os 7, a faixa rola na horizontal.
3. **Lista de hábitos** (24 abaixo do seletor):
   - Itens em card, um por hábito agendado para o dia selecionado.
   - Toque no card inteiro alterna o check-in.
4.
**Botão +**: botão flutuante circular no canto inferior direito, 56 x 56, ícone de adicionar na cor de texto sobre destaque, fundo na cor de destaque. Sombra suave.
5. **Barra de rolagem:** só a lista rola. Cabeçalho e seletor ficam fixos no topo.

## 6. Componentes

### Item de hábito (card)

- Fundo: superfície de item. Borda de 1 na cor de borda.
Raio 16.
- Da esquerda para a direita:
  1. **Caixa de check-in**: círculo de 28 de diâmetro.
     - Não feito: círculo vazado, borda de 2 na cor secundária.
     - Feito: círculo preenchido na cor de destaque, com ✓ na cor de texto sobre destaque.
  2. **Coluna de texto** (ocupa o espaço restante):
- Nome do hábito em 16 Medium, até 2 linhas, com reticências depois.
     - Streak em 13 Regular, cor secundária: "Sequência: 3".
- Quando feito: o card ganha borda na cor de destaque e o nome fica com 70% de opacidade. O card não some e não muda de lugar.
- Animação: a caixa preenche em 150 ms. Nada além disso.

### Seletor de dia
| Estado | Visual |
| --- | --- |
| Normal (passado) | Fundo transparente, texto secundário |
| Hoje (não selecionado) | Fundo transparente, texto principal, um ponto pequeno na cor de destaque abaixo do número |
| Selecionado | Fundo na cor de destaque, texto na cor de texto sobre destaque |
| Futuro | Texto secundário com 40% de opacidade.
Não aceita toque |

- Selecionado + hoje: fundo na cor de destaque e o ponto some ou fica escuro. Proposta: o ponto some, pois o fundo já indica.
- Transição de seleção: 150 ms.

### Cabeçalho

- Sem barra de app padrão. O cabeçalho é parte da tela.
- A saudação muda conforme a hora (ver Fluxo do App).
- A saudação leva o nome da pessoa: "Bom dia, Ana".

### Botão principal dos estados vazios

- Botão de texto largo, fundo na cor de destaque, texto na cor de texto sobre destaque, raio 12, altura 48.

## 7. Estados vazios

- **Nenhum hábito criado:** ícone simples de Material
(ex.: `checklist`) em 48, cor secundária, acima do texto "Você ainda não tem hábitos". Abaixo, botão **Criar primeiro hábito**. Centralizado na área entre o seletor e o botão +.
- **Nenhum hábito no dia selecionado:** mesmo arranjo, ícone `event_busy`, texto "Nenhum hábito neste dia" e botão **Criar hábito**.
- Sem ilustrações e sem imagens.
## 8. Feedback e erros

- Falha ao gravar: barra de aviso (SnackBar) na parte de baixo, fundo de erro, texto claro: "Não foi possível salvar. Tente novamente." Duração de 4 segundos.
- Não há confirmação para check-in. A mudança visual do card é o retorno.

## 9. Acessibilidade

- Contraste AA em todo texto e ícone.
- Alvo de toque de 48 x 48 no mínimo, inclusive na caixa de check-in (a área do card inteiro conta).
- Leitor de tela: cada card lê "Nome do hábito, feito, sequência 3" ou "Nome do hábito, não feito, sequência 3". Cada dia do seletor lê "Segunda, 14 de dezembro, hoje" ou "..., selecionado".
- Estado nunca só por cor: caixa vazada contra marcada com ✓, fundo do dia selecionado.
- Texto do sistema até 1,3x sem cortar conteúdo.

## 10. Modo claro (futuro)

- O briefing é só do tema escuro.
- Para preparar o modo claro: todas as cores vêm do tema, e nenhum widget usa cor literal.
Uma paleta clara será definida depois no mesmo formato da seção 2.

## 11. Fora deste briefing

- Tela de boas-vindas / tutorial com a pergunta do nome.
- Formulário de criação, edição e exclusão.
- Modo claro, ícones por hábito, cores por hábito, ilustrações e animações elaboradas.
- Navegação para semanas anteriores.

## 12. Decisões aprovadas

- Paleta da seção 2, com destaque verde-menta `#4ADE80`.
- Fundo `#0E1116` com grade de pontos discretos: 1 px a cada 24 px, cor `#2A303B` a 60% de opacidade, fixo atrás do conteúdo.
- Fonte Xmind embutida (licença OFL 1.1), com os tamanhos da seção 3. A tela de referência que o usuário vai enviar pode ajustar o estilo.
- Saudação com o nome no topo ("Bom dia, Ana") e título "Hábitos" logo abaixo.
- Seletor de dia em pílulas na horizontal, com ponto no dia de hoje e fundo de destaque no dia selecionado.
- Card de hábito com caixa circular à esquerda e texto à direita; feito ganha borda de destaque e nome com 70% de opacidade.
- Botão + flutuante no canto inferior direito.
- Estados vazios com ícone de Material, texto e botão.
