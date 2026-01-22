#!/bin/sh

# XXX BSD sed for now and patch when using with GitHub actions
# NB: This shell script should be compatible with both
#     GNU and BSD sed.

# Draw a signature rule
# Pass the number of times the rule should be repeated
signature_rule()
{
	n="$1"
	for i in $(seq 1 $n); do
		printf "%s" "\\\_"
	done
}

# Patch sec
patch_sec()
{
	sed -i '' -e 's|\\input{|\\input{pandoc/tmp/|g' $(find . -type f -name "*.tex")
}

# Patch title
patch_title()
(
	sed -i '' -e 's/\\titulo/\\newcommand\\title/g' $(find . -type f -name "*.tex")
	sed -i '' -e 's/\\imprimirtitulo/\\title/g' sec/tcle.tex
)

# Patch author
patch_author()
{
	sed -i '' -e 's/\\autor/\\newcommand\\author/g' $(find . -type f -name "*.tex")
	sed -i '' -e 's/\\imprimirautor/\\author/g' sec/tcle.tex
}

# Patch orientador
patch_orientador()
{
	sed -i '' -e 's/\\orientador/\\newcommand\\orientador/g' $(find . -type f -name "*.tex")
	sed -i '' -e 's/\\imprimirorientador/\\orientador/g' sec/dissertacao/introducao.tex
}

# Patch enumerate
patch_enumerate()
{
	sed -i '' -e 's/\\begin{alineas}/\\begin{enumerate}[a)]/g' $(find . -type f -name "*.tex")
	sed -i '' -e 's/\\end{alineas}/\\end{enumerate}/g' $(find . -type f -name "*.tex")
}

# Patch TCLE's address block
patch_tcle_address_block()
{
	sed -i '' -e 's/\\begin{adjustwidth}.*/\\begin{quotation}/g' sec/tcle.tex
	sed -i '' -e 's/\\end{adjustwidth}/\\end{quotation}/g' sec/tcle.tex
}

# Patch TCLE's date
patch_tcle_date()
{
	sed -i '' -e 's/\\rule{1.1cm}{\\ABNTEXsignthickness}/\\_\\_\\_\\_\\_/g' sec/tcle.tex
	sed -i '' -e 's/\\rule{1.5cm}{\\ABNTEXsignthickness}/\\_\\_\\_\\_\\_\\_\\_/g' sec/tcle.tex
	sed -i '' -e 's/\\rule{4.5cm}{\\ABNTEXsignthickness}/\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_/g' sec/tcle.tex
}

# Patch TCLE's signature blocks
patch_tcle_signature_blocks()
{
	sed -i '' -e 's/\\noindent Nome da participante.*$/Nome da Participante: \\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_}/g' sec/tcle.tex
	sed -i '' -e 's/\\noindent Assinatura da participante.*$/Assinatura da Participante: \\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_}/g' sec/tcle.tex
	sed -i '' -e 's/\\centering\\UERJsignature{\\author}/\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\_\\\\Larissa Silvera Porto/g' sec/tcle.tex
}

# Patch pretextual
patch_pretextual()
{
	sed -i '' -e '/\\input{pandoc\/tmp\/sec\/dissertacao\/verso}/d' dissertacao.tex
	sed -i '' -e '/\\input{pandoc\/tmp\/sec\/dissertacao\/aprovacao}/d' dissertacao.tex
	sed -i '' -e '/\\input{pandoc\/tmp\/sec\/dissertacao\/dedicatoria}/d' dissertacao.tex
	sed -i '' -e '/\\input{pandoc\/tmp\/sec\/dissertacao\/agradecimentos}/d' dissertacao.tex
}

# Patch resumo
patch_resumo()
{
	sed -i '' -e '/\\input{pandoc\/tmp\/sec\/dissertacao\/resumo}/d' \
		dissertacao.tex
}

# Patch abstract
patch_abstract()
{
	sed -i '' -e '/\\input{pandoc\/tmp\/sec\/dissertacao\/abstract}/d' \
		dissertacao.tex
}

# Patch introducao
patch_introducao()
{
	sed -i '' -e 's/\\textualchapter{Introdução}/TEXTUALCHAPTERINTRODUCAO/g' sec/dissertacao/introducao.tex
}

