%%%%% ------------------------------------------------------------------------------------------
%%
%% 2026-11-17: njustUndergrad.cls derives from the archived undergraduate variant.
%% Changes: load the bundled cfg explicitly; drop an unused font dependency;
%% define the existing theorem style before the cfg registers environments.
%% 2026-11-18: revise front matter, running heads, headings and bibliography layout
%% for the undergraduate writing guide posted on 2026-11-06.
%%     This is file `njustThesis.cls',
%%     This file was recreated by Jie Cheng from 'ucasthesis.cls' Ref [1, 2]
%%
%%%%% ------------------------------------------------------------------------------------------
%% GUN
%% It may be distributed and/or modified under the
%% conditions of the LaTeX Project Public License, either version 1.2
%% of this license or (at your option) any later version.
%%
%%%%% ------------------------------------------------------------------------------------------
%%
%% \CharacterTable
%%  {Upper-case    \A\B\C\D\E\F\G\H\I\J\K\L\M\N\O\P\Q\R\S\T\U\V\W\X\Y\Z
%%   Lower-case    \a\b\c\d\e\f\g\h\i\j\k\l\m\n\o\p\q\r\s\t\u\v\w\x\y\z
%%   Digits        \0\1\2\3\4\5\6\7\8\9
%%   Exclamation   \!     Double quote  \"     Hash (number) \#
%%   Dollar        \$     Percent       \%     Ampersand     \&
%%   Acute accent  \'     Left paren    \(     Right paren   \)
%%   Asterisk      \*     Plus          \+     Comma         \,
%%   Minus         \-     Point         \.     Solidus       \/
%%   Colon         \:     Semicolon     \;     Less than     \<
%%   Equals        \=     Greater than  \>     Question mark \?
%%   Commercial at \@     Left bracket  \[     Backslash     \\
%%   Right bracket \]     Circumflex    \^     Underscore    \_
%%   Grave accent  \`     Left brace    \{     Vertical bar  \|
%%   Right brace   \}     Tilde         \~}
%%
%%%%***************************** version infomation *************************************
%%
\NeedsTeXFormat{LaTeX2e}[1995/12/01]
\ProvidesClass{sty/njustUndergrad}
  [2015/03/15 v2.x njustThesis
   document class]
%%%%% ------------------------------------------------------------------------------------------
%%
%%%%*************************** Declare Options *****************************************
%%
%% end-user parameters, each option is declared by one declare option command
\newif\ifNJUST@typeinfo \NJUST@typeinfotrue       % turn on Copyright
%\newif\ifNJUST@typeinfo \NJUST@typeinfofalse     % turn off Copyright
\DeclareOption{notypeinfo}{\NJUST@typeinfofalse}
\DeclareOption{draftinfo}{% draft information reminder
  \NJUST@typeinfotrue%
}
\DeclareOption*{% handle non-implemented options
  \PassOptionsToClass{\CurrentOption}{ctexbook}%
}
%% terminates all options processing
\ProcessOptions\relax
%%%%% ------------------------------------------------------------------------------------------
%%
%%%%*************************** loadclass infomation ************************************
%%
\LoadClass[zihao=-4,a4paper,UTF8]{ctexbook}[2015/03/15]
%%%%% ------------------------------------------------------------------------------------------
%%
%%%%***************************** package infomation ***********************************
%%
%% font
%% math packages
\RequirePackage{mathtools,amsthm,amsfonts,amssymb,bm}
%% graphics packages
\RequirePackage{graphicx,psfrag,flafter,subfigure}
%% page layout and caption format for NJUST undergraduate thesis
\RequirePackage{geometry}
\RequirePackage{caption}
\RequirePackage{fancyhdr}
\RequirePackage{xeCJKfntef}
\RequirePackage{hyperref}
\geometry{a4paper,top=30mm,bottom=24mm,left=25mm,right=25mm,headheight=14pt,headsep=5mm,footskip=4.3mm}
\DeclareCaptionFont{NJUSTcaptionfont}{\songti\zihao{5}}
\captionsetup{font=NJUSTcaptionfont,labelfont=NJUSTcaptionfont,labelsep=space}
% NJUST undergraduate report text style: 小四号宋体，20磅行距，两端对齐。
% 数字和英文字母采用 Times New Roman/roman family by default in XeLaTeX.
\AtBeginDocument{%
  \songti\zihao{-4}%
  \setlength{\baselineskip}{20bp}%
  \setlength{\parindent}{2em}%
  \setlength{\parskip}{0pt}%
}

%% 
%%%%% ------------------------------------------------------------------------------------------
%%
%%%%************************ load class configuretion ************************************
%%
\newtheoremstyle{break}% name
  {}%      Space above, empty = `usual value'
  {}%      Space below
  {\itshape}% Body font
  {}%         Indent amount (empty = no indent, \parindent = para indent)
  {\bfseries}% Thm head font
  {.}%        Punctuation after thm head
  {\newline}% Space after thm head: \newline = linebreak
  {}%         Thm head spec
