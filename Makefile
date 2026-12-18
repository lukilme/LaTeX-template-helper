COMPOSE ?= docker compose

.PHONY: help build example annotated_bibliography my-jbsc-template clean

help:
	@printf '%s\n' \
		'Targets:' \
		'  make build               Compila todos os exemplos' \
		'  make example             Compila example/main.tex' \
		'  make annotated_bibliography  Compila annotated_bibliography/main.tex' \
		'  make my-jbsc-template            Compila my-jbsc-template/main.tex' \
		'  make clean               Remove os PDFs e arquivos temporarios gerados'

build: example annotated_bibliography my-jbsc-template

example:
	cd example && $(COMPOSE) run --rm latex

annotated_bibliography:
	cd annotated_bibliography && $(COMPOSE) run --rm latex

my-jbsc-template:
	cd my-jbsc-template && $(COMPOSE) run --rm latex

clean:
	rm -rf example/build annotated_bibliography/build my-jbsc-template/build
