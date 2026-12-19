# Stotion — PRD (Requisitos do Produto)

Versão: 1.2 — 18/12/2026
Status: aprovado com revisão

## 1. Resumo

Stotion é um app Android nativo de habit tracker. O usuário cria hábitos, escolhe os dias da semana de cada hábito, marca o check-in do dia e acompanha a sequência de dias concluídos (streak).

- Plataforma: Android nativo, Flutter + Dart.
- Idioma: português do Brasil.
- Dados: só no aparelho. Sem login. Sem conta. Sem nuvem.
- Modelo: grátis, sem anúncios e sem pagamento na versão 1.
- Visual: tema escuro fixo na versão 1. Modo claro fica para o futuro.
- Tela principal única, chamada **Hábitos**. Não há aba separada de lista de hábitos.

## 2. Problema

Quem quer criar um hábito tem dificuldade de manter a constância. Apps de hábito costumam ter contas, nuvem, assinatura e telas demais. O Stotion resolve isso com um fluxo curto: abrir, ver o que é do dia, marcar e ver a sequência.

## 3. Para quem é

- Pessoa comum que quer acompanhar poucos hábitos no dia a dia (ler, beber água, treinar, estudar).
- Quem quer um app simples, offline e sem criar conta.
- Quem usa Android.

## 4. Para quem NÃO é

- Quem precisa de versão web, iPhone (iOS) ou desktop.
- Quem precisa de metas numéricas (ex.: 8 copos de água) na versão 1.
- Quem precisa de conta, sincronização entre aparelhos ou backup na nuvem.
- Quem precisa de lembretes e notificações na versão 1.
- Equipes, coach ou acompanhamento social.

## 5. Funcionalidades do MVP

| ID | Funcionalidade | Descrição |
| --- | --- | --- |
| F1 | Criar hábito | Nome do hábito + pelo menos 1 dia da semana. |
| F2 | Editar hábito | Alterar nome e dias da semana. |
| F3 | Excluir hábito | Remover o hábito e o histórico dele, com confirmação. |
| F4 | Tela Hábitos | Tela principal única. Lista os hábitos agendados para o dia escolhido no seletor de dias. |
| F5 | Check-in | Marcar e desmarcar o hábito como feito no dia escolhido, com um toque. |
| F6 | Streak | Mostrar a sequência atual e a melhor sequência de cada hábito. |
| F7 | Tela vazia | Quando não há hábito para o dia escolhido, mostrar mensagem e atalho. |
| F8 | Persistência local | Os dados ficam salvos no aparelho e continuam depois de fechar o app. |
| F9 | Tema escuro | O app usa tema escuro fixo na versão 1. |
| F10 | Seletor de dia | Escolher o dia da semana para ver e marcar hábitos de hoje ou de dias passados. |

### Regras de negócio

- **Check-in:** é sim ou não por hábito por dia. Só existe para os dias da semana em que o hábito está agendado.
- **Dia não agendado:** não conta para o streak e não quebra o streak.
- **Dia agendado sem check-in:** quebra o streak.
- **Check-in em dia passado:** permitido. O usuário escolhe o dia no seletor e marca ou desmarca. O streak é recalculado na hora. Marcar um dia passado que faltou pode restaurar o streak.
- **Dia futuro:** não permite check-in (proposta).
- **Streak atual:** número de dias agendados consecutivos com check-in, contando para trás a partir de hoje. Se hoje é agendado e ainda não foi marcado, o streak de ontem continua valendo até o fim do dia.
- **Melhor streak:** o maior streak já atingido pelo hábito.
- **Editar dias da semana:** o streak atual e o melhor streak passam a ser calculados pelos dias atuais do hábito. Os check-ins antigos são mantidos.
- **Nome do hábito:** obrigatório, de 1 a 40 caracteres. Não permite dois hábitos ativos com o mesmo nome.
- **Limite de hábitos:** sem limite fixo na versão 1.
- **Ordem da lista:** ordem de criação.
- **Fuso horário:** o dia do check-in usa a data local do aparelho.

## 6. Fora da versão 1

- Metas numéricas e contagem (ex.: 8 copos de água). Fica para uma versão futura.
- Lembretes e notificações. O usuário escolherá horário, repetição a cada X horas ou nenhum lembrete. Fica para depois.
- Modo claro. Fica para uma versão futura.
- Login, conta e sincronização entre aparelhos.
- Backup e restauração.
- Versão web e iOS.
- Relatórios, gráficos e calendário de histórico.
- Hábitos com frequência semanal do tipo "3 vezes na semana".
- Widgets de tela inicial, idiomas além do português e anúncios.

## 7. Como saberemos que deu certo

Sem análise de uso (analytics) na versão 1. O sucesso será medido de forma manual, com um grupo piloto pequeno.

Metas:

1. O fluxo criar hábito → marcar check-in → ver streak funciona em até 30 segundos, sem erro.
2. Os dados continuam salvos depois de fechar e abrir o app e depois de reiniciar o aparelho.
3. O usuário piloto abre o app e faz check-in em pelo menos 7 dias seguidos.
4. O usuário piloto consegue criar, editar e excluir um hábito sem ajuda.
5. O APK instala em Android 8.0 ou superior.
