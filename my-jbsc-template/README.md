# JBCS(Journal of the Brazilian Computer Society) Template Fork

Dei um fork no template([link](https://www.overleaf.com/latex/templates/journal-of-the-brazilian-computer-society-jbcs-template/btxkntxmhtbr)) para a finalidade de facilitar a criação formal de documentos acadêmicos.

O repositório está organizado dentro de um subdiretório resource onde os tipos de arquivos foram alocados para seu respectivo tipo e categoria. Optando por uma forma mais "*developer-style*" de escrever documentos academicos.

## Compilação

Na raiz deste template:

```bash
docker compose run --rm latex make all
```

O resultado será gerado em `build/main.pdf`. Os arquivos auxiliares também ficam em `build/`.
O cache de fontes do TeX é mantido em `.latex-cache/` entre execuções para acelerar compilações posteriores.