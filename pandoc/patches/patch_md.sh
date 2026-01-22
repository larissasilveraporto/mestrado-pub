#!/bin/sh

# XXX BSD sed for now and patch when using with GitHub actions
# NB: This shell script should be compatible with both
#     GNU and BSD sed.

# Patch TCLE's date and signature blocks
patch_tcle_date_and_signature_blocks()
{
	sed -i '' -e 's/^Rio de Janeiro, \\_/:::{custom-style="TCLE Date"}\nRio de Janeiro, \\_/g' *.md
	sed -i '' -e 's/\\_ \.$/\\_ \.\n:::\n:::{custom-style="Signature Block"}\n/g' *.md
	sed -i '' -e 's/Silvera Porto$/Silvera Porto\n:::\n/g' *.md
}

# Patch Resumo
patch_resumo()
{
	sed -i '' -e 's/BEGINRESUMO/:::{custom-style="Pretextual Heading"}\nResumo\n:::\n/g' *.md
	if [ -f dissertacao.md ]; then
		sed -i '' -e 's|IMPRIMIRPALAVRASCHAVE|:::{custom-style="Palavras-chave"}\nPalavras-chave: Flebolinfedema. Doença venosa crônica. Microcirculação. Técnica de imagem espectral de iluminação em campo escuro. CytoCam®/Microscan®. Eco Doppler colorido venoso. Classificação CEAP. VEGF-C.\n:::\n|g' dissertacao.md
	fi
	sed -i '' -e 's/IMPRIMIRPALAVRASCHAVE/:::{custom-style="Palavras-chave"}\nPalavras-chave: Flebolinfedema. Doença venosa crônica. Insuficiência venosa crônica. Microcirculação. Técnica de imagem espectral de iluminação incidente em campo escuro. Eco Doppler venoso. Classificação CEAP. VEGF-C.\n:::\n/g' *.md
}

# Patch Introducao
patch_introducao()
{
	sed -i '' -e 's/TEXTUALCHAPTERINTRODUCAO/:::{custom-style="Unnumbered Heading"}\nIntrodução\n:::\n/g' *.md
}

# Patch Conclusao
patch_conclusao()
{
	if [ -f dissertacao.md ]; then
		sed -i '' -e 's/TEXTUALCHAPTERCONCLUSAO/:::{custom-style="Unnumbered Heading"}\nConclusão\n:::\n/g' dissertacao.md
	fi
}

# Patch Bibliography chapter title
patch_bibliography_chapter_title()
{
	sed -i '' -e 's/PRINTBIBLIOGRAPHY/:::{custom-style="Bibliography Heading"}\nReferências\n:::\n/g' *.md
}

