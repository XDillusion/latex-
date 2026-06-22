%
%  uestc-report.cls — 电子科技大学课程报告/实验报告模板
%  基于 ThesisUESTC (bdebye/thesisuestc) 修改
%  适用于课程作业、实验报告、竞赛文档等非学位论文场景
%
%  编译方式：XeLaTeX + BibTeX，推荐 latexmk
%  选项：
%    print    — 双面打印模式（默认）
%    oneside  — 单面模式
%    blind    — 盲审模式（隐去作者/导师信息）
%
%  Copyright 2016-2026 Wen Wang <wangwen1192@outlook.com>
%  Modified 2026 for course report use.
%  This work may be distributed and/or modified under the
%  conditions of the LaTeX Project Public License, either version 1.3
%  of this license or (at your option) any later version.
%

\ProvidesClass{uestc-report}

%--------------------------------------------------------------------------
% 选项声明
%--------------------------------------------------------------------------
\newif\if@blind\@blindfalse
\newif\if@oneside\@onesidefalse

\DeclareOption{blind}{\@blindtrue}
\DeclareOption{oneside}{\@onesidetrue}
\DeclareOption{print}{\@onesidefalse}

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}}
\ProcessOptions\relax

%--------------------------------------------------------------------------
% 加载基础类
%--------------------------------------------------------------------------
\if@oneside
  \LoadClass[12pt, openany, oneside]{book}
\else
  \LoadClass[12pt, openany, twoside]{book}
\fi

%--------------------------------------------------------------------------
% 必要宏包
%--------------------------------------------------------------------------
\RequirePackage{ifxetex}
\RequireXeTeX

\RequirePackage[dvipsnames,svgnames,table]{xcolor}
\RequirePackage{graphicx}
\RequirePackage[font={doublespacing, small}, labelsep=space, skip=6pt]{caption}

\RequirePackage{array}
\RequirePackage{booktabs}
\setlength{\heavyrulewidth}{1.5pt}
\setlength{\lightrulewidth}{0.75pt}
\setlength{\arrayrulewidth}{0.75pt}
\setlength{\cmidrulewidth}{0.75pt}

\RequirePackage{setspace}
\RequirePackage{multirow}
\RequirePackage[tbtags]{amsmath}
\RequirePackage{amssymb}
\RequirePackage{amsthm}
\RequirePackage{lmodern}
\RequirePackage[nopostdot]{glossaries}
\RequirePackage{mathspec}

\RequirePackage{xeCJK}
\RequirePackage{ifplatform}

%--------------------------------------------------------------------------
% 字体设置
%--------------------------------------------------------------------------
\ifwindows
  \setCJKmainfont[AutoFakeBold=true]{SimSun}
  \newCJKfontfamily{\heiti}{SimHei}
  \newfontfamily{\heiti@letter}{SimHei}
  \setallmainfonts{Times New Roman}
\else
\ifmacosx
  \setCJKmainfont[AutoFakeBold=true]{Songti SC}
  \newCJKfontfamily{\heiti}{STHeiti}
  \newfontfamily{\heiti@letter}{STHeiti}
  \setallmainfonts{Times New Roman}
\else
  \setCJKmainfont[AutoFakeBold=true]{fzsong.ttf}
  \newCJKfontfamily{\heiti}{fzhei.ttf}
  \newfontfamily{\heiti@letter}{fzhei.ttf}
  \setallmainfonts[
    BoldFont=timesbd.ttf,
    ItalicFont=timesi.ttf,
    BoldItalicFont=timesbi.ttf,
  ]{times.ttf}
\fi
\fi

\DeclareMathAlphabet{\mathbf}{\eu@enc}{\eu@mathrm}{\bfdefault}{it}
\DeclareMathAlphabet{\mathbd}{\eu@enc}{\eu@mathrm}{\bfdefault}{n}
\newcommand{\bm}{\mathbf}

\RequirePackage{zhnumber}
\RequirePackage{pifont}

