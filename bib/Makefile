DEPS = bibliografia.bib
LATEXMK = latexmk -use-make -pdf -pdflatex="pdflatex -interactive=nonstopmode"
UERJ = ../uerj ../uerj.cls

all: bib

bib: $(addsuffix .pdf, $(basename bibliografia.tex))

%.pdf: %.tex $(DEPS)
	cp -R $(UERJ) .
	$(LATEXMK) $<

bibclean:
	latexmk -C
	$(RM) *.toc *.log *.aux *.fls *.bbl *.blg *.fdb_latexmk *.run.xml pdfa.xmpi uerj.cls
	$(RM) -r uerj

.PHONY: all bibclean