# Patch figures
patch_figures()
{
if [ -f dissertacao.md ]; then
	ed -s dissertacao.md <<-FIGURE
	/FIGURE-MICROCIRCULACAO-SISTEMA-LINFATICO/-r fig/dissertacao/microcirculacao_sistema_linfatico.md
	,w
	q
	FIGURE
	sed -i '' -e 's/FIGURE-MICROCIRCULACAO-SISTEMA-LINFATICO//g' dissertacao.md

	ed -s dissertacao.md <<-FIGURE
	/FIGURE-APARELHOS/-r fig/dissertacao/aparelhos.md
	,w
	q
	FIGURE
	sed -i '' -e 's/FIGURE-APARELHOS//g' dissertacao.md

	ed -s dissertacao.md <<-FIGURE
	/FIGURE-VARIAVEIS-MICROCIRCULATORIAS/-r fig/dissertacao/variaveis_microcirculatorias.md
	,w
	q
	FIGURE
	sed -i '' -e 's/FIGURE-VARIAVEIS-MICROCIRCULATORIAS//g' dissertacao.md

	ed -s dissertacao.md <<-FIGURE
	/FIGURE-MEDIDAS/-r fig/dissertacao/medidas.md
	,w
	q
	FIGURE
	sed -i '' -e 's/FIGURE-MEDIDAS//g' dissertacao.md

	ed -s dissertacao.md <<-FIGURE
	/FIGURE-SONDAS/-r fig/dissertacao/sondas.md
	,w
	q
	FIGURE
	sed -i '' -e 's/FIGURE-SONDAS//g' dissertacao.md

	ed -s dissertacao.md <<-FIGURE
	/FIGURE-COLETA-DE-SANGUE/-r fig/dissertacao/coleta_de_sangue.md
	,w
	q
	FIGURE
	sed -i '' -e 's/FIGURE-COLETA-DE-SANGUE//g' dissertacao.md

	ed -s dissertacao.md <<-FIGURE
	/FIGURE-LYMPHICFLL/-r fig/dissertacao/lymphicfll.md
	,w
	q
	FIGURE
	sed -i '' -e 's/FIGURE-LYMPHICFLL//g' dissertacao.md

	ed -s dissertacao.md <<-FIGURE
	/FIGURE-VCSS/-r fig/dissertacao/vcss.md
	,w
	q
	FIGURE
	sed -i '' -e 's/FIGURE-VCSS//g' dissertacao.md

	ed -s dissertacao.md <<-FIGURE
	/FIGURE-CEAP/-r fig/dissertacao/ceap.md
	,w
	q
	FIGURE
	sed -i '' -e 's/FIGURE-CEAP//g' dissertacao.md

	ed -s dissertacao.md <<-FIGURE
	/FIGURE-ISL/-r fig/dissertacao/isl.md
	,w
	q
	FIGURE
	sed -i '' -e 's/FIGURE-ISL//g' dissertacao.md

	ed -s dissertacao.md <<-FIGURE
	/FIGURE-EAD/-r fig/dissertacao/ead.md
	,w
	q
	FIGURE
	sed -i '' -e 's/FIGURE-EAD//g' dissertacao.md

	ed -s dissertacao.md <<-FIGURE
	/FIGURE-DCF/-r fig/dissertacao/DCF.md
	,w
	q
	FIGURE
	sed -i '' -e 's/FIGURE-DCF//g' dissertacao.md
fi
}

# Patch tables
patch_tables()
{
if [ -f dissertacao.md ]; then
	ed -s dissertacao.md <<-TABLE
	/TABLE-DADOSANTROPOMETRICOS/-r tbl/dissertacao/dados_antropometricos.html
	,w
	q
	TABLE
	sed -i '' -e 's/TABLE-DADOSANTROPOMETRICOS//g' dissertacao.md

	ed -s dissertacao.md <<-TABLE
	/TABLE-MICROCIRCULACAO/-r tbl/dissertacao/microcirculacao.html
	,w
	q
	TABLE
	sed -i '' -e 's/TABLE-MICROCIRCULACAO//g' dissertacao.md

	ed -s dissertacao.md <<-TABLE
	/TABLE-VARIAVEISDOPPLER/-r tbl/dissertacao/variaveis_doppler.html
	,w
	q
	TABLE
	sed -i '' -e 's/TABLE-VARIAVEISDOPPLER//g' dissertacao.md

	ed -s dissertacao.md <<-TABLE
	/TABLE-LYMPHICFLL/-r tbl/dissertacao/lymphicfll.html
	,w
	q
	TABLE
	sed -i '' -e 's/TABLE-LYMPHICFLL//g' dissertacao.md

	ed -s dissertacao.md <<-TABLE
	/TABLE-DOREVCSS/-r tbl/dissertacao/dor_e_vcss.html
	,w
	q
	TABLE
	sed -i '' -e 's/TABLE-DOREVCSS//g' dissertacao.md

	ed -s dissertacao.md <<-TABLE
	/TABLE-VOLUMESEISL/-r tbl/dissertacao/volumes_e_isl.html
	,w
	q
	TABLE
	sed -i '' -e 's/TABLE-VOLUMESEISL//g' dissertacao.md

	ed -s dissertacao.md <<-TABLE
	/TABLE-CONTINGENCY/-r tbl/dissertacao/contingency.html
	,w
	q
	TABLE
	sed -i '' -e 's/TABLE-CONTINGENCY//g' dissertacao.md

	ed -s dissertacao.md <<-TABLE
	/TABLE-VEGFCV1C2SPEARMAN/-r tbl/dissertacao/vegfc_v1_c2_spearman.html
	,w
	q
	TABLE
	sed -i '' -e 's/TABLE-VEGFCV1C2SPEARMAN//g' dissertacao.md

	ed -s dissertacao.md <<-TABLE
	/TABLE-VEGFCV2C2SPEARMAN/-r tbl/dissertacao/vegfc_v2_c2_spearman.html
	,w
	q
	TABLE
	sed -i '' -e 's/TABLE-VEGFCV2C2SPEARMAN//g' dissertacao.md

	ed -s dissertacao.md <<-TABLE
	/TABLE-VEGFCV2C3SPEARMAN/-r tbl/dissertacao/vegfc_v2_c3_spearman.html
	,w
	q
	TABLE
	sed -i '' -e 's/TABLE-VEGFCV2C3SPEARMAN//g' dissertacao.md

	ed -s dissertacao.md <<-TABLE
	/TABLE-VEGFC/-r tbl/dissertacao/vegfc.html
	,w
	q
	TABLE
	sed -i '' -e 's/TABLE-VEGFC//g' dissertacao.md
fi
}