\RequirePackage[hyphens]{xurl}
\RequirePackage[hyperfootnotes=false,
    bookmarksnumbered,
    bookmarksdepth=4
]{hyperref}
\hypersetup{
  colorlinks=true,
  citecolor=black,
  linkcolor=black,
  urlcolor=black
}

\RequirePackage{indentfirst}
\RequirePackage{float}
\RequirePackage{fancyvrb}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage{appendix}
\RequirePackage{cite}
\RequirePackage[normalem]{ulem}
\RequirePackage{enumitem}

\RequirePackage[algochapter, boxruled, linesnumbered]{algorithm2e}

\RequirePackage{etoolbox}
\RequirePackage{newfloat}
\RequirePackage[resetlabels]{multibib}
\RequirePackage[nottoc]{tocbibind}
\RequirePackage{pdfpages}

\graphicspath{{./pic/}}

\RequirePackage[titles]{tocloft}
\RequirePackage[labelformat=simple]{subcaption}
\captionsetup[subfigure]{font=small, belowskip=6pt, width=36pt}
\renewcommand{\thesubfigure}{(\alph{subfigure})}
\newcommand{\floatcontinue}{\end{figure}\clearpage\begin{figure}[tb]\ContinuedFloat}

\urlstyle{rm}
\raggedbottom

\newcommand{\thesistablelist}{
  \listoftables
}

%--------------------------------------------------------------------------
% 页面布局
%--------------------------------------------------------------------------
\RequirePackage[a4paper,
  inner=3.17cm, outer=3.17cm, top=2.54cm, bottom=2.54cm,
  bindingoffset=0cm]{geometry}

\setlength{\headheight}{15pt}

%--------------------------------------------------------------------------
% 页眉页脚 — 课程报告专用
%--------------------------------------------------------------------------
\pagestyle{fancy}
\fancyhf{}
\if@oneside
  \fancyhead[C]{\fontsize{10.5pt}{12.6pt}\selectfont 电子科技大学课程报告}
  \fancyfoot[C]{\fontsize{9pt}{10.8pt}\selectfont\thepage}
\else
  % 双面打印：偶数页左 → "电子科技大学课程报告"，奇数页右 → 章名
  \fancyhead[CE]{\fontsize{10.5pt}{12.6pt}\selectfont 电子科技大学课程报告}
  \fancyhead[CO]{\fontsize{10.5pt}{12.6pt}\selectfont\leftmark}
  \fancyfoot[CE,CO]{\fontsize{9pt}{10.8pt}\selectfont\thepage}
\fi
\renewcommand{\headrulewidth}{0.4pt}

\fancypagestyle{plain}{
  \fancyhf{}
  \if@oneside
    \fancyfoot[C]{\fontsize{9pt}{10.8pt}\selectfont\thepage}
  \else
    \fancyfoot[CE,CO]{\fontsize{9pt}{10.8pt}\selectfont\thepage}
  \fi
  \renewcommand{\headrulewidth}{0pt}
}

%--------------------------------------------------------------------------
% 行距与段落
%--------------------------------------------------------------------------
\linespread{1.391}
\setlength\parindent{24pt}

%--------------------------------------------------------------------------
% 章节标题格式
%--------------------------------------------------------------------------
\titlespacing{\chapter}{0pt}{0pt}{18pt}
\titlespacing{\section}{0pt}{18pt}{6pt}
\titlespacing{\subsection}{0pt}{12pt}{6pt}
\titlespacing{\subsubsection}{0pt}{12pt}{6pt}

\renewcommand\thechapter{第\zhnumber{\arabic{chapter}}章}
\renewcommand\thesection{\arabic{chapter}.\arabic{section}}

\renewcommand{\theequation}{\arabic{chapter}-\arabic{equation}}
\renewcommand{\thetable}{\arabic{chapter}-\arabic{table}}
\renewcommand{\thefigure}{\arabic{chapter}-\arabic{figure}}

\captionsetup{width=\textwidth - 84pt}
\captionsetup[figure]{aboveskip=6pt, belowskip=0pt}
\captionsetup[table]{aboveskip=12pt, belowskip=6pt}

\setlength{\intextsep}{9pt}

