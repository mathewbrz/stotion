# Stotion — Fluxo do App

Versão: 1.0 — 18/12/2026
Status: em aprovação

## 1. Estrutura de navegação

Duas abas fixas na parte de baixo, sempre visíveis:

| Aba | Nome | Conteúdo |
| --- | --- | --- |
| 1 | Hoje | Hábitos agendados para o dia de hoje, com check-in e streak. |
| 2 | Hábitos | Todos os hábitos ativos, com dias da semana e streak. |

O app abre sempre na aba **Hoje**. A aba **Hábitos** existe porque um hábito que não é de hoje não aparece na aba Hoje.

Telas:

1. **Hoje** (inicial)
2. **Hábitos** (lista de todos)
3. **Formulário de hábito** (criar e editar)

A edição e a exclusão ficam dentro da tela de edição. Não há tela separada de detalhe do hábito.

## 2. Tela Hoje

Elementos, de cima para baixo:

- Título com a data de hoje (ex.: "Sexta, 18 de dezembro").
- Lista dos hábitos agendados para hoje, na ordem de criação. Cada item mostra:
  - nome do hábito;
  - estado do check-in: caixa vazada (não feito) ou marcada (feito);
  - streak atual (ex.: "Sequência: 3").
- Botão **+** para criar hábito.

Ações:

- Tocar no item ou na caixa marca o check-in de hoje. Tocar de novo desmarca. Sem confirmação.
- Tocar e segurar no item abre a edição do hábito.

Estado vazio (nenhum hábito agendado para hoje):

- Se não existe nenhum hábito: texto "Você ainda não tem hábitos" + botão **Criar primeiro hábito**.
- Se existem hábitos, mas nenhum é de hoje: texto "Nada para hoje" + botão **Ver meus hábitos** (vai para a aba Hábitos).

## 3. Tela Hábitos

Elementos:

- Título "Hábitos".
- Lista de todos os hábitos ativos, na ordem de criação. Cada item mostra:
  - nome;
  - dias da semana em resumo (ex.: "Seg, Qua, Sex");
  - streak atual e melhor streak (ex.: "Atual: 3 · Melhor: 10").
- Botão **+** para criar hábito.

Ações:

- Tocar no item abre o formulário de hábito em modo de edição.

Estado vazio: texto "Você ainda não tem hábitos" + botão **Criar primeiro hábito**.

## 4. Formulário de hábito (criar e editar)

Campos:

- **Nome**: caixa de texto, 1 a 40 caracteres.
- **Dias da semana**: sete botões de seleção (Seg, Ter, Qua, Qui, Sex, Sáb, Dom). Um ou mais marcados.

**Criar:**

1. Abre vazio, com nenhum dia marcado.
2. Botão **Salvar** grava e volta para a tela anterior (Hoje ou Hábitos).
3. Botão voltar com dados preenchidos: pergunta "Descartar alterações?" com Cancelar e Descartar.

**Editar:**

1. Abre com nome, dias atuais, botão **Salvar** e ação **Excluir**.
2. Salvar grava e volta para a tela anterior. A lista de Hoje é recalculada se os dias mudarem.
3. Se o hábito deixa de ser de hoje, o check-in de hoje não aparece mais em Hoje, mas fica no histórico.
4. Excluir mostra confirmação: "Excluir hábito e todo o histórico?" com Cancelar e Excluir. Ao confirmar, apaga hábito e check-ins e volta para a tela anterior.
5. Botão voltar com alterações: pergunta "Descartar alterações?" com Cancelar e Descartar.

**Mensagens de erro (no campo):**

- Nome vazio: "Digite um nome".
- Nome com mais de 40 caracteres: o campo limita a digitação em 40.
- Nome repetido: "Já existe um hábito com esse nome".
- Nenhum dia marcado: "Escolha pelo menos um dia".

## 5. Regras de tempo

- O dia de hoje é a data local do aparelho.
- Ao abrir o app ou voltar para ele, o app recalcula a data e a lista de Hoje.
- Se o app fica aberto e o dia vira, a lista de Hoje se atualiza na próxima vez que o app volta para a frente (proposta). Não há alerta no meio do uso.

## 6. Fluxos principais

**Primeiro uso**
Hoje vazia → Criar primeiro hábito → Formulário → Salvar → Hoje com o hábito novo.

**Check-in**
Hoje → toque no hábito → caixa marcada e streak atualizado. Toque de novo → desmarca e streak volta.

**Ver todos**
Hoje → aba Hábitos → lista completa.

**Editar**
Hábitos (ou segurar item em Hoje) → Formulário em edição → Salvar → tela anterior atualizada.

**Excluir**
Hábitos → item → Excluir → confirmação → lista atualizada.

## 7. Erros e limites

- Falha ao gravar no banco: mensagem na parte de baixo da tela "Não foi possível salvar. Tente novamente." O que estava na tela é mantido.
- Sem permissões do sistema. Sem pedidos de conta. Sem tela de boas-vindas ou tutorial.
- Textos longos de nome quebram em até duas linhas na lista.

## 8. Fora deste fluxo (versão 1)

- Onboarding, tutorial e login.
- Lembretes e notificações.
- Metas numéricas e contagem.
- Calendário, gráficos e histórico detalhado.
- Check-in de dias passados.
- Arquivar hábito sem excluir.
- Reordenar hábitos.
- Tema claro.

## 9. Decisões propostas para aprovação

- Duas abas: Hoje e Hábitos.
- Check-in alterna com um toque, sem confirmação.
- Edição por toque e segurar em Hoje; na aba Hábitos, por toque simples.
- Confirmação ao excluir e ao descartar alterações.
- Sem tela de boas-vindas; o estado vazio guia o primeiro uso.
- Atualização de data ao abrir ou retomar o app.