# Patch conclusao
patch_conclusao()
{
	sed -i '' -e 's/\\textualchapter{Conclusão}/TEXTUALCHAPTERCONCLUSAO/g' sec/dissertacao/conclusao.tex
}

# XXX Patch inline math
# N.B. Word interprets $a:b$ as $a \colon b$.
#      The resulting output will be a: b, instead of a : b
#<m:oMath>
#	<m:r>
#		<w:rPr><w:rFonts w:ascii="STIX Two Math" w:hAnsi="STIX Two Math"/></w:rPr>
#		<m:t>3</m:t>
#	</m:r>
#	<m:r>
#		<w:rPr><w:rFonts w:ascii="STIX Two Math" w:hAnsi="STIX Two Math"/></w:rPr>
#		<m:t xml:space="preserve"> </m:t>
#	</m:r>
#	<m:r>
#		<m:rPr><m:sty m:val="p"/></m:rPr>
#		<w:rPr><w:rFonts w:ascii="STIX Two Math" w:hAnsi="STIX Two Math"/></w:rPr>
#		<m:t>:</m:t>
#	</m:r>
#	<m:r>
#		<w:rPr><w:rFonts w:ascii="STIX Two Math" w:hAnsi="STIX Two Math"/></w:rPr>
#		<m:t>1</m:t>
#	</m:r>
#</m:oMath>
patch_inline_math()
{
	sed -i '' -e 's/\$3:1\$/3~:~1/g' sec/dissertacao/introducao.tex
	sed -i '' -e 's/\\SI{26.5}{\\percent}/26.5~\\%/g' sec/dissertacao/resumo.tex
	sed -i '' -e 's/\$3:1\$/3~:~1/g' sec/dissertacao/revisao_da_literatura.tex
	sed -i '' -e 's/\$5\\times\$/5×/g' sec/dissertacao/revisao_da_literatura.tex
	sed -i '' -e 's/\$p < \\num{0.05}\$/\\textit{p} < 0.05/g' sec/dissertacao/materiais_e_metodos.tex
	sed -i '' -e 's/cap\$\/\$mm\\textsuperscript{2}/cap\/mm²/g' sec/dissertacao/materiais_e_metodos.tex
	sed -i '' -e 's/\\SI{2500}{\\gforce}/2500~×~\\textit{g}/g' sec/dissertacao/materiais_e_metodos.tex
	sed -i '' -e 's/\$\\slashfrac{1}{3}\$/⅓/g' sec/dissertacao/materiais_e_metodos.tex
	sed -i '' -e 's/\$18 \/ 68 = \\SI{26.5}{\\percent}\$/18\/68 = 26.5~\\%/g' sec/dissertacao/resultados.tex
	sed -i '' -e 's/\$1 \/ 68 = \\SI{1.5}{\\percent}\$/1\/68 = 1.5~\\%/g' sec/dissertacao/resultados.tex
	sed -i '' -e 's/\$49 \/ 68 = \\SI{72}{\\percent}\$/49\/68 = 72~\\%/g' sec/dissertacao/resultados.tex
	sed -i '' -e 's/\$35 + 14\$/35 + 14/g' sec/dissertacao/resultados.tex
	sed -i '' -e 's/\$\\pm\$/±/g' sec/dissertacao/materiais_e_metodos.tex
	sed -i '' -e 's/\$\\upchi^2\$/χ²/g' sec/dissertacao/materiais_e_metodos.tex
	sed -i '' -e 's/\$\\upchi^2\$/χ²/g' sec/dissertacao/resultados.tex
	sed -i '' -e 's/\$n = 30\$/\\textit{n} = 30/g' sec/dissertacao/discussao.tex
	sed -i '' -e 's/\$\\upchi^2\$/χ²/g' sec/dissertacao/discussao.tex
	sed -i '' -e 's/\\SI{26.5}{\\percent}/26.5~\\%/g' sec/dissertacao/discussao.tex
	sed -i '' -e 's/\$18 \/ 68\$/18\/68/g' sec/dissertacao/discussao.tex
	sed -i '' -e 's/\\SI{72}{\\percent}/72~\\%/g' sec/dissertacao/discussao.tex
	sed -i '' -e 's/\$49 \/ 68\$/49\/68/g' sec/dissertacao/discussao.tex
	sed -i '' -e 's/\$1 \/ 68 = \\SI{1.5}{\\percent}\$/1\/68 = 1.5~\\%/g' sec/dissertacao/discussao.tex
	sed -i '' -e 's/\\SI{26.5}{\\percent}/26.5~\\%/g' sec/dissertacao/conclusao.tex
}

