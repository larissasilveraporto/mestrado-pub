%% uerj.cls

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{uerj}[2019/11/01 v0.1 uerj.cls]

\PassOptionsToPackage{english,main=brazil}{babel}
\PassOptionsToPackage{brazil,pdfa=true}{hyperref}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{abntex2}}
\DeclareOption{12pt}{\PassOptionsToClass{12pt}{abntex2}}
\DeclareOption{oneside}{\PassOptionsToClass{oneside}{abntex2}}
\ExecuteOptions{12pt}
\ExecuteOptions{oneside}
\ProcessOptions
\LoadClass[a4paper,chapter=TITLE,english,brazil]{abntex2}

\PassOptionsToPackage{strict}{changepage}
\RequirePackage{changepage}
\RequirePackage{csquotes}
\RequirePackage{calc}
\RequirePackage{eso-pic}
\RequirePackage{graphicx}
\RequirePackage{grffile}
\RequirePackage{indentfirst}
\RequirePackage{microtype}
\RequirePackage{pgfgantt}
\RequirePackage{siunitx}
\sisetup{math-micro=\upmu, math-ohm=\upOmega, output-decimal-marker={,}, per-mode={symbol}, text-micro=\ensuremath{\upmu}, text-ohm=\ensuremath{\upOmega}}
\RequirePackage[normalem]{ulem}
\renewcommand{\ULdepth}{.1\baselineskip}
\renewcommand{\ULthickness}{\normalrulethickness}
\RequirePackage{xpatch}
\RequirePackage{pdfpages}

\RequirePackage[style=abnt,ittitles,giveninits,uniquename=mininit,language=auto,autolang=other]{biblatex}

