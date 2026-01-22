#!/bin/sh

replace_termos()
{
	sed -i '' -e 's/\\ceap2/C₂/g' "$1"
	sed -i '' -e 's/\\ceap3/C₃/g' "$1"
	sed -i '' -e 's/\\cytocam/CytoCam®/g' "$1"
	sed -i '' -e 's/\\elastocompressao/elastocompressão/g' "$1"
	sed -i '' -e 's/\\microscan/Microscan®/g' "$1"
	sed -i '' -e 's/\\macrocirculacao/macrocirculação/g' "$1"
	sed -i '' -e 's/\\vegfc/VEGF-C/g' "$1"
}

print_keywords()
{
	cat <<-EOF >> "$1"
	\Keywords{Flebolinfedema\sep Doença venosa crônica\sep Insuficiência venosa crônica\sep Microcirculação\sep Técnica de imagem espectral de iluminação incidente em campo escuro\sep Eco Doppler venoso\sep Classificação CEAP\sep \vegfc}
	EOF
}

print_keywords_dissertacao()
{
	cat <<-EOF >> "$1"
	\Keywords{Flebolinfedema\sep Doença venosa crônica\sep Microcirculação\sep Técnica de imagem espectral de iluminação em campo escuro\sep \cytocam/\microscan\sep Eco Doppler colorido venoso\sep Classificação CEAP\sep \vegfc}
	EOF
}

# dissertacao
grep \titulo dissertacao.tex > dissertacao.xmpdata
sed -i '' -e 's/\\titulo/\\Title/g' dissertacao.xmpdata
cat << EOF >> dissertacao.xmpdata
\Author{Larissa Silvera Porto}
\Language{pt-BR}
EOF
#printf "\Subject{" >> dissertacao.xmpdata
#grep \ceap2 sec/dissertacao/resumo.tex >> dissertacao.xmpdata
#sed -i '' -e '$s/$/}/' dissertacao.xmpdata
print_keywords_dissertacao dissertacao.xmpdata
replace_termos dissertacao.xmpdata

# documento_tcle
cat << EOF > documento_tcle.xmpdata
\Title{Termo de Consentimento Livre e Esclarecido}
\Author{Larissa Silvera Porto}
\Language{pt-BR}
EOF
grep \titulo uerj_fisclinex.tex >> documento_tcle.xmpdata
sed -i '' -e 's/\\titulo/\\Subject/g' documento_tcle.xmpdata
replace_termos documento_tcle.xmpdata