patch_number_format()
{
	if [ -f dissertacao.md ]; then
		sed -i '' -e 's/0\.05/0,05/g' dissertacao.md
		sed -i '' -e 's/0\.35/0,35/g' dissertacao.md
		sed -i '' -e 's/0\.5/0,5/g' dissertacao.md
		sed -i '' -e 's/0\.8/0,8/g' dissertacao.md
		sed -i '' -e 's/1\.0/1,0/g' dissertacao.md
		sed -i '' -e 's/1\.1/1,1/g' dissertacao.md
		sed -i '' -e 's/1\.5/1,5/g' dissertacao.md
		sed -i '' -e 's/2\.0/2,0/g' dissertacao.md
		sed -i '' -e 's/3\.5/3,5/g' dissertacao.md
		sed -i '' -e 's/4\.0/4,0/g' dissertacao.md
		sed -i '' -e 's/4\.6/4,6/g' dissertacao.md
		sed -i '' -e 's/8\.8/8,8/g' dissertacao.md
		sed -i '' -e 's/13\.2/13,2/g' dissertacao.md
		sed -i '' -e 's/13\.5/13,5/g' dissertacao.md
		sed -i '' -e 's/26\.5/26,5/g' dissertacao.md
		sed -i '' -e 's/52\.8/52,8/g' dissertacao.md
		sed -i '' -e 's/72\.1/72,1/g' dissertacao.md
		sed -i '' -e 's/77\.8/77,8/g' dissertacao.md
		sed -i '' -e 's/80\.9/80,9/g' dissertacao.md
		sed -i '' -e 's/86\.3/86,3/g' dissertacao.md
		sed -i '' -e 's/86\.5/86,5/g' dissertacao.md
		sed -i '' -e 's/91\.4/91,4/g' dissertacao.md
		sed -i '' -e 's/98\.6/98,6/g' dissertacao.md
		sed -i '' -e 's/111\.4/111,4/g' dissertacao.md
		sed -i '' -e 's/155\.0/155,0/g' dissertacao.md
		sed -i '' -e 's/157\.9/157,9/g' dissertacao.md
		sed -i '' -e 's/161\.9/161,9/g' dissertacao.md
		sed -i '' -e 's/167\.2/167,2/g' dissertacao.md
		sed -i '' -e 's/173\.7/173,7/g' dissertacao.md
		sed -i '' -e 's/175\.1/175,1/g' dissertacao.md
	fi
}

patch_nocite_bibliography()
{
	cat > nocite.yml <<-EOF
		---
		nocite: "@Rutherford2000"
		---
	EOF
}

# Apply patches
(
	cd pandoc/md

	patch_tcle_date_and_signature_blocks
	patch_resumo
	patch_introducao
	patch_conclusao
	patch_bibliography_chapter_title
	patch_figures
	patch_tables
	patch_number_format
	patch_nocite_bibliography
)
