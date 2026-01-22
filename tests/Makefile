LATEXMK = latexmk -use-make -pdf -pdflatex="pdflatex -interactive=nonstopmode"
UERJ = ../uerj.cls ../uerj

all: test

test: $(addsuffix .pdf, $(basename $(wildcard abnt-*.tex))) $(addsuffix .pdf, $(basename $(wildcard uerj-*.tex)))

%.pdf: %.tex $(UERJ)
	cp -R $(UERJ) .
	$(LATEXMK) $<

testclean:
	latexmk -C
	$(RM) *.toc *.log *.logr *.loq *.aux *.fls *.idx *.ilg *.ind *.bbl *.bcf *.blg *.fdb_latexmk *.run.xml *.xmpdata pdfa.xmpi  uerj.cls
	$(RM) -r uerj

.PHONY: test testclean