%
% UERJ Chapter style
%
\makechapterstyle{uerj}{%
  \def\MakeTextUppercase{\protect\MakeUppercase}
  \renewcommand{\chapterheadstart}{}

  \ifx \chapternamenumlength \undefined
    \newlength{\chapternamenumlength}
  \fi

  % tamanhos de fontes de chapter e part
   \ifthenelse{\equal{\ABNTEXisarticle}{true}}{%
     \setlength\beforechapskip{\baselineskip}
     \renewcommand{\chaptitlefont}{\ABNTEXsectionfont\ABNTEXsectionfontsize}
   }{%else
     \setlength{\beforechapskip}{0pt}
     \renewcommand{\chaptitlefont}{\ABNTEXchapterfont\ABNTEXchapterfontsize}
   }

  \renewcommand{\chapnumfont}{%
    \ifthenelse{\boolean{abntex@apendiceousecao}}{\bfseries}{\normalfont}}
  \renewcommand{\parttitlefont}{\ABNTEXpartfont\ABNTEXpartfontsize}
  \renewcommand{\partnumfont}{\ABNTEXpartfont\ABNTEXpartfontsize}
  \renewcommand{\partnamefont}{\ABNTEXpartfont\ABNTEXpartfontsize}

  % tamanhos de fontes de section, subsection, subsubsection e subsubsubsection
  \setsecheadstyle{\ABNTEXsectionfont\ABNTEXsectionfontsize\ABNTEXsectionupperifneeded}
  \setsubsecheadstyle{\ABNTEXsubsectionfont\ABNTEXsubsectionfontsize\ABNTEXsubsectionupperifneeded}
  \setsubsubsecheadstyle{\ABNTEXsubsubsectionfont\ABNTEXsubsubsectionfontsize\ABNTEXsubsubsectionupperifneeded}
  \setsubsubsubsecheadstyle{\ABNTEXsubsubsubsectionfont\ABNTEXsubsubsubsectionfontsize\ABNTEXsubsubsubsectionupperifneeded}

  % impressao do numero do capitulo
  \renewcommand{\chapternamenum}{}

  % impressao do nome do capitulo
  \renewcommand{\printchaptername}{%
    \chaptitlefont
    \ifthenelse{\boolean{abntex@apendiceousecao}}{\appendixname}{}%
  }

  % impressao do numero do capitulo
  \renewcommand{\printchapternum}{%
    \tocprintchapter
    \setboolean{abntex@innonumchapter}{false}
    \chapnumfont%
    \thechapter%
    \ifthenelse{\boolean{abntex@apendiceousecao}}{%
      \tocinnonumchapter
      \normalfont\ABNTEXcaptiondelim%
    }{} % else
  }
  \renewcommand{\afterchapternum}{}

  % impressao do capitulo nao numerado
  \renewcommand\printchapternonum{%
    \tocprintchapternonum
    \setboolean{abntex@innonumchapter}{true}%
  }

  % impressao do titulo do capitulo
  \def\printchaptertitle##1{%
    \chaptitlefont%
    \ifthenelse{\boolean{abntex@innonumchapter}}{\centering\ABNTEXchapterupperifneeded{##1}}{%
    \ifthenelse{\boolean{abntex@apendiceousecao}}{%
      \settowidth{\chapternamenumlength}{\printchaptername\printchapternum\afterchapternum}%
      \parbox[t]{\columnwidth-\chapternamenumlength}{\normalfont ##1}%
    }{%
      \settowidth{\chapternamenumlength}{\printchaptername\printchapternum\afterchapternum}%
      \parbox[t]{\columnwidth-\chapternamenumlength}{\ABNTEXchapterupperifneeded{##1}}}%
    }
  }
}
\chapterstyle{uerj}

%
% Lengths
%
\setlength{\parindent}{1.25cm}
\setlength{\parskip}{0cm}
\setlength{\parsep}{0cm}
\setlength{\itemsep}{0cm}
\newlength{\alineasindent}
\setlength{\alineasindent}{2.5cm}
\newlength{\logo}
\setlength{\logo}{1.75cm}
\newlength{\logoskip}
\setlength{\logoskip}{.5\logo - \baselineskip}

% NB: \baselineskip may change depending on the size of the current font.
%     More precisely, the \baselineskip depends on the font being used at
%     the end of the paragraph.
%     Cache its value at the beginning, and use it instead.
\newlength{\UERJbaselineskip} \setlength{\UERJbaselineskip}{\baselineskip}
\setlength{\afterchapskip}{2\UERJbaselineskip}
\setlength{\beforesecskip}{2\UERJbaselineskip}
\setlength{\aftersecskip}{2\UERJbaselineskip}
\setlength{\beforesubsecskip}{2\UERJbaselineskip}
\setlength{\aftersubsecskip}{2\UERJbaselineskip}
\setlength{\beforesubsubsecskip}{2\UERJbaselineskip}
\setlength{\aftersubsubsecskip}{2\UERJbaselineskip}
\setlength{\beforeparaskip}{2\UERJbaselineskip}
\setlength{\afterparaskip}{2\UERJbaselineskip}
\setlength{\beforesubparaskip}{2\UERJbaselineskip}
\setlength{\aftersubparaskip}{2\UERJbaselineskip}
\setlength{\bibitemsep}{\UERJbaselineskip}

%
% Options
%
\newboolean{serif}\setboolean{serif}{false}
\DeclareOption{arial}{\setboolean{serif}{false}}
\DeclareOption{tnr}{\setboolean{serif}{true}}
\ProcessOptions\relax

%
% Font selection
%
\ifthenelse{\boolean{serif}}{
    \RequirePackage[fleqn]{amsmath}
    \RequirePackage{newtxtext}
    \RequirePackage{newtxmath}
    \def\sfdefault{phv}
}{
    \RequirePackage[T1]{fontenc}
    \RequirePackage{textcomp}
    \RequirePackage[fleqn]{amsmath}
    \RequirePackage{sansmathfonts}
    \RequirePackage{helvet}
    \def\rmdefault{ptm}
    \renewcommand{\familydefault}{\sfdefault}
    \RequirePackage{sfmath}
}
\setsecheadstyle{\bfseries}
\setsecnumformat{\normalfont\thesubsection\space}%
\newcommand{\tmpsection}[1]{}
\let\oldsubsection=\subsection
\renewcommand{\subsection}[1]{\oldsubsection{\uline{#1}}}
\frenchspacing
\selectlanguage{brazil}

%
% Math
%
\addto\captionsenglish{\renewcommand{\sin}{\operatorname{sin}}}
\addto\captionsbrazil{\renewcommand{\sin}{\operatorname{sen}}}
\addto\captionsenglish{\renewcommand{\tan}{\operatorname{tan}}}
\addto\captionsbrazil{\renewcommand{\tan}{\operatorname{tg}}}

%
% Listing of symbols and abbreviations
%
\renewenvironment{symbols}{\list{}%
  {\parsep 0em \itemsep 0em
   \itemindent 0em \leftmargin 7em
   \labelsep 1em \labelwidth 6em
   \let\makelabel\symbollabel}}%
{\endlist}

%
% Margins and layout
%
\setlrmarginsandblock{3cm}{2cm}{*}
\setulmarginsandblock{3cm}{2cm}{*}
\setheadfoot{\baselineskip}{\baselineskip}
\checkandfixthelayout[fixed]

%
% Page styles
%
\makepagestyle{tcle}
  \makeevenhead{tcle}{}{}{\thepage}
  \makeoddhead{tcle}{}{}{\thepage}
  \makeevenfoot{tcle}{}{\framebox[0.5\textwidth][l]{\footnotesize Rubrica da participante:\raisebox{-\baselineskip}{}}\hfill\framebox[0.5\textwidth][l]{\footnotesize Rubrica da \imprimirautor:\raisebox{-\baselineskip}{}}}{}
  \makeoddfoot{tcle}{}{\framebox[0.5\textwidth][l]{\footnotesize Rubrica da participante:\raisebox{-\baselineskip}{}}\hfill\framebox[0.5\textwidth][l]{\footnotesize Rubrica da \imprimirautor:\raisebox{-\baselineskip}{}}}{}
\copypagestyle{emptytcle}{tcle}
  \makeevenhead{emptytcle}{}{}{}
  \makeoddhead{emptytcle}{}{}{}

%
% UERJ-specific ABNT Overrides
%
\newcommand{\programa}{\preambulo}
\setboolean{ABNTEXupperchapter}{true}

\setlist[alineas,1]{label={\alph*)},topsep=0pt,itemsep=0pt,leftmargin=\alineasindent+\labelwidth-\labelsep}%

% Fontes
\renewcommand{\ABNTEXpartfont}{\normalfont}
\renewcommand{\ABNTEXpartfontsize}{\normalsize}

\renewcommand{\ABNTEXchapterfont}{\normalfont}
\renewcommand{\ABNTEXchapterfontsize}{\normalsize}

\renewcommand{\ABNTEXsectionfont}{\normalfont}
\renewcommand{\ABNTEXsectionfontsize}{\normalsize}

\renewcommand{\ABNTEXsubsectionfont}{\normalfont}
\renewcommand{\ABNTEXsubsectionfontsize}{\normalsize}

\renewcommand{\ABNTEXsubsubsectionfont}{\normalfont}
\renewcommand{\ABNTEXsubsubsectionfontsize}{\normalsize}

\renewcommand{\ABNTEXsubsubsubsectionfont}{\normalfont}
\renewcommand{\ABNTEXsubsubsubsectionfontsize}{\normalsize}

\renewcommand{\chaptitlefont}{\bfseries}
\setsecnumformat{\normalfont\csname the#1\endcsname\space}

% Cabecalhos
\makeevenhead{abntheadings}{}{}{\normalfont\thepage}
\makeoddhead{abntheadings}{}{}{\normalfont\thepage}
\makeheadrule{abntheadings}{0pt}{0pt}

\makeoddhead{abntchapfirst}{}{}{\normalfont\thepage}

% Capitulos Pretextuais
\makeatletter
\renewcommand{\pretextualchapter}[1]{%
  \addtocounter{abntex@bookmarkcounter}{1}%
  \PRIVATEbookmarkthis{#1}%
  \chapter*[#1]{\centering #1}%
}
\makeatother

% Capitulos Textuais
\newcommand{\textualchapter}[1]{%
  \chapter*[#1]{#1\hfill}%
  \addcontentsline{toc}{chapter}{\texorpdfstring{\MakeTextUppercase{#1}}{#1}}%
}

% Capa
\makeatletter
\renewcommand{\imprimircapa}{%
  \begin{capa}%
    \AddToShipoutPicture*{
      \put(\LenToUnit{3cm},\LenToUnit{\paperheight - \uppermargin - \logo}){
        \includegraphics[height=\logo]{uerj/logo_uerj.pdf}
      }
    }
    \center\large
    \vspace*{\logoskip}\imprimirinstituicao
    \vfill

    \imprimirautor

    \vfill
    {\bfseries\imprimirtitulo}
    \vfill

    \imprimirlocal

    \imprimirdata
  \end{capa}
  \addtocounter{page}{-1}
}
\makeatother

% Folha de Rosto
% \begin{center} adds a \par at the end, the bottom margin won't be 2cm.
% Add \vspace*{-.5\baselineskip}
\makeatletter
\renewcommand{\folhaderostocontent}{%
  \begin{center}
    {\ABNTEXchapterfont\imprimirautor}

    \vfill

    {\ABNTEXchapterfont\bfseries\imprimirtitulo}

    \vfill

    \abntex@ifnotempty{\imprimirpreambulo}{%
      \hfill
      \begin{minipage}{.5\textwidth}
        \SingleSpacing
        \imprimirpreambulo
      \end{minipage}%
      \vfill
    }

    {\imprimirorientadorRotulo~\imprimirorientador}

    \abntex@ifnotempty{\imprimircoorientador}{%
      {\imprimircoorientadorRotulo~\imprimircoorientador}
    }

    \vfill

    \imprimirlocal

    \imprimirdata
    \vspace*{-.5\baselineskip}
  \end{center}
}
\makeatother

% Folha de Rosto UERJ
% \begin{center} adds a \par at the end, the bottom margin won't be 2cm.
% Add \vspace*{-.5\baselineskip}
\makeatletter
\newcommand{\folhaderostocontentuerj}{%
  \begin{center}
    \AddToShipoutPicture*{
      \put(\LenToUnit{6cm - 0.1cm},\LenToUnit{9.35cm - 0.35cm}){
        \includegraphics[width=10cm,keepaspectratio=true]{uerj/marcadagua_uerj.pdf}
      }
    }

    {\ABNTEXchapterfont\imprimirautor}

    \vfill

    {\ABNTEXchapterfont\bfseries\imprimirtitulo}

    \vfill

    \abntex@ifnotempty{\imprimirpreambulo}{%
      \hfill
      \begin{minipage}{.5\textwidth}
        \SingleSpacing
        \imprimirpreambulo
      \end{minipage}%
      \vfill
    }

    {\imprimirorientadorRotulo~\imprimirorientador}

    \abntex@ifnotempty{\imprimircoorientador}{%
      {\imprimircoorientadorRotulo~\imprimircoorientador}
    }

    \vfill

    \imprimirlocal

    \imprimirdata
    \vspace*{-.5\baselineskip}
  \end{center}
}
\makeatother

\newcommand{\imprimirfolhaderostouerj}[1]{%
  \begin{folhaderosto*}{#1}
    \folhaderostocontentuerj
  \end{folhaderosto*}
}

% Verso da Folha de Rosto
% Signature block
\newcommand{\UERJsignature}[2][0.5\linewidth]{%
  \noindent\begin{tabular}{@{}p{#1}@{}}
    \hrule height \ABNTEXsignthickness \\
    \multicolumn{1}{@{}c@{}}{#2}%
  \end{tabular}%
}

% Folha de aprovação UERJ
% Folha de aprovacao - NBR 14724/2011 - 4.2.1.3
\renewenvironment{folhadeaprovacao}[1][\folhadeaprovacaoname]{%
   \clearpage%
   \PRIVATEbookmarkthis{#1}%
   \begin{Spacing}{1.5}
}{\end{Spacing}\PRIVATEclearpageifneeded}

% assinatura com estrela
\setlength{\ABNTEXsignwidth}{10cm}
\renewcommand{\ABNTEXsign}[1]{%
  \parbox[t]{\ABNTEXsignwidth}{\vspace*{\ABNTEXsignskip}%
  \rule{\ABNTEXsignwidth}{\ABNTEXsignthickness}\\%
  \nopagebreak #1\par}%
}
% assinatura sem estrela
\renewcommand{\ABNTEXcsign}[1]%
  {\begingroup\par\ABNTEXsign{#1}\par\endgroup}

% Notas de rodape
\setlength{\footnotesep}{\onelineskip}
\setlength{\footmarkwidth}{0.8em}
\setfootins{2\baselineskip}{\bigskipamount} % XXX vir separadas do texto por dois espaços de 1,5 cm
\footmarkstyle{\textsuperscript{#1}\hfill}
\renewcommand*{\footnoterule}{%
  \kern-3pt%
  \hrule width 10cm
  \kern2.6pt%
}

% Resumo
\providecommand{\referencia}[1]{%
  \SingleSpacing*
  \noindent\raggedright #1.\\[\UERJbaselineskip]
}
\newcommand{\ifnotempty}[2]{%
  \ifthenelse{\not\equal{#1}{}}{#2}{}
}
\newcommand{\chaveA}{}
\newcommand{\chaveB}{}
\newcommand{\chaveC}{}
\newcommand{\chaveD}{}
\newcommand{\chaveE}{}
\newcommand{\chaveF}{}
\newcommand{\chaveG}{}
\newcommand{\chaveH}{}
\providecommand{\palavraschave}[8]{%
  \renewcommand{\chaveA}{#1;}
  \ifnotempty{#2}{\renewcommand{\chaveB}{#2;}}
  \ifnotempty{#3}{\renewcommand{\chaveC}{#3;}}
  \ifnotempty{#4}{\renewcommand{\chaveD}{#4;}}
  \ifnotempty{#5}{\renewcommand{\chaveE}{#5;}}
  \ifnotempty{#6}{\renewcommand{\chaveF}{#6;}}
  \ifnotempty{#7}{\renewcommand{\chaveG}{#7;}}
  \ifnotempty{#8}{\renewcommand{\chaveH}{#8.}}
}
\newlength{\hanglength}
\newcommand{\UERJkeywordsname}{}
\addto\captionsenglish{\renewcommand{\UERJkeywordsname}{Keywords}}
\addto\captionsbrazil{\renewcommand{\UERJkeywordsname}{Palavras-chave}}
\newcommand{\imprimirpalavraschave}{%
  \OnehalfSpacing \settowidth{\hanglength}{\UERJkeywordsname: }
  \noindent \UERJkeywordsname: \parbox[t]{\textwidth-\hanglength}{%
    \raggedright \chaveA\ \chaveB\ \chaveC\ \chaveD\
                 \chaveE\ \chaveF\ \chaveG\ \chaveH
  }
}

\AtBeginDocument{%
  \setlength{\absparindent}{1.25cm}
  \setlength{\absparsep}{\UERJbaselineskip}
  \setlength{\abstitleskip}{2\UERJbaselineskip}
  \pretextual
}

\renewenvironment{resumo}[1][\resumoname]{%
  \PRIVATEbookmarkthis{#1}
  \renewcommand{\abstractnamefont}{\chaptitlefont}
  \renewcommand{\abstractname}{\ABNTEXchapterupperifneeded{#1}}
  \SingleSpacing*
  \begin{abstract}
    \vspace*{-\absparsep}
  }{\end{abstract}\PRIVATEclearpageifneeded}

% Sumario
\setlength{\cftbeforechapterskip}{0pt plus 0pt}
\renewcommand{\cftdotsep}{0.5}
\renewcommand{\cftchapterpresnum}{\normalfont}
\renewcommand{\cftchapteraftersnumb}{\bfseries}
\renewcommand{\cftsectionpresnum}{\normalfont}
\renewcommand{\cftsectionaftersnumb}{\bfseries}
\renewcommand{\cftsubsubsectionpresnum}{\normalsize}
\renewcommand{\cftsubsubsectionaftersnumb}{\normalsize}
\renewcommand{\cftparagraphpresnum}{\normalsize}
\renewcommand{\cftparagraphaftersnumb}{\normalsize}
\renewcommand{\cftchapterleader}{%
              \cftdotfill{\cftchapterdotsep}}
\renewcommand{\cftchapterpagefont}{\normalsize\normalfont}
\renewcommand{\cftsectionpagefont}{\normalfont}
\cftinsertcode{A}{%
    \renewcommand{\cftchapterpresnum}{\bfseries}
  \renewcommand{\cftchapteraftersnum}{\normalfont\hfill\textendash\hfill}}
\setlength{\cftpartnumwidth}{4em}
\setlength{\cftlastnumwidth}{4em}
\setlength{\cftchapternumwidth}{4em}
\setlength{\cftsectionnumwidth}{4em}
\setlength{\cftsubsectionnumwidth}{4em}
\setlength{\cftsubsubsectionnumwidth}{4em}
\setlength{\cftparagraphnumwidth}{4em}
\setlength{\cftbeforechapterskip}{0em}

% Referencias
% N.B.: ABNT NBR 6023:2018
%       Not implemented yet.
%\DeclareFieldFormat{url}{\bibstring{urlfrom}\addcolon\addspace \url{#1}}
%\DefineBibliographyStrings{brazil}{%
%    andothers = {\em et\addabbrvspace al\adddot}
%}
%\DefineBibliographyStrings{english}{%
%    andothers = {\em et\addabbrvspace al\adddot}
%}
\DeclareFieldFormat{url}{\bibstring{urlfrom}\addcolon\addspace$<$\url{#1}$>$}
\DefineBibliographyStrings{brazilian}{%
  may = {maio}
}
\renewrobustcmd*{\bibdaterangesep}{\slash}
\renewrobustcmd*{\bibtimerangesep}{\slash}
\renewcommand*{\textcitedelim}{%
  \iffinalcitedelim
    {\ifnumgreater{\value{textcitetotal}}{2}
       {\iftextcitepunct{\finalandsemicolon}{\finalandcomma}}{}%
     \addspace e}
    {\iftextcitepunct{\addsemicolon}{\addcomma}}%
  \space}
\newcommand{\UERJimprimirreferencias}{%
  \chapter*{\texorpdfstring{\MakeTextUppercase{Refer\^encias}}{Refer\^encias}}
  \addcontentsline{toc}{chapter}{\texorpdfstring{\MakeTextUppercase{Refer\^encias}}{Refer\^encias}}

  \vspace{-2ex} % Compensate for SingleSpacing below
  \begin{SingleSpacing}
    \printbibliography[heading=none]
  \end{SingleSpacing}
}

% Dedicatoria
\renewenvironment{dedicatoria}[1][\dedicatorianame]{%
  \pretextualchapter{#1}\vspace*{\fill}
}{\PRIVATEclearpageifneeded}

% Epigrafe
\renewenvironment{epigrafe}[1][]{%
  \ifthenelse{\equal{#1}{}}{%
    \PRIVATEbookmarkthis{\epigraphname}
  }{\pretextualchapter{#1}}
  \vspace*{\fill}
}{\PRIVATEclearpageifneeded}

% Captions
\captionstyle[\raggedright]{\raggedright}
\makeatletter
\renewcommand{\fonte}[2][\fontename]{%
  \ABNTEXfontereduzida
  \M@gettitle{#2}%
  \memlegendinfo{#2}%
  \par
  \begingroup
     \@parboxrestore
     \if@minipage
       \@setminipage
     \fi
     \captiondelim{\ABNTEXcaptionfontedelim}
     \@makecaption{\normalfont #1}{\ignorespaces\normalfont #2}\par
  \endgroup}
\makeatother

% Apendices
\renewcommand{\appendixrefname}{APÊNDICE~}

\makeatletter
\ifthenelse{\boolean{ABNTEXsumario-abnt-6027-2012}}{
  \settocpreprocessor{chapter}{%
  \let\tempf@rtoc\f@rtoc%
  \ifthenelse{\boolean{abntex@apendiceousecao}}%
  {\def\f@rtoc{%
    \texorpdfstring{\normalfont{\tempf@rtoc}}{\tempf@rtoc}}}%
  {\def\f@rtoc{%
    \texorpdfstring{\MakeTextUppercase{\tempf@rtoc}}{\tempf@rtoc}}}%
  }
  \settocpreprocessor{part}{%
  \let\tempf@rtoc\f@rtoc%
  \def\f@rtoc{%
  \texorpdfstring{\MakeTextUppercase{\tempf@rtoc}}{\tempf@rtoc}}%
  }
}{}
\makeatother

% Annexes
\newcommand*{\annexrefname}{\anexoname~}
\newcommand*{\Annref}[1]{\annexrefname\ref{#1}}

%
% Equations
%
\setlength{\mathindent}{0pt}
\makeatletter
\@removefromreset{equation}{chapter}
\makeatother
\renewcommand{\theequation}{\arabic{equation}}

%
% Images
%
\graphicspath{{$templates$/images/}}
\usepackage[outdir=$templates$/images/]{epstopdf}
\makeatletter
\def\maxwidth{\ifdim\Gin@nat@width>\linewidth\linewidth\else\Gin@nat@width\fi}
\def\maxheight{\ifdim\Gin@nat@height>\textheight\textheight\else\Gin@nat@height\fi}
\makeatother
% Scale images if necessary, so that they will not overflow the page
% margins by default, and it is still possible to overwrite the defaults
% using explicit options in \includegraphics[width, height, ...]{}
\setkeys{Gin}{width=\maxwidth,height=\maxheight,keepaspectratio}
% Set default figure placement to htbp
\makeatletter
\def\fps@figure{htbp}
\makeatother

% Allow cites without parentheses
% Commonly used with \fonte
\DeclareCiteCommand{\nopcite}% >>>3
  {\usebibmacro{cite:init}%
   \usebibmacro{prenote}}%
  {\usebibmacro{citeindex}%
   \usebibmacro{cite}}%
  {}%
  {\usebibmacro{postnote}}% <<<3

%
% Lista de Figuras/Ilustrações
%
\renewcommand{\figurerefname}{Figura}
\addto\captionsbrazil{%
  \renewcommand{\listfigurename}{Lista de figuras}
}
% subfigures
\newsubfloat{figure}
\makeatletter
\renewcommand{\@makesubfloatcaption}[2]{%
  \setbox\@tempboxa\hbox{%
    \@subcapsize
    {\@subcaplabelfont #1}{\@subcapfont\ignorespaces #2}\unskip}%
  \@tempdimb=-\subfloatcapmargin
  \multiply\@tempdimb\tw@
  \advance\@tempdimb\@tempdima
  \hb@xt@\@tempdima{%
    %\hss % left-align the captions
    \ifdim \wd\@tempboxa >\@tempdimb
      \memsubfig@caption{#1}{#2}%
    \else
      \if@shortsubcap
        \memsubfig@caption{#1}{#2}%
      \else
        \box\@tempboxa
      \fi
    \fi
    \hss}}
\makeatother

%
% Gráficos
%
\newcommand*{\graficorefname}{Gráfico}

%
% Quadros
%
\newcommand*{\quadrorefname}{Quadro}

% As listas de figuras, gráficos, quadros, fotografias etc.
% devem ser dispostas em folhas próprias, se o número de itens, por lista,
% for igual a três ou maior que três.
% Caso contrário, os itens podem aparecer em uma só lista
% sob o cabeçalho "LISTA DE ILUSTRAÇÕES".
% Comment the block below to have it on separate pages:
%\newfloat[chapter]{grafico}{lof}{\graficorefname}
%\newfloat[chapter]{quadro}{lof}{\quadrorefname}
%\newlistentry{grafico}{lof}{0}
%\newlistentry{quadro}{lof}{0}
% Given \figurerefname, \graficorefname, and \quadrorefname have
% different lengths, account for this difference when setting
% the \cftXnumwidth.
% Only useful when the block above is uncommented.
%\newlength\cftfigurewidth
%\newlength\cftgraficowidth
%\newlength\cftquadrowidth
%\newlength\cftmaxwidth
%\settowidth{\cftfigurewidth}{\figurerefname}
%\settowidth{\cftgraficowidth}{\graficorefname}
%\settowidth{\cftquadrowidth}{\quadrorefname}
%\setlength{\cftmaxwidth}{\maxof{\cftgraficowidth}{\cftquadrowidth}}
%\setlength\cftfigurenumwidth{\cftmaxwidth - \cftfigurewidth + 2em}
%\setlength\cftgraficonumwidth{2em}
%\setlength\cftquadronumwidth{\cftmaxwidth - \cftquadrowidth + 2em}
%\renewcommand*{\cftfigureaftersnum}{\hfill--\hfill}

%
% Lista de Gráficos
%
\newcommand{\listofgraficosname}{Lista de gráficos}
% Uncomment \newfloat and \newlistentry to have it on separate pages
\newfloat[chapter]{grafico}{logr}{\graficorefname}
\newlistof{listofgraficos}{logr}{\listofgraficosname}
\newlistentry{grafico}{logr}{0}
\setfloatadjustment{grafico}{\scriptsize}

% configurações para atender às regras da ABNT
\counterwithout{grafico}{chapter}
\renewcommand{\cftgraficoname}{\graficorefname\space}
\renewcommand*{\cftgraficoaftersnum}{\hfill--\hfill}
% ---

\newcommand*{\gref}[1]{\graficorefname~\ref{#1}}

%
% Lista de Quadros
%
\newcommand{\listofquadrosname}{Lista de quadros}

% Uncomment \newfloat and \newlistentry to have it on separate pages
\newfloat[chapter]{quadro}{loq}{\quadrorefname}
\newlistof{listofquadros}{loq}{\listofquadrosname}
\newlistentry{quadro}{loq}{0}

% configurações para atender às regras da ABNT
\setfloatadjustment{quadro}{\centering}
\counterwithout{quadro}{chapter}
\renewcommand{\cftquadroname}{\quadrorefname\space}
\renewcommand*{\cftquadroaftersnum}{\hfill--\hfill}
% ---

\newcommand*{\qref}[1]{\quadrorefname~\ref{#1}}

%
% Tables
%
\renewcommand{\tablerefname}{Tabela}
\newcommand{\legendaname}{Legenda}
\addto\captionsenglish{\renewcommand{\legendaname}{Legend}}

% Define o comando \legenda que respeita as configuracoes de caption do memoir ou do caption
\newcommand{\legenda}[2][\legendaname]{\fonte[#1]{#2}}

\newcommand{\UERJtabfontsize}{\ABNTEXfontereduzida}
\AtBeginDocument{%
  % Define o comando \UERJtab{}{}{}{} com caption e legenda da largura do conteudo tabular, tabular*, etc
  % Parece funcionar com qualque pacote
  \newcommand{\UERJtab}[4]{%
    \centering%
    \configurecaptions
    #1%
    \par
    {\UERJtabfontsize%
    #2%
    }%
    \par%
    #3%
    \par%
    \vskip -\baselineskip%
    #4%
  }
  \let\uerjtab\UERJtab
}

%
% PDF
%
\pdfinfoomitdate=1
\pdfsuppressptexinfo=-1

\hypersetup{%
  bookmarksnumbered=true,
  hidelinks,
  pdfauthor={},
  pdfcreator={},
  pdfkeywords={},
  pdfpagemode={UseNone},
  pdfprintscaling={None},
  pdfproducer={},
  pdfstartview=FitH,
  pdfsubject={},
  pdftitle={}
}
\urlstyle{same}
\RequirePackage{pdfx}
