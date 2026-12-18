# Domain docs

Como as skills de engenharia devem consultar a documentação de domínio deste repo.

## Antes de explorar, ler

- **`GLOSSARY.md`** na raiz do repo (quando existir).
- **`docs/adr/`**: ler os ADRs que tocam a área em que você vai trabalhar.

Se os arquivos não existirem, seguir em silêncio. A skill `/domain-modeling` cria esses arquivos quando termos ou decisões forem resolvidos de fato.

## Estrutura

```
/
├── GLOSSARY.md
├── docs/adr/
└── lib/
```

## Usar o vocabulário do glossário

Ao nomear um conceito de domínio, usar o termo definido em `GLOSSARY.md`. Não trocar por sinônimos que o glossário evita.

## Sinalizar conflitos com ADR

Se a saída contradizer um ADR existente, sinalizar explicitamente em vez de sobrescrever em silêncio.