\AtBeginEnvironment{figure}{%
  \def\@floatboxreset{\centering}%
}

\AtBeginEnvironment{table}{%
  \def\@floatboxreset{\centering}%
}

\AtBeginEnvironment{tabular}{\small}

%--------------------------------------------------------------------------
% 中文标点命令
%--------------------------------------------------------------------------
\newcommand{\chinesecolon}{\char"FF1A}
\newcommand{\chinesespace}{\char"3000}
\newcommand{\chineseperiod}{\char"3002}
\newcommand{\chinesequestion}{\char"FF1F}
\newcommand{\chineseexclamation}{\char"FF01}
\newcommand{\chinesecomma}{\char"FF0C}
\newcommand{\chinesesemicolon}{\char"FF1B}
\newcommand{\chineseleftparenthesis}{\char"FF08}
\newcommand{\chineserightparenthesis}{\char"FF09}

\setcounter{secnumdepth}{3}
\setcounter{tocdepth}{2}

\titleformat{\chapter}[block]
  {\centering\fontsize{15pt}{15pt}\selectfont\heiti\thispagestyle{fancy}}{\thechapter}{7.5pt}{}

\titleformat{\section}[block]
  {\fontsize{14pt}{14pt}\selectfont\heiti}
  {\bfseries\thesection}{7pt}{}

\titleformat{\subsection}[block]
  {\fontsize{14pt}{14pt}\selectfont\heiti}
  {\bfseries\thesubsection}{7pt}{}

\titleformat{\subsubsection}[block]
  {\fontsize{12pt}{12pt}\selectfont\heiti}
  {\bfseries\thesubsubsection}{6pt}{}

%--------------------------------------------------------------------------
% 脚注
%--------------------------------------------------------------------------
\RequirePackage[hang, perpage]{footmisc}
\addtolength{\footnotesep}{0pt}
\setlength{\footnotemargin}{13.5pt}

\renewcommand{\footnotesize}{\fontsize{9pt}{10.8pt}\selectfont}
\renewcommand{\small}{\fontsize{10.5pt}{12.6pt}\selectfont}
\renewcommand\footnotelayout{\fontsize{9}{11.7}\selectfont}

\renewcommand{\thefootnote}{\ifcase\value{footnote}\or\ding{172}\or
\ding{173}\or\ding{174}\or\ding{175}\or\ding{176}\or\ding{177}\or
\ding{178}\or\ding{179}\or\ding{180}\or\ding{181}\fi}

\renewcommand{\footnoterule}{\vfill\noindent\vspace{0.9mm}\hspace{27pt}\rule{5.05cm}{0.02cm}\vspace*{2.6pt}}

\def\@makefntext #1{
  \ifFN@hangfoot
      \bgroup \setbox \@tempboxa \hbox {
          \ifdim
        \footnotemargin >0pt \hb@xt@
                \footnotemargin {\hbox { \normalfont \@thefnmark}\hss }
            \else
              \hbox { \normalfont \@thefnmark}
      \fi
    }
        \leftmargin \wd \@tempboxa
        \rightmargin \z@ \linewidth \columnwidth
          \advance \linewidth -\leftmargin\parshape \@ne
    \leftmargin \linewidth \footnotesize \@setpar {{\@@par }}
    \leavevmode \llap {\box \@tempboxa }\parskip
        \hangfootparskip \relax \parindent
    \hangfootparindent \relax
        \else
          \parindent 1em \noindent
            \ifdim
                \footnotemargin >\z@ \hb@xt@
                \footnotemargin {\hss \hbox { \normalfont \@thefnmark} }
            \else
        \ifdim \footnotemargin =\z@
                    \llap {\hbox { \normalfont \@thefnmark} }
                \else
          \llap {\hb@xt@ -\footnotemargin {\hbox { \normalfont \@thefnmark} \hss }}
        \fi
            \fi
    \fi
        \footnotelayout #1\ifFN@hangfoot \par \egroup
  \fi
}

%--------------------------------------------------------------------------
% 空白页控制
%--------------------------------------------------------------------------
\newcounter{pseudopage}
\setcounter{pseudopage}{0}
\AddToHook{shipout/before}{\stepcounter{pseudopage}}

\newcommand\blankpage{%
  \newpage
  \null
  \thispagestyle{empty}%
  \addtocounter{pseudopage}{-1}%
  \newpage
}

\newcommand{\noforceblankpage}{
  \renewcommand{\blankpage}{
    \newpage
  }
}

%--------------------------------------------------------------------------
% 中文摘要
%--------------------------------------------------------------------------
\newenvironment{chineseabstract}{
  \pdfbookmark{中文摘要}{chineseabstract}
  \setcounter{pseudopage}{1}
  \chapter*{\heiti 摘\chinesespace 要}
  \fancyhf{}
  \fancyhead[C]{\fontsize{10.5pt}{12.6pt}\selectfont 摘要}
  \fancyfoot[CE,CO]{\fontsize{9pt}{10.8pt}\selectfont\Roman{pseudopage}}
}{
  \ifodd\value{page}\blankpage\else\newpage\fi
}

\newcommand{\chinesekeyword}[1]{
  \vspace{\baselineskip}
  \noindent
  \@hangfrom{\makebox[48pt][l]{\textbf{关键词\chinesecolon}}}#1
}

%--------------------------------------------------------------------------
% 英文摘要
%--------------------------------------------------------------------------
\newenvironment{englishabstract}{
  \pdfbookmark{英文摘要}{englishabstract}
  \chapter*{\bfseries ABSTRACT}
    \fancyhf{}
    \fancyhead[C]{\fontsize{10.5pt}{12.6pt}\selectfont ABSTRACT}
    \fancyfoot[CE,CO]{\fontsize{9pt}{10.8pt}\selectfont\Roman{pseudopage}}
}{
  \ifodd\value{page}\blankpage\else\newpage\fi
}

\newcommand{\englishkeyword}[1]{
  \vspace{\baselineskip}
  \noindent
  \@hangfrom{\makebox[2.1cm][l]{\textbf{Keywords:}}}#1
}

%--------------------------------------------------------------------------
% 目录
%--------------------------------------------------------------------------
\AddToHook{shipout/before}{\addtocontents{toc}{
  \protect\cftsetpnumwidth{\widthof{\thepage}-1pt}
}}

\AddToHook{shipout/before}{\addtocontents{lof}{
  \protect\cftsetpnumwidth{\widthof{\thepage}-1pt}
}}

\AddToHook{shipout/before}{\addtocontents{lot}{
  \protect\cftsetpnumwidth{\widthof{\thepage}-1pt}
}}

\tocloftpagestyle{fancy}
\renewcommand{\cftchappagefont}{\normalfont}
\renewcommand\cftchapleader{\cftdotfill{\cftdotsep}}

\renewcommand{\cftdotsep}{0.4}

\setlength{\cftbeforetoctitleskip}{0pt}
\setlength{\cftaftertoctitleskip}{18pt}
\setlength{\cftbeforechapskip}{0pt}

\addtolength{\cftchapnumwidth}{25pt}

\cftsetindents{section}{21pt}{22pt}
\cftsetindents{subsection}{44pt}{31pt}
\cftsetindents{subsubsection}{76pt}{41pt}

\renewcommand{\cfttoctitlefont}{\fontsize{15pt}{15pt}\selectfont\heiti}
\renewcommand\cftchapfont{\heiti}

%--------------------------------------------------------------------------
% 封面信息存储
%--------------------------------------------------------------------------
\newcommand{\zh@thetitle}{\chinesespace}
\newcommand{\zh@theauthor}{\chinesespace}
\newcommand{\zh@thedate}{\chinesespace}
\newcommand{\zh@theschool}{\chinesespace}
\newcommand{\zh@themajor}{\chinesespace}
\newcommand{\zh@theadvisor}{\chinesespace}
\newcommand{\zh@thecoursename}{\chinesespace}
\newcommand{\zh@thestudentid}{\chinesespace}

\renewcommand{\title}[1]{\renewcommand{\zh@thetitle}{#1}}
\renewcommand{\author}[1]{\renewcommand{\zh@theauthor}{#1}}
\newcommand{\school}[1]{\renewcommand{\zh@theschool}{#1}}
\newcommand{\major}[1]{\renewcommand{\zh@themajor}{#1}}
\newcommand{\advisor}[1]{\renewcommand{\zh@theadvisor}{#1}}
\newcommand{\coursename}[1]{\renewcommand{\zh@thecoursename}{#1}}
\newcommand{\studentid}[1]{\renewcommand{\zh@thestudentid}{#1}}
\renewcommand{\date}[1]{\renewcommand{\zh@thedate}{#1}}

%--------------------------------------------------------------------------
% 封面 — 课程报告风格
%--------------------------------------------------------------------------
\newcommand{\makecover}{
\thispagestyle{empty}
\setlength{\extrarowheight}{9pt}
\pdfbookmark{封面}{cover}
\begin{center}
  % 校名
  \fontsize{22pt}{22pt}\selectfont\heiti 电\hspace{0.5em}子\hspace{0.5em}科\hspace{0.5em}技%
    \hspace{0.5em}大\hspace{0.5em}学 \\[7bp]
  \fontsize{12pt}{12pt}\selectfont UNIVERSITY OF ELECTRONIC SCIENCE
    AND TECHNOLOGY OF CHINA \\[36bp]

  % Logo
  \includegraphics[width=180bp]{logo.pdf} \\[40bp]

  % 报告标题
  {\fontsize{42pt}{42pt}\selectfont\heiti 课\chinesespace 程\chinesespace 报\chinesespace 告} \\[24bp]
  \fontsize{16pt}{16pt}\selectfont COURSE REPORT \\[48bp]

  % 课程名称
  \if@blind
    \begin{tabular}{lp{4.2in}}
      \bfseries\fontsize{18pt}{18pt}\selectfont 课程名称 & \multirow[t]{2}{4.2in}{
          \centering\bfseries\fontsize{18pt}{18pt}\selectfont
          \zh@thecoursename
      } \\
      \cline{2-2}
              & \\
      \cline{2-2}
    \end{tabular}\hspace*{\fill} \\[\baselineskip]
    \begin{tabular}{>{\bfseries\fontsize{16pt}{16pt}\selectfont}l
        >{\centering\arraybackslash\bfseries\fontsize{16pt}{16pt}\selectfont}
        p{3.77in}p{15pt}}
        专\chinesespace\chinesespace 业 & \zh@themajor & \\
      \cline{2-2}
      学\chinesespace\chinesespace 院 & \zh@theschool &\\
      \cline{2-2}
    \end{tabular}
  \else
    \begin{tabular}{lp{4.2in}}
      \bfseries\fontsize{18pt}{18pt}\selectfont 课程名称 & \multirow[t]{2}{4.2in}{
          \centering\bfseries\fontsize{18pt}{18pt}\selectfont
          \zh@thecoursename
      } \\
      \cline{2-2}
              & \\
      \cline{2-2}
    \end{tabular}\hspace*{\fill} \\[\baselineskip]
    \begin{tabular}{>{\bfseries\fontsize{16pt}{16pt}\selectfont}l
        >{\centering\arraybackslash\bfseries\fontsize{16pt}{16pt}\selectfont}
        p{3.77in}p{15pt}}
        报告题目 & \zh@thetitle & \\
      \cline{2-2}
      专\chinesespace\chinesespace 业 & \zh@themajor & \\
      \cline{2-2}
      学\chinesespace\chinesespace 号 & \zh@thestudentid & \\
      \cline{2-2}
      姓\chinesespace\chinesespace 名 & \zh@theauthor &\\
      \cline{2-2}
      指导教师 & \zh@theadvisor &\\
      \cline{2-2}
      学\chinesespace\chinesespace 院 & \zh@theschool &\\
      \cline{2-2}
    \end{tabular}
  \fi

  \vfill
  {\fontsize{14pt}{14pt}\selectfont \zh@thedate}
\end{center}
\newpage
\setcounter{page}{1}
\setlength{\extrarowheight}{2pt}
}

%--------------------------------------------------------------------------
% 中英文名称
%--------------------------------------------------------------------------
\renewcommand{\contentsname}{目\hspace{6pt}录}
\renewcommand{\bibname}{参考文献}
\renewcommand{\figurename}{图}
\renewcommand{\tablename}{表}
\renewcommand{\listfigurename}{图目录}
\renewcommand{\listtablename}{表目录}

%--------------------------------------------------------------------------
% 图目录
%--------------------------------------------------------------------------
\pretocmd{\listoffigures}{
    \newpage
  \fancyhf{}
  \fancyhead[C]{\fontsize{10.5pt}{12.6pt}\selectfont\listfigurename}
  \fancyfoot[CE,CO]{\fontsize{9pt}{10.8pt}\selectfont\Roman{pseudopage}}
  \addtolength{\cftfignumwidth}{12pt}
  \renewcommand{\cftfigpresnum}{\figurename}
  \addtocontents{toc}{\protect\setcounter{tocdepth}{-1}}
}{}{}

\newcommand{\thesisfigurelist}{
  \listoffigures
}

%--------------------------------------------------------------------------
% 表目录
%--------------------------------------------------------------------------
\pretocmd{\listoftables}{
    \newpage
  \fancyhf{}
  \fancyhead[C]{\fontsize{10.5pt}{12.6pt}\selectfont\listtablename}
  \fancyfoot[CE,CO]{\fontsize{9pt}{10.8pt}\selectfont\Roman{pseudopage}}
  \addtolength{\cfttabnumwidth}{12pt}
  \renewcommand{\cfttabpresnum}{\tablename}
  \addtocontents{toc}{\protect\setcounter{tocdepth}{-1}}
}{}{}

%--------------------------------------------------------------------------
% 算法
%--------------------------------------------------------------------------
\SetAlgorithmName{算法}{算法}{算法列表}
\renewcommand\thealgocf{\arabic{chapter}-\arabic{algocf}}
\SetAlgoCaptionSeparator{\null}
\AtBeginEnvironment{algorithm}{\vspace{9pt}}
\AfterEndEnvironment{algorithm}{\vspace{9pt}}

%--------------------------------------------------------------------------
% 缩略词表
%--------------------------------------------------------------------------
\newacronymstyle{acronym-uestc}{
  \ifglshaslong{\glslabel}{\glsgenacfmt}{\glsgenentryfmt}
}{
  \renewcommand*{\GenericAcronymFields}{
    first={\the\glslongtok\space\protect\paren{\the\glsshorttok}},
    description={\the\glslongtok}}
  \renewcommand*{\genacrfullformat}[2]{%
    \glsentrydesc{##1}~(\glsentrylong{##1},\space%
    \glsentryshort{##1})%
  }
  \renewcommand*{\acronymentry}[1]{%
    \acronymfont{\glsentryshort{##1}}%
  }
}
\setacronymstyle{acronym-uestc}

\newglossarystyle{uestc-chinese}{
  \setlength{\glsdescwidth}{.3\textwidth}
  \setlength{\glspagelistwidth}{.3\textwidth}
  \renewenvironment{theglossary}%
  {\begin{longtable}{lp{\glsdescwidth}p{\glspagelistwidth}}}%
    {\end{longtable}}%
  \renewcommand*{\glossaryheader}{%
    \heiti 缩略词 &\heiti 英文全称 &
    \heiti 中文全称 \tabularnewline\endhead}%
  \renewcommand*{\glsgroupheading}[1]{}%
  \renewcommand{\glossentry}[2]{
    \glsentryitem{##1}\glstarget{##1}{\glossentryname{##1}} &
    \glsentrylong{##1} & \glsentrydesc{##1}\tabularnewline
  }
  \renewcommand*{\subglossentry}[3]{
    \glossentry{##2}{##3}}
}

\defglsentryfmt{%
  \ifglshaslong{\glslabel}{%
    \glsgenacfmt%
  }{%
    \ifglsused{\glslabel}{%
      \glsgenentryfmt%
    }{%
      \glsgenentryfmt%
    }%
  }%
}

\newcommand{\thesisglossarylist}{
  \newpage
  \fancyhf{}
  \fancyhead[C]{\fontsize{10.5pt}{12.6pt}\selectfont 缩略词表}
  \fancyfoot[CE,CO]{\fontsize{9pt}{10.8pt}\selectfont\Roman{pseudopage}}
  \pdfbookmark{缩略词表}{glossary}
  \printglossary[style=uestc-chinese, title={\protect\centering 缩略词表}, nonumberlist, nogroupskip]
  \newpage
}

%--------------------------------------------------------------------------
% 目录命令
%--------------------------------------------------------------------------
\pretocmd{\tableofcontents}{
  \newpage
  \ifodd\value{page}\newpage\else\blankpage\fi
  \fancyhf{}
  \fancyhead[C]{\fontsize{10.5pt}{12.6pt}\selectfont 目录}
  \fancyfoot[CE,CO]{\fontsize{9pt}{10.8pt}\selectfont\Roman{pseudopage}}
  \pdfbookmark{目录}{toc}
}{}{}

\newcommand{\thesistableofcontents}{
  \tableofcontents
}

\renewcommand{\chaptermark}[1]{\markboth{\thechapter\hspace{5.25pt}#1}{}}

%--------------------------------------------------------------------------
% 致谢
%--------------------------------------------------------------------------
\newcommand{\thesisacknowledgement}{
  \addtocontents{toc}{\protect\setcounter{tocdepth}{0}}
  \setcounter{section}{0}
  \chapter*{致\hspace{12pt}谢}
  \addcontentsline{toc}{chapter}{致\hspace{12pt}谢}
  \markboth{致谢}{致谢}
  \thispagestyle{fancy}
}

%--------------------------------------------------------------------------
% 正文起始（切换阿拉伯页码 + 标准页眉）
%--------------------------------------------------------------------------
\newcommand{\thesiscontent}{
  \newpage
  \clearpage{\thispagestyle{empty}\cleardoublepage}
  \addtocontents{toc}{\protect\setcounter{tocdepth}{2}}
  \if@oneside
    \fancyhf{}
    \fancyhead[C]{\fontsize{10.5pt}{12.6pt}\selectfont 电子科技大学课程报告}
    \fancyfoot[C]{\fontsize{9pt}{10.8pt}\selectfont\thepage}
  \else
    \fancyhf{}
    \fancyhead[CE]{\fontsize{10.5pt}{12.6pt}\selectfont 电子科技大学课程报告}
    \fancyhead[CO]{\fontsize{10.5pt}{12.6pt}\selectfont\leftmark}
    \fancyfoot[CE,CO]{\fontsize{9pt}{10.8pt}\selectfont\thepage}
  \fi
  \pagenumbering{arabic}
}

%--------------------------------------------------------------------------
% 自动切换正文页眉（第一章开始时）
%--------------------------------------------------------------------------
\pretocmd{\@chapter}{
  \ifdefined\@BODY
  \else
  \ifnum\value{chapter}=0
      \thesiscontent
    \fi
  \fi
}{}{}

\apptocmd{\@chapter}{
  \ifdefined\@BODY
  \else
    \ifnum\value{chapter}=1
      \chaptermark{绪论}
      \setcounter{page}{1}
    \fi
  \fi
  \def\@BODY{\null}
}{}{}

%--------------------------------------------------------------------------
% 附录
%--------------------------------------------------------------------------
\newcommand{\thesisappendix}{
  \newpage
  \appendix
  \interlinepenalty=0
  \addtocontents{toc}{\protect\setcounter{tocdepth}{2}}
  \titleformat{\chapter}[block]
    {\centering\fontsize{15pt}{15pt}\selectfont\heiti\thispagestyle{fancy}}{\thechapter}{7.5pt}{}
  \renewcommand{\thechapter}{附录\Alph{chapter}}
  \renewcommand{\appendixname}{附录}
  \renewcommand{\thesection}{\Alph{chapter}.\arabic{section}}
  \renewcommand{\theequation}{\alph{chapter}-\arabic{equation}}
  \renewcommand{\thetable}{\alph{chapter}-\arabic{table}}
  \renewcommand{\thefigure}{\alph{chapter}-\arabic{figure}}
  \renewcommand{\thetheorem}{\alph{chapter}.\arabic{theorem}}
  \renewcommand{\theaxiom}{\alph{chapter}.\arabic{axiom}}
  \renewcommand{\thecorollary}{\alph{chapter}.\arabic{corollary}}
  \renewcommand{\thelemma}{\alph{chapter}.\arabic{lemma}}
  \renewcommand{\thedefinition}{\alph{chapter}.\arabic{definition}}
  \renewcommand{\theexample}{\alph{chapter}.\arabic{example}}
}

\newcommand{\thesissingleappendix}{
  \newpage
  \appendix
  \interlinepenalty=0
  \addtocontents{toc}{\protect\setcounter{tocdepth}{2}}
  \titleformat{\chapter}[block]
    {\centering\fontsize{15pt}{15pt}\selectfont\heiti\thispagestyle{fancy}}{附\hspace{12pt}录}{7.5pt}{}
  \renewcommand{\appendixname}{附录}
  \renewcommand{\thesection}{A.\arabic{section}}
  \renewcommand{\theequation}{a-\arabic{equation}}
  \renewcommand{\thetable}{a-\arabic{table}}
  \renewcommand{\thefigure}{a-\arabic{figure}}
  \renewcommand{\thetheorem}{a.\arabic{theorem}}
  \renewcommand{\theaxiom}{a.\arabic{axiom}}
  \renewcommand{\thecorollary}{a.\arabic{corollary}}
  \renewcommand{\thelemma}{a.\arabic{lemma}}
  \renewcommand{\thedefinition}{a.\arabic{definition}}
  \renewcommand{\theexample}{a.\arabic{example}}
  \chapter*{附\hspace{12pt}录}
  \addcontentsline{toc}{chapter}{附录}
  \markboth{附录}{附录}
}

%--------------------------------------------------------------------------
% 参考文献
%--------------------------------------------------------------------------
\renewcommand{\@biblabel}[1]{[#1]\hfill}

\newcounter{report@bib@total}
\pretocmd{\bibitem}{\stepcounter{report@bib@total}}{}{}

\newcommand{\bstlabelmark}{lo}

\AtBeginDocument{%
  \@ifundefined{report@bib@prevcount}{\def\report@bib@prevcount{0}}{}%
  \ifnum\report@bib@prevcount>99\relax
    \renewcommand{\bstlabelmark}{loo}%
    \setlength{\labelsep}{3pt}%
  \fi
}

\newenvironment{thesisthebibliography}{%
  \begin{thebibliography}{\bstlabelmark}%
  \AtEndDocument{%
    \if@filesw
      \immediate\write\@auxout{%
        \string\gdef\string\report@bib@prevcount{\arabic{report@bib@total}}%
      }%
    \fi
  }%
}{%
  \end{thebibliography}%
}

\newcommand{\thesisbibliography}[1]{%
  \bibliographystyle{thesis-uestc}%
  \AtEndDocument{%
    \if@filesw
      \immediate\write\@auxout{%
        \string\gdef\string\report@bib@prevcount{\arabic{report@bib@total}}%
      }%
    \fi
  }%
  \bibliography{#1}%
}

%--------------------------------------------------------------------------
% 定理环境
%--------------------------------------------------------------------------
\theoremstyle{definition}
\newtheorem{definition}{定义}[chapter]
\newtheorem{theorem}{定理}[chapter]
\newtheorem{lemma}{引理}[chapter]
\newtheorem{corollary}{推论}[chapter]
\newtheorem{axiom}{公理}[chapter]
\newtheorem{proposition}{命题}[chapter]
\newtheorem{example}{例}[chapter]
\theoremstyle{remark}
\newtheorem{remark}{注}[chapter]

\endinput