\AtEndOfPackage{%class cfg loaded after package, makes commands at preamble take effect
  \makeatletter
  \input{sty/njustThesis.cfg}
  \makeatother
}
%%%%% ------------------------------------------------------------------------------------------
%%
%%%%******************************* page layout ******************************************
%%
% Page layout is set by geometry above according to NJUST undergraduate requirement:
% top 30mm, bottom 24mm, left/right 25mm; header/footer positions are controlled
% by headheight/headsep/footskip to match approx. 20mm from page edge.
%%%%% ------------------------------------------------------------------------------------------
%%
%%%%********************* some style control commands ********************************
%%
%% redefine \cleardoublepage to handle both oneside and twoside modes
\def\cleardoublepage{%
  \clearpage%
  \if@twoside%
    \ifodd\c@page%
      % do nothing
    \else%
      \thispagestyle{empty}%
      \hbox{}%
      \newpage%
      \if@twocolumn%
        \hbox{}%
        \newpage%
      \fi%
    \fi%
  \fi}%
%% space used in items title
\newcommand\NJUSTspace{\protect\quad\protect\quad}
%% underline
\def\NJUST@underline[#1]#2{%
  \CJKunderline{\hbox to #1{\hfill#2\hfill}}}
\def\NJUSTunderline{\@ifnextchar[\NJUST@underline\CJKunderline}
%%%%% ------------------------------------------------------------------------------------------
%%
%%%%********************** chinese titlepage items **************************************
%% predefine all the items which will be used later
%%
%% ==============================================
%% header
\newcommand\classification[1]{\def\NJUST@value@classification{#1}}
\newcommand\UDC[1]{}
\newcommand\UDCfootnote[1]{}
\newcommand\confidential[1]{\def\NJUST@value@confidential{#1}}
%%
%% ==============================================
%% title & author
\newcommand\incoverthesis[1]{\def\NJUST@value@incoverthesis{#1}}
\renewcommand\title[2][\NJUST@value@title]{%
  \def\NJUST@value@title{#2}
  \def\NJUST@value@titlemark{#1}}
\renewcommand\author[1]{\def\NJUST@value@author{#1}}
\newcommand\authorNumber[1]{\def\NJUST@value@authorNumber{#1}}
\newcommand\titleUpp[1]{\def\NJUST@value@titleUpp{#1}}
\newcommand\titleLow[1]{\def\NJUST@value@titleLow{#1}}
%%
%% ==============================================
%% advisor & others
\newcommand\advisor[1]{\def\NJUST@value@advisor{#1}}
\newcommand\advisortitle[1]{\def\NJUST@value@advisortitle{#1}}
\newcommand\coadvisor[1]{\def\NJUST@value@coadvisor{#1}}
\newcommand\coadvisortitle[1]{\def\NJUST@value@coadvisortitle{#1}}
\newcommand\degree[1]{\def\NJUST@value@degree{#1}}
\newcommand\major[1]{\def\NJUST@value@major{#1}}
\newcommand\interest[1]{\def\NJUST@value@interest{#1}}
%
\newcommand\school[1]{\def\NJUST@value@school{#1}}
%
%% ==============================================
%% about date 
\newcommand\submitdate[1]{\def\NJUST@value@submitdate{#1}}
\newcommand\incoverdate[1]{\def\NJUST@value@incoverdate{#1}}
%%%%% ------------------------------------------------------------------------------------------
%%
%%%%**************************** make chinese titlepage ********************************
%% 1. cover page
\renewcommand\maketitle{%
  \cleardoublepage
  \thispagestyle{empty}
  \begin{center}
%% ==============================================
%% header
    \songti\zihao{5}
    	\NJUST@label@classification~               
      %% header
	%% header
    % Undergraduate report cover does not show 分类号/密级/UDC.
    % The original underline commands are removed here; otherwise three blank
    % horizontal lines remain even if labels and values are empty in cfg.
    \vspace*{32pt}
%% ==============================================
%% logo
    \parbox[c][4cm][c]{\textwidth}{%
        \centering
        \includegraphics[width=14cm]{img/logo/njust.pdf}
    }%
%% ==============================================
%% title & author
    \vskip 10pt
        {\bf\kaishu\zihao{-0}\NJUST@label@thesis}      %% Thesis title
    \vskip \stretch{2}
      {\vskip 10pt 
      \bf\heiti\zihao{-1}\NJUSTunderline[400pt]{~\NJUST@value@titleUpp~}
      \vskip 10pt
                                \NJUSTunderline[400pt]{~\NJUST@value@titleLow~}} \\
      \songti\zihao{-4}{\NJUST@label@titleLab}
    \vskip \stretch{2}
      {\bf\kaishu\zihao{-2}\NJUSTunderline[180pt]{~\NJUST@value@author~}} \\
      \hspace{0.15cm}\songti\zihao{-4}{\NJUST@label@authorLab} \\
      {\bf\zihao{-2}\NJUSTunderline[180pt]{~\NJUST@value@authorNumber~}} \\
      \hspace{0.15cm}\songti\zihao{-4}{\NJUST@label@authorNumberLabel}\\
    \vskip \stretch{2}
%% ==============================================
%% advisor and others
\normalfont\songti\zihao{4}
\def\tabcolsep{1pt}
\def\arraystretch{1.25}
\begin{tabular}{cc}
      \bf\songti\NJUST@label@advisor   &  \NJUSTunderline[299pt]{{\bf\kaishu\zihao{3}\NJUST@value@advisor} \hspace{4pt} {\kaishu\zihao{4}\NJUST@value@advisortitle}}  \\
      \bf\NJUST@label@coadvisor & \NJUSTunderline[299pt]{{\bf\kaishu\zihao{3}\NJUST@value@coadvisor} \hspace{4pt} {\kaishu\zihao{4}\NJUST@value@coadvisortitle}}  \\
      \bf\songti\NJUST@label@degree    & \NJUSTunderline[299pt]{\bf\kaishu\zihao{3}\NJUST@value@degree}  \\
      \bf\songti\NJUST@label@major    &  \NJUSTunderline[299pt]{\bf\kaishu\zihao{3}\NJUST@value@major}  \\
      \bf\songti\NJUST@label@interest   & \NJUSTunderline[299pt]{\bf\kaishu\zihao{3}\NJUST@value@interest}  \\
      \bf\songti\NJUST@label@submitdate & \NJUSTunderline[299pt]{\bf\rmfamily\zihao{3}\NJUST@value@submitdate}
\end{tabular}
\end{center}
%% ==============================================
%% footnote
 \vspace{2em}
 \NJUST@value@UDCfootnote
%%%%**************************** make backbone & github ********************************
  \clearpage
  \if@twoside
    \thispagestyle{empty}
    \begin{center}
          \kaishu\zihao{5}{\NJUST@value@titleBackbone}
          \vskip  \stretch{8}
          \vfill
          \kaishu\zihao{5}{\NJUST@value@schoolBackbone}
    \end{center}
    \ifNJUST@typeinfo
      \vspace*{\stretch{1}}
      \begin{footnotesize}
        \noindent
        %Typeset by \LaTeXe{} at \CTEX@todayold \\
        %With package from https://github.com/jiec827/njustThesis
        \end{footnotesize}
    \fi
    \cleardoublepage
  \fi
}
%%%%% ------------------------------------------------------------------------------------------
%% 2. page uncover
\newcommand\makeincovertitle{%
  \cleardoublepage
  \thispagestyle{empty}
  \begin{center}
    \vspace*{1.8cm}   % 中文内封页顶部空白，可按需要改成 1.5cm 或 2cm
%% ================================================
%% incoverthesis
    % The undergraduate inner cover begins with the thesis title.
    %\\[2cm]
%% ================================================
%% title
    \bf\heiti\zihao{-1}\NJUST@value@title
    \\[3cm]
%% ================================================
%% info
  \begin{tabular}{rl}
    \bf\kaishu\zihao{-2}\NJUST@label@incoverauthor & \bf\kaishu\zihao{-2}\NJUST@value@author 
    \\[25pt]
    \bf\kaishu\zihao{-2}\NJUST@label@incoveradvisor & {\bf\kaishu\zihao{-2}\NJUST@value@advisor\hspace{4pt}}{\kaishu\zihao{3}\NJUST@value@advisortitle}
    \\
    \bf\kaishu\zihao{-2}\NJUST@label@incovercoadvisor & {\bf\kaishu\zihao{-2}\NJUST@value@coadvisor\hspace{4pt}}{\kaishu\zihao{3}\NJUST@value@coadvisortitle}
  \end{tabular}
%% ================================================
%% school & date
  \vskip \stretch{2}
  \bf\songti\zihao{-2}\NJUST@value@school
  \vskip 8pt
  \bf\songti\zihao{-2}\NJUST@value@incoverdate
\end{center}
\clearpage
\if@twoside
  \thispagestyle{empty}
  \cleardoublepage
\fi
}
%%%%% ------------------------------------------------------------------------------------------
%%
\newcommand\englishtitle[1]{\def\NJUST@value@englishtitle{#1}}
\newcommand\englishauthor[1]{\def\NJUST@value@englishauthor{#1}}
\newcommand\englishadvisor[1]{\def\NJUST@value@englishadvisor{#1}}
\newcommand\englishadvisortitle[1]{\def\NJUST@value@englishadvisortitle{#1}}
\newcommand\englishcoadvisor[1]{\def\NJUST@value@englishcoadvisor{#1}}
\newcommand\englishcoadvisortitle[1]{\def\NJUST@value@englishcoadvisortitle{#1}}
\newcommand\englishdegree[1]{\def\NJUST@value@englishdegree{#1}}
\newcommand\englishmajor[1]{\def\NJUST@value@englishmajor{#1}}
\newcommand\englishinstitute[1]{\def\NJUST@value@englishinstitute{#1}}
\newcommand\englishdate[1]{\def\NJUST@value@englishdate{#1}}
%%%%% ------------------------------------------------------------------------------------------
%%
%%%%*********************** make english titlepage **************************************
%%
\newcommand\makeenglishtitle{%
  \cleardoublepage
  \thispagestyle{empty}
  \begin{center}
    \vspace*{-18pt}
%% ================================================
%% degree
      \rmfamily\zihao{-2} \NJUST@label@englishdegree\NJUST@value@englishdegree
    \vskip 60pt
%% ================================================
%% title
      \rmfamily\bf\zihao{2} \NJUST@value@englishtitle
    \vskip 30pt 
%% ================================================
%% author
      \normalfont\it\zihao{-2}\NJUST@label@englishauthor
      \\
      \bf\zihao{-2}\emph\NJUST@value@englishauthor
    \vskip 60pt 
%% ================================================
%% supervisor
    {\normalfont\itshape\zihao{-2} \NJUST@label@englishadvisor\
      \textbf{\NJUST@value@englishadvisor}%
      \ifx\NJUST@value@englishcoadvisor\@empty\else\
        \&\ \textbf{\NJUST@value@englishcoadvisor}%
      \fi\par}%
    \vskip \stretch{2}
%% ================================================
%% institute & date
      \normalfont\zihao{-2} \NJUST@value@englishinstitute
    \vskip 12pt
      \normalfont\zihao{-2} \NJUST@value@englishdate
  \end{center}
%% ================================================
%% degree
  \clearpage
  \if@twoside
    \thispagestyle{empty}
    \cleardoublepage
  \fi
}
%%%%*********************** make statement titlepage *************************************
%% 1. statement
\cleardoublepage
\thispagestyle{empty}
\newcommand\statement[1]{%
  \vskip -5pt
    \parbox{\textwidth}{\centering\bf\songti\zihao{3}\NJUST@label@statement}
  \vskip 13pt
    \parbox{\textwidth}{\normalfont\zihao{4}\renewcommand{\baselinestretch}{1.6}\hspace{2em}\zihao{4}#1}
  \vskip 1.8cm
    \parbox{\textwidth}{\noindent{}\zihao{4}\NJUST@label@authorsign\hspace{3.5cm}\NJUST@label@signdate}
  \vskip 4.45cm
}%
%% 2. accredit
\newcommand\accredit[1]{%
    \parbox{\textwidth}{\centering\bf\songti\zihao{3}\NJUST@label@accredit}
  \vskip 1.6cm
    \parbox{\textwidth}{\normalfont\zihao{4}\renewcommand{\baselinestretch}{1.6}\hspace{2em}\zihao{4}#1}%
  \vskip 1.8cm
    \parbox{\textwidth}{\noindent{}\zihao{4}\NJUST@label@authorsign\hspace{3.5cm}\NJUST@label@signdate}%
}%
\clearpage
\if@twoside
    \thispagestyle{empty}
\cleardoublepage
\fi
%%%%% ------------------------------------------------------------------------------------------
%% 
%%%%**************************** page setting **************************************
%% set page style by fancyhdr:
  %% The syntax is: \fancyhead[selectors]{output you want}
  %% E Even page
  %% O Odd page
  %% L Left field
  %% C Center field
  %% R Right field
  %% H Header
  %% F Footer
  %% so [CE,RO] will refer to the center of the even pages and to the right side of the odd pages.
%% configure fancy style
\newcommand\pageDegree[1]{\def\NJUST@value@pageDegree{#1}}
%% change page NO to Roman only for frontmatter 
\renewcommand\frontmatter{\cleardoublepage\@mainmatterfalse\pagenumbering{Roman}}
%%
% NJUST undergraduate report header/footer requirement:
% Odd pages:  left = 毕业设计（论文）报告, right = 题目； page number at outer foot.
% Even pages: left = 章节号和名,             right = 毕业设计（论文）报告； page number at outer foot.
\renewcommand{\chaptermark}[1]{%
  \markboth{\if@mainmatter\ifnum\c@secnumdepth>\m@ne \thechapter\quad\fi\fi #1}{}%
}
\renewcommand{\sectionmark}[1]{}%
\fancypagestyle{plain}{%
  \fancyhf{}%
  \fancyhead[LO]{\songti\zihao{-5}\NJUST@label@thesis}%
  \fancyhead[RO]{\songti\zihao{-5}\NJUST@value@titlemark}%
  \fancyhead[LE]{\songti\zihao{-5}\leftmark}%
  \fancyhead[RE]{\songti\zihao{-5}\NJUST@label@thesis}%
  \fancyfoot[RO]{\songti\zihao{-5}\thepage}%
  \fancyfoot[LE]{\songti\zihao{-5}\thepage}%
  \renewcommand{\headrulewidth}{0.4pt}%
  \renewcommand{\footrulewidth}{0pt}%
}
\pagestyle{fancy}
  \fancyhf{}%
  \fancyhead[LO]{\songti\zihao{-5}\NJUST@label@thesis}%
  \fancyhead[RO]{\songti\zihao{-5}\NJUST@value@titlemark}%
  \fancyhead[LE]{\songti\zihao{-5}\leftmark}%
  \fancyhead[RE]{\songti\zihao{-5}\NJUST@label@thesis}%
  \fancyfoot[RO]{\songti\zihao{-5}\thepage}%
  \fancyfoot[LE]{\songti\zihao{-5}\thepage}%
  \renewcommand{\headrulewidth}{0.4pt}%
  \renewcommand{\footrulewidth}{0pt}%
%%
%%%%% ------------------------------------------------------------------------------------------
%%  
%%%%**************************** make abstract & keywords *****************************
% Keep centered heading formatting out of TOC entries and PDF destinations.
\newcommand\NJUST@centeredchapter[2]{%
  \begingroup
  \ctexset{chapter/format={\centering\bfseries#1\zihao{3}}}%
  \Nchapter{#2}%
  \endgroup}

%% 1. CHN abstract
\newenvironment{abstract}
  {\NJUST@centeredchapter{\songti}{\NJUST@label@abstract}}
  {}

%% 2. CHN keywords
\newcommand\keywords[1]{%
  \par\vspace{2ex}\noindent{\bf\songti\zihao{4}\NJUST@label@keywords}#1}

%% 3. Eng abstract
\newenvironment{englishabstract}
  {\NJUST@centeredchapter{\rmfamily}{\NJUST@label@englishabstract}}
  {}

%% 4. Eng keywords
\newcommand\englishkeywords[1]{%
  \par\vspace{2ex}\noindent{\bf\songti\zihao{4}\NJUST@label@englishkeywords}#1}

%%
%% 5. other settings
\renewcommand*\l@chapter[2]{%
  \ifnum \c@tocdepth >\m@ne
    \addpenalty{-\@highpenalty}%
    \vskip 0.5em \@plus\p@
    \setlength\@tempdima{1.5em}%
    \begingroup
      \parindent \z@ \rightskip \@pnumwidth
      \parfillskip -\@pnumwidth
      \leavevmode \bfseries\songti\zihao{4}%
      \advance\leftskip\@tempdima
      \hskip -\leftskip
      #1\nobreak
      \leaders\hbox{$\m@th\mkern 1mu\bm{\bm\cdot}\mkern 1mu$}%
      \hfil \nobreak\hb@xt@\@pnumwidth{\hss #2}\par
      \penalty\@highpenalty
    \endgroup
  \fi
}%
%%%%% ------------------------------------------------------------------------------------------
%%  
%%%%******************************** make contents **************************************
%% 
\renewcommand\tableofcontents{%
    \if@twocolumn
      \@restonecoltrue\onecolumn
    \else
      \@restonecolfalse
    \fi
    {\ctexset{chapter/format={\centering\bfseries\songti\zihao{3}}}\chapter*{\contentsname}}%
    \@mkboth{\contentsname}{\contentsname}%
    {\songti\zihao{-4}\setlength{\baselineskip}{20bp}\@starttoc{toc}}%
    \if@restonecol\twocolumn\fi
    }
\addtocontents{toc}{\let\string\quad\relax}
\newcommand\Nchapter[1]{%
  \if@mainmatter%
    \@mainmatterfalse%
    \chapter{#1}%
    \@mainmattertrue%
  \else
    \chapter{#1}%
  \fi
}
%%%%% ------------------------------------------------------------------------------------------
%%  
%%%%************************* make environments *********************************
%% 0. list of figures, tables and bibtex
%% seperately
\renewcommand*\listoffigures{%
  {\centering
  \chapter*{\listfigurename}%
  \@mkboth{\listfigurename}%
          {\listfigurename}%
  \@starttoc{lof}%% list of figures
  }
}
%%
\renewcommand*\listoftables{%
  {\centering
  \chapter*{\listtablename}%
  \@mkboth{\listtablename}%
          {\listtablename}%
  \@starttoc{lot}%% list of tables
  }
}
%% figure and table
\newcommand*\listoffiguresandtables{%
  {\ctexset{chapter/format={\centering\bfseries\songti\zihao{3}}}%
  \chapter*{\NUST@listfiguresandtablesname}%
  \@mkboth{\NUST@listfiguresandtablesname}%
          {\NUST@listfiguresandtablesname}%
  \begingroup
  \renewcommand*\l@figure{\@dottedtocline{1}{0pt}{4.5em}}%
  \let\l@table\l@figure
  \let\NJUST@numberline\numberline
  \renewcommand*\numberline[1]{\NJUST@numberline{\figurename##1}}%
  \@starttoc{lof}%
  \bigskip       %% space
  \renewcommand*\numberline[1]{\NJUST@numberline{\tablename##1}}%
  \@starttoc{lot}%
  \endgroup
  }
}
%%

%% 1. symbol
\newenvironment{symbolname}
  {\Nchapter{\NJUST@label@symbolname}}
  {}
%% 2. bibliography
\renewenvironment{thebibliography}[1]
     {\NJUST@centeredchapter{\songti}{\bibname}%
      \@mkboth{\bibname}{\bibname}%
      \list{\@biblabel{\@arabic\c@enumiv}}%
           {\settowidth\labelwidth{\@biblabel{#1}}%
            \leftmargin\labelwidth
            \advance\leftmargin\labelsep
            \@openbib@code
            \usecounter{enumiv}%
            \let\p@enumiv\@empty
            \renewcommand\theenumiv{\@arabic\c@enumiv}}%
      \sloppy
      \clubpenalty4000
      \@clubpenalty \clubpenalty
      \widowpenalty4000%
      \sfcode`\.\@m}
     {\def\@noitemerr
       {\@latex@warning{Empty `thebibliography' environment}}%
      \endlist}
%% 3. publications
\newenvironment{publications}[1]
     {{\centering\Nchapter{\NJUST@label@publications}}%
      \@mkboth{\MakeUppercase\NJUST@label@publications}
              {\MakeUppercase\NJUST@label@publications}%
      \list{\@biblabel{\@arabic\c@enumiv}}%
           {\settowidth\labelwidth{\@biblabel{#1}}%
            \leftmargin\labelwidth
            \setlength{\itemsep}{5pt}
	   \setlength{\parsep}{0pt}
	   \setlength{\parskip}{0pt}
            \advance\leftmargin\labelsep
            \@openbib@code
            \usecounter{enumiv}%
            \let\p@enumiv\@empty
            \renewcommand\theenumiv{\@arabic\c@enumiv}}%
      \sloppy
      \clubpenalty4000
      \@clubpenalty \clubpenalty
      \widowpenalty4000%
      \sfcode`\.\@m}
     {\def\@noitemerr
       {\@latex@warning{Empty `publications' environment}}%
      \endlist}
%% 4. resume
\newenvironment{resume}
  {{\centering\Nchapter{\NJUST@label@resume}}}
  {}
\newenvironment{resumesection}[1]
  {{\noindent\normalfont\bfseries #1}
   \list{}{\labelwidth\z@
           \leftmargin 2\ccwd}
   \item\relax}
  {\endlist}
%% 5. resumelist
\newenvironment{resumelist}[1]
  {{\noindent\normalfont\bfseries #1}
   \list{}{\labelwidth\z@
           \leftmargin 4\ccwd
           \itemindent -2\ccwd
           \listparindent\itemindent}
   \item\relax}
  {\endlist}
%% 6. thanks
\renewenvironment{thanks}
  {\NJUST@centeredchapter{\songti}{\NJUST@label@thanks}}
  {}
%%
%%%%% ------------------------------------------------------------------------------------------
%%  
%%%%*************************** public vars for thesis ***********************************
%% 
\newcounter{nlgcounter} 
\newenvironment{nlglist}{%
\begin{list}{{(\arabic{nlgcounter})}} %
    {
     \usecounter{nlgcounter}
     \setlength{\leftmargin}{0cm}   
     \setlength{\parsep}{\parskip}    
     \setlength{\topsep}{1ex}        
     \setlength{\itemsep}{0.4ex plus 0.5ex}        
     \setlength{\labelsep}{0.3em}     
     \setlength{\itemindent}{46pt}    
     \setlength{\listparindent}{27pt} 
    }}
{\end{list}}  
\renewcommand{\labelenumi}{(\theenumi)}
 
%% NJUST undergraduate requirement: links in TOC/citations should not appear colored in final PDF.
\AtBeginDocument{%
  \@ifpackageloaded{natbib}{%
    \renewcommand\bibsection{\NJUST@centeredchapter{\songti}{\bibname}}%
  }{}%
  \hypersetup{hidelinks, colorlinks=false, pdfborder={0 0 0}}%
}

\endinput
%%
%% End of file `njustThesis.cls'.