# Remove siglas
remove_siglas()
{
	sed -i '' -e '/\\input{pandoc\/tmp\/sec\/siglas}/d' $(find . -type f -name "*.tex")
	sed -i '' -e '/\\input{pandoc\/tmp\/sec\/dissertacao\/siglas}/d' $(find . -type f -name "dissertacao.tex")
}

# Remove simbolos
remove_simbolos()
{
	sed -i '' -e '/\\input{pandoc\/tmp\/sec\/simbolos}/d' $(find . -type f -name "*.tex")
	sed -i '' -e '/\\input{pandoc\/tmp\/sec\/dissertacao\/simbolos}/d' $(find . -type f -name "dissertacao.tex")
}

# Add Bibliography chapter title
add_bibliography_chapter_title()
{
	sed -i '' -e 's/\\UERJimprimirreferencias.*/PRINTBIBLIOGRAPHY\n\n\\hypertarget{refs}{}/g' $(find . -type f -name "*.tex")
}

# Patch textcites
patch_textcites()
{
	sed -i '' -e 's/\\textcite{Abakay2021}/\\hyperref[ref-Abakay2021]{Abakay et al.} \\cite*{Abakay2021}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\textcite{Alitalo2011}/\\hyperref[ref-Alitalo2011]{Alitalo et al.} \\cite*{Alitalo2011}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\textcite{Andreozzi2005}/\\hyperref[ref-Andreozzi2005]{Andreozzi et al.} \\cite*{Andreozzi2005}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\textcite{Berszakiewicz2021}/\\hyperref[ref-Berszakiewicz2021]{Berszakiewicz et al.} \\cite*{Berszakiewicz2021}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\textcite{Carvalho2015}/\\hyperref[ref-Carvalho2015]{Carvalho et al.} \\cite*{Carvalho2015}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\textcite{Darvall2012}/\\hyperref[ref-Darvall2012]{Darvall et al.} \\cite*{Darvall2012}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\textcite{DeSousaPedrosa2019}/\\hyperref[ref-DeSousaPedrosa2019]{de Sousa Pedrosa et al.} \\cite*{DeSousaPedrosa2019}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\textcite{Mestre2022}/\\hyperref[ref-Mestre2022]{Mestre et al.} \\cite*{Mestre2022}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\textcite{Partsch2005}/\\hyperref[ref-Partsch2005]{Partsch e Partsch} \\cite*{Partsch2005}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\textcite{PereiraDeGodoy2014}/\\hyperref[ref-PereiraDeGodoy2014]{Pereira de Godoy et al.} \\cite*{PereiraDeGodoy2014}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\textcite{Rabe2017}/\\hyperref[ref-Rabe2017]{Rabe et al.} \\cite*{Rabe2017}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\textcite{Sell2014}/\\hyperref[ref-Sell2014]{Sell et al.} \\cite*{Sell2014}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\textcite{VirginiMagalhaes2006}/\\hyperref[ref-VirginiMagalhaes2006]{Virgini-Magalhães et al.} \\cite*{VirginiMagalhaes2006}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\textcites{Alitalo2011}{Mortimer2014}/\\hyperref[ref-Alitalo2011]{Alitalo} \\cite*{Alitalo2011} e \\hyperref[ref-Mortimer2014]{Mortimer e Rockson} \\cite*{Mortimer2014}/g' sec/dissertacao/*.tex
}

# Patch cross-references
patch_cross_references()
{
	# divisions
	sed -i '' -e 's/\\Aref{chap:tcle}/\\hyperref[chaptcle]{APÊNDICE A}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\Aref{chap:lymphicfll}/\\hyperref[chaplymphicfll]{APÊNDICE B}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\Aref{chap:protocolo}/\\hyperref[chapprotocolo]{APÊNDICE C}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\Annref{chap:parecer}/\\hyperref[chapparecer]{ANEXO A}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\titleref{sec:delineamentoDoEstudo}/\\hyperref[sec:delineamentoDoEstudo]{Delineamento do estudo}/g' sec/dissertacao/*.tex

	# figures
	sed -i '' -e 's/\\fref{fig:microcirculacaoSistemaLinfatico}/\\hyperref[fig:microcirculacaoSistemaLinfatico]{Figura 1}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\fref{fig:aparelhoA}/\\hyperref[fig:aparelhoA]{Figura 2(a)}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\fref{fig:aparelhoB}/\\hyperref[fig:aparelhoB]{Figura 2(b)}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\frefs{fig:variaveisMicrocirculatoriasA}{fig:variaveisMicrocirculatoriasB}/Figuras \\hyperref[fig:variaveisMicrocirculatoriasA]{3(a)} e \\hyperref[fig:variaveisMicrocirculatoriasB]{3(b)}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\fref{fig:medidas}/\\hyperref[fig:medidasA]{Figura 4}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\frefs{fig:medidasA}{fig:medidasB}/Figuras \\hyperref[fig:medidasA]{4(a)} e \\hyperref[fig:medidasB]{4(b)}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\fref{fig:sondasA}/\\hyperref[fig:sondasA]{Figura 5(a)}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\fref{fig:sondasB}/\\hyperref[fig:sondasB]{Figura 5(b)}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\frefs{fig:sondasA}{fig:sondasB}/Figuras \\hyperref[fig:sondasA]{5(a)} e \\hyperref[fig:sondasB]{5(b)}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\fref{fig:coletaDeSangue}/\\hyperref[fig:coletaDeSangue]{Figura 6}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\qref{fig:ceap}/\\hyperref[fig:ceap]{Quadro 1}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\qref{fig:lymphicfll}/\\hyperref[fig:lymphicfll1]{Quadro 2}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\qref{fig:ead}/\\hyperref[fig:ead]{Quadro 3}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\qref{fig:isl}/\\hyperref[fig:isl]{Quadro 4}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\qref{fig:vcss}/\\hyperref[fig:vcss]{Quadro 5}/g' sec/dissertacao/*.tex

	# tables
	sed -i '' -e 's/\\tref{tbl:dadosAntropometricos}/\\hyperref[tbl:dadosAntropometricos]{Tabela 1}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\tref{tbl:microcirculacao}/\\hyperref[tbl:microcirculacao]{Tabela 2}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\tref{tbl:variaveisDoppler}/\\hyperref[tbl:variaveisDoppler]{Tabela 3}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\tref{tbl:lymphicfll}/\\hyperref[tbl:lymphicfll]{Tabela 4}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\tref{tbl:dorEVCSS}/\\hyperref[tbl:dorEVCSS]{Tabela 5}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\tref{tbl:volumesEISL}/\\hyperref[tbl:volumesEISL]{Tabela 6}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\tref{tbl:vegfc}/\\hyperref[tbl:vegfc]{Tabela 7}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\ref{tbl:vegfcV1C2Spearman}/\\hyperref[tbl:vegfcV1C2Spearman]{8}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\tref{tbl:vegfcV1C2Spearman}/\\hyperref[tbl:vegfcV1C2Spearman]{Tabela 8}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\ref{tbl:vegfcV2C2Spearman}/\\hyperref[tbl:vegfcV2C2Spearman]{9}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\tref{tbl:vegfcV2C2Spearman}/\\hyperref[tbl:vegfcV2C2Spearman]{Tabela 9}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\ref{tbl:vegfcV2C3Spearman}/\\hyperref[tbl:vegfcV2C3Spearman]{10}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\tref{tbl:vegfcV2C3Spearman}/\\hyperref[tbl:vegfcV2C3Spearman]{Tabela 10}/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\tref{tbl:contingency}/\\hyperref[tbl:contingency]{Tabela 11}/g' sec/dissertacao/*.tex
}

# Patch figures
patch_figures()
{
	sed -i '' -e 's/\\input{pandoc\/tmp\/fig\/dissertacao\/microcirculacao_sistema_linfatico}/FIGURE-MICROCIRCULACAO-SISTEMA-LINFATICO/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\input{pandoc\/tmp\/fig\/dissertacao\/aparelhos}/FIGURE-APARELHOS/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\input{pandoc\/tmp\/fig\/dissertacao\/variaveis_microcirculatorias}/FIGURE-VARIAVEIS-MICROCIRCULATORIAS/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\input{pandoc\/tmp\/fig\/dissertacao\/medidas}/FIGURE-MEDIDAS/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\input{pandoc\/tmp\/fig\/dissertacao\/sondas}/FIGURE-SONDAS/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\input{pandoc\/tmp\/fig\/dissertacao\/coleta_de_sangue}/FIGURE-COLETA-DE-SANGUE/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\input{pandoc\/tmp\/fig\/dissertacao\/lymphicfll}/FIGURE-LYMPHICFLL/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\input{pandoc\/tmp\/fig\/dissertacao\/ead}/FIGURE-EAD/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\input{pandoc\/tmp\/fig\/dissertacao\/vcss}/FIGURE-VCSS/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\input{pandoc\/tmp\/fig\/dissertacao\/ceap}/FIGURE-CEAP/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\input{pandoc\/tmp\/fig\/dissertacao\/isl}/FIGURE-ISL/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\input{pandoc\/tmp\/fig\/dissertacao\/DCF}/FIGURE-DCF/g' sec/dissertacao/*.tex
}

# Patch tables
patch_tables()
{
	sed -i '' -e 's/\\input{pandoc\/tmp\/tbl\/dissertacao\/dados_antropometricos}/TABLE-DADOSANTROPOMETRICOS/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\input{pandoc\/tmp\/tbl\/dissertacao\/microcirculacao}/TABLE-MICROCIRCULACAO/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\input{pandoc\/tmp\/tbl\/dissertacao\/variaveis_doppler}/TABLE-VARIAVEISDOPPLER/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\input{pandoc\/tmp\/tbl\/dissertacao\/lymphicfll}/TABLE-LYMPHICFLL/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\input{pandoc\/tmp\/tbl\/dissertacao\/dor_e_vcss}/TABLE-DOREVCSS/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\input{pandoc\/tmp\/tbl\/dissertacao\/volumes_e_isl}/TABLE-VOLUMESEISL/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\input{pandoc\/tmp\/tbl\/dissertacao\/contingency}/TABLE-CONTINGENCY/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\input{pandoc\/tmp\/tbl\/dissertacao\/vegfc_v1_c2_spearman}/TABLE-VEGFCV1C2SPEARMAN/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\input{pandoc\/tmp\/tbl\/dissertacao\/vegfc_v2_c2_spearman}/TABLE-VEGFCV2C2SPEARMAN/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\input{pandoc\/tmp\/tbl\/dissertacao\/vegfc_v2_c3_spearman}/TABLE-VEGFCV2C3SPEARMAN/g' sec/dissertacao/*.tex
	sed -i '' -e 's/\\input{pandoc\/tmp\/tbl\/dissertacao\/vegfc}/TABLE-VEGFC/g' sec/dissertacao/*.tex
}

# XXX Patch Bibliography
# XXX https://github.com/abntex/biblatex-abnt/issues/74
patch_bibliography()
{
	#XXX sed -i '' -e 's/issue = {Mar.}/month = mar/g' bib/bibliografia.bib
	#XXX sed -i '' -e 's/issue = {Oct.}/month = oct/g' bib/bibliografia.bib
	sed -i '' -e 's/%pages = {E391--E398}/pages = {E391--E398}/g' bib/bibliografia.bib
	sed -i '' -e 's/%pages = {S34--S41}/pages = {S34--S41}/g' bib/bibliografia.bib
	sed -i '' -e 's/%pages = {OT1--06--01}/pages = {OT1--06--01}/g' bib/bibliografia.bib
	sed -i '' -e 's/Byung{-}Boong/ByungBoong/g' bib/bibliografia.bib
}

# Apply patches
(
	cd pandoc/tmp

	patch_sec
	patch_title
	patch_author
	patch_orientador
	patch_enumerate
	patch_tcle_address_block
	patch_tcle_date
	patch_tcle_signature_blocks
	patch_pretextual
	patch_resumo
	patch_abstract
	patch_introducao
	patch_conclusao
	patch_inline_math
	remove_siglas
	remove_simbolos
	add_bibliography_chapter_title
	patch_textcites
	patch_cross_references
	patch_figures
	patch_tables
	patch_bibliography
)
