TEX_DEPS = $(wildcard *.xmpdata) $(wildcard sec/*.tex) $(wildcard sec/**/*.tex) $(wildcard fig/*.pdf) $(wildcard bib/*.bib) $(wildcard uerj/*) $(wildcard fig/**/*.tex) $(wildcard tbl/**/*.tex)
DOCX_DEPS = $(wildcard sec/*.tex) $(wildcard sec/**/*.tex) $(wildcard fig/*.pdf) $(wildcard bib/*.bib) $(wildcard fig/**/*.md) $(wildcard tbl/**/*.md) $(wildcard tbl/**/*.html)
LATEXMK = latexmk -use-make -pdf -pdflatex="pdflatex -interactive=nonstopmode"
PANDOC = $(wildcard pandoc/**)
SH = /bin/sh

all: pdf docx

md: $(addsuffix .md, $(basename $(wildcard *.tex))) $(PANDOC) .SECONDARY

pandoc/md/%.md: %.tex $(DOCX_DEPS) $(PANDOC)
	$(RM) -r pandoc/tmp pandoc/md
	mkdir -p pandoc/tmp/bib pandoc/md
	cp -f *.tex pandoc/tmp
	cp -f bib/bibliografia.bib pandoc/tmp/bib
	cp -fr sec pandoc/tmp
	cp -fr tbl pandoc/md
	cp -fr fig pandoc/md
	$(SH) pandoc/patches/patch_tex.sh
	pandoc --output $@ --wrap=none pandoc/tmp/$<

docx: $(addsuffix .docx, $(basename $(wildcard *.tex))) $(PANDOC)

%.docx: pandoc/md/%.md $(DOCX_DEPS) $(PANDOC)
	$(SH) pandoc/patches/patch_md.sh
	if [ $@ = "documento_tcle.docx" ]; then \
		pandoc --reference-doc pandoc/templates/template-tcle.dotx \
			--output $@ $<; \
	else \
		pandoc --citeproc \
			--bibliography=pandoc/tmp/bib/bibliografia.bib \
			--csl bib/bibliografia.csl \
			--metadata-file pandoc/md/nocite.yml \
			--lua-filter=pandoc/filters/html-tables.lua --from=markdown-markdown_in_html_blocks \
			--metadata toc-title="Sumário" \
			--metadata link-citations=true \
			--reference-doc pandoc/templates/template.dotx \
			--output $@ $<; \
	fi

pdf: $(addsuffix .pdf, $(basename $(wildcard *.tex)))

%.pdf: %.tex $(TEX_DEPS) uerj.cls
	$(SH) ./xmpdata.sh
	$(LATEXMK) $<

clean:
	latexmk -c
	$(RM) *.toc *.log *.logr *.loq *.aux *.fls *.idx *.ilg *.ind *.bbl *.bbl-SAVE-ERROR *.bcf *.bcf-SAVE-ERROR *.blg *.fdb_latexmk *.run.xml *.xmpdata pdfa.xmpi
	$(RM) -r pandoc/tmp pandoc/md

pristine: clean
	latexmk -C
	$(RM) lombada.pdf
	$(RM) *.docx

.PHONY: all clean pristine
