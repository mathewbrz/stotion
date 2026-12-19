# Sotion — instruções para agentes

Projeto de planejamento antes de código: os 6 documentos em `docs/` são escritos e aprovados em ordem. Nenhum código de app antes da aprovação do documento 6.

## Agent skills

### Issue tracker

Issues e especificações vivem nas GitHub Issues deste repo. Veja `docs/agents/issue-tracker.md`.

### Domain docs

Layout de contexto único: `GLOSSARY.md` + `docs/adr/` na raiz. Veja `docs/agents/domain.md`.

## Antes de executar uma tarefa

Antes de começar qualquer tarefa neste repositório, consulte o repositório de skills do Matheus: <https://github.com/mathewbrz/skills>.

1. Abra o `CATALOGO.md` desse repositório e procure as skills que fazem sentido para a tarefa.
2. Leia por inteiro o `SKILL.md` de cada skill escolhida — e os arquivos de apoio que ela mandar ler — e siga as instruções dela durante a execução.
3. Respeite o modo de invocação indicado no catálogo: skill marcada como manual só entra quando for invocada explicitamente.
4. Se nenhuma skill fizer sentido para a tarefa, prossiga sem forçar o uso de nenhuma.

## Commits

- Siga Conventional Commits: `tipo(escopo opcional): descrição curta`, com o tipo em inglês (`feat`, `fix`, `docs`, `chore`, `refactor`…) e a descrição em português, no imperativo.
- Não coloque quem fez o commit. Nada de `Generated with ...`, `Co-Authored-By: ...` de IA ou ferramenta, assinatura ou qualquer crédito equivalente na mensagem — ela descreve só a mudança.
