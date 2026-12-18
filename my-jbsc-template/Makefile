MAIN := main
BUILD_DIR := build

LATEXMK := latexmk
LATEXMKFLAGS := -lualatex -outdir=$(BUILD_DIR)
LATEXMKFLAGS += -interaction=nonstopmode -file-line-error -halt-on-error

.PHONY: all clean

all:
	mkdir -p $(HOME)
	$(LATEXMK) $(LATEXMKFLAGS) $(MAIN).tex

clean:
	$(LATEXMK) -C -outdir=$(BUILD_DIR) $(MAIN).tex
	rm -rf $(BUILD_DIR)
	rm -f *.aux *.bbl *.blg *.log *.out *.toc *.lof *.lot *.fls *.fdb_latexmk *.xdv *.synctex.gz *.pdf