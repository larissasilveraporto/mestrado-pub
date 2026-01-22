#!/bin/sh

# Update TeX Live
tlmgr update --self --all --no-auto-install

# Install required LaTeX packages
tlmgr install \
	abntex2 \
	babel-portuges \
	biber \
	biblatex \
	biblatex-abnt \
	booktabs \
	bitset \
	caption \
	collection-fontsrecommended \
	csquotes \
	enumitem \
	eso-pic \
	etoolbox \
	everyshi \
	fontaxes \
	hyphen-portuguese \
	kvoptions \
	latexmk \
	letltxmacro \
	logreq \
	memoir \
	microtype \
	mweights \
	newtx \
	numberpt \
	ordinalpt \
	pdfescape \
	pdflscape \
	pdfpages \
	pdftexcmds \
	pdfx \
	pgfgantt \
	sansmathfonts \
	sfmath \
	siunitx \
	stringenc \
	textcase \
	ulem \
	xcolor \
	xkeyval \
	xmpincl \
	xpatch \
	xstring \
	|| exit 1

# Patch pdfx
sed -i -e 's/Producer{pdfTeX}/Producer{}/g' /usr/local/texlive/texdir/texmf-dist/tex/latex/pdfx/pdfx.sty
sed -i -e 's|/ViewerPreferences|%/ViewerPreferences|g' /usr/local/texlive/texdir/texmf-dist/tex/latex/pdfx/pdfx.sty

# Remove docs and installation logs
rm -rf /usr/local/texlive/texdir/texmf-dist/doc \
	/usr/local/texlive/texdir/readme-html.dir \
	/usr/local/texlive/texdir/readme-txt.dir \
	/usr/local/texlive/texdir/tlpkg/backups \
	/usr/local/texlive/texdir/install-tl*
