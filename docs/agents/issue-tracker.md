# Issue tracker: GitHub

Issues e specs deste repo vivem nas GitHub Issues (`mathewbrz/stotion`).

## Convenções

- **Criar issue**: título claro + corpo com contexto, critério de aceite e, quando houver, `Part of #<pai>` no topo.
- **Ler issue**: número, título, corpo, labels e comentários.
- **Listar issues**: filtrar por estado e label.
- **Sub-issues**: usar sub-issues nativas do GitHub; se não houver, `Part of #<pai>` no topo do corpo.
- **Bloqueio**: usar dependências nativas (`blocked by`); se não houver, linha `Bloqueada por: #<n>` no topo do corpo.
- **Comentar / fechar**: comentar a resolução e então fechar.

## Ferramentas

Quando o CLI `gh` estiver disponível, usar `gh issue ...` dentro do clone do repo. Neste ambiente sem `gh`, usar a integração GitHub disponível, sempre no repo do usuário.

## Pull requests como pedido

**Pull requests como superfície de pedido: não.**

## Quando uma skill diz "publicar no issue tracker"

Criar uma GitHub Issue.
