\NeedsTeXFormat{LaTeX2e}
\RequirePackage{xkeyval,expl3,xparse,ifxetex}
\ProvidesClass{cupbthesis}[2022/05/16 v0.1 China University of Petroleum thesis class, (c) Copyright 2022 by AlphaZTX]
\LoadClass[openany]{book}
% 通过 ctex 宏包设置字号，但是不保留其他功能。
\RequirePackage[fontset=none,zihao=-4]{ctex}
% 行距设置，参考 zhlineskip 宏包文档。（1.625/1/2=1.354）
\linespread{1.354}

% 检查当前编译器，使用 xelatex 编译。
\ifXeTeX\else
\errmessage{You must compile this document with ``XeLaTeX''!}
\fi

% 页面格式通过 geometry 提供支持。
\RequirePackage[driver=xetex]{geometry}
\geometry{left=3cm,right=3cm,top=3.6cm,bottom=4cm,footskip=2cm,headsep=1.2cm}
\parskip0pt

% 通过 fontspec 设置全局字体。
% fontspec 由 ctex 自动调用，因此需要把选项 pass 过去。
\PassOptionsToPackage{no-math}{fontspec}
\setmainfont{Times New Roman}
\setsansfont{Arial}
\setmonofont{Courier New}
% 其他操作系统备选项：
% \setmainfont{TeX Gyre Termes}
% \setsansfont{TeX Gyre Heros}
% \setmonofont{TeX Gyre Cursor}

% 中文支持。
\RequirePackage{xeCJK}
\setCJKmainfont{SimSun}[AutoFakeBold = 4, AutoFakeSlant = 0.1667]
\setCJKsansfont{SimHei}[AutoFakeBold = 4, AutoFakeSlant = 0.1667]
\setCJKmonofont{FangSong}[AutoFakeBold = 4, AutoFakeSlant = 0.1667]
\newCJKfontfamily[zyst]\song{SimSun}[AutoFakeBold = 4, AutoFakeSlant = 0.1667]
\newCJKfontfamily[zyht]\hei{SimHei}[AutoFakeBold = 4, AutoFakeSlant = 0.1667]
\newCJKfontfamily[zyfs]\fang{FangSong}[AutoFakeBold = 4, AutoFakeSlant = 0.1667]
\newCJKfontfamily[zyfsbt]\btfang{FangSong}[AutoFakeBold = 5, AutoFakeSlant = 0.1667]
% 将数字 ①②③④⑤⑥⑦⑧⑨⑩ 视为 CJK，从而可以直接输入。
\xeCJKsetcharclass{"2460}{"249B}{1}

% 通过 unicode-math 提供数学支持，使用需注意
\RequirePackage{amsmath}
\RequirePackage[mathrm=sym,mathbf=sym,mathit=sym]{unicode-math}
\setmathfont{XITS Math}

% bm 命令，防止某些人还用 bm。参考 [https://zhuanlan.zhihu.com/p/490075422]
% 使用 LaTeX3 语法
\ExplSyntaxOn
\cs_new:Npn { \bm } #1 {
  \ifmmode
    % 判断 first token 的 catcode 是否为字母，这个功能对希腊字母比较局限
    \tl_if_head_eq_catcode:nNTF { #1 } A 
      { \mathbfit{#1} } 
      { \mathbf{#1} }
  \else
    \textbf{#1}
  \fi
}
\ExplSyntaxOff

% 插图、变换
\RequirePackage{xcolor}
\RequirePackage{graphicx}

% 标题选择
\def\@@thesis@name{毕业论文}
\DeclareOption{thesis}{\gdef\@@thesis@name{毕业论文}}
\DeclareOption{project}{\gdef\@@thesis@name{毕业设计}}
\def\@totaltitle@text{本科生\@@thesis@name}
%\def\@totaltitle{{\fontsize{36pt}{36pt}\selectfont\scalebox{1}[1.35]{\bfseries\@totaltitle@text}}}
\def\@totaltitle{{\fontsize{48pt}{48pt}\selectfont\scalebox{1}[1.35]{\bfseries\@totaltitle@text}}}
\ProcessOptions\relax
\RequirePackage{xkeyval}
\define@key{cupset}{title}[（题目）]{\gdef\cupset@opt@title{#1}}
\define@key{cupset}{entitle}[（Title）]{\gdef\cupset@opt@entitle{#1}}
\define@key{cupset}{school}[（学院名称）]{\gdef\cupset@opt@school{#1}}
\define@key{cupset}{major}[（专业名称）]{\gdef\cupset@opt@major{#1}}
\define@key{cupset}{student}[（学生姓名）]{\gdef\cupset@opt@student{#1}}
\define@key{cupset}{teacher}[（指导教师）]{\gdef\cupset@opt@teacher{#1}}
\define@key{cupset}{code}[（单位代码）]{\gdef\cupset@opt@code{#1}}
\define@key{cupset}{stunum}[（学号）]{\gdef\cupset@opt@stunum{#1}}
\define@key{cupset}{datefrom}[（日期 1）]{\gdef\cupset@opt@datefrom{#1}}
\define@key{cupset}{dateto}[（日期 2）]{\gdef\cupset@opt@dateto{#1}}
\ProcessOptionsX

\setkeys{cupset}{
  title    = {\textcolor{red}{题目}},
  entitle  = {\textcolor{red}{Title}},
  school   = {\textcolor{red}{学院名称}},
  major    = {\textcolor{red}{专业名称}},
  student  = {\textcolor{red}{学生姓名}},
  teacher  = {\textcolor{red}{指导教师}},
  code     = {\textcolor{red}{单位代码}},
  stunum   = {\textcolor{red}{学号}},
  datefrom = {\textcolor{red}{日期 1}},
  dateto   = {\textcolor{red}{日期 2}},
}
\newcommand{\thesissetup}[1]{\setkeys{cupset}{#1}}

% 标题内容
% 多行标题
\RequirePackage[normalem]{ulem}
\newcommand\@title@box[2][15em]{%
  \def\@@title@uline{\rule[-1ex]{#1}{.4pt}}%
  \def\@@title@box##1{\parbox[t]{#1}{##1}}%
  \newlength\@@title@temp@ht
  \settoheight\@@title@temp@ht{\@@title@box{#2}}%
  \settodepth\@tempdima{\@@title@box{#2}}%
  \advance\@@title@temp@ht\@tempdima%
  \ifdim\@@title@temp@ht=0pt%
    \@@title@uline%
  \else
    \leavevmode%
    \ifdim\@@title@temp@ht>\normalbaselineskip
      \rlap{\smash{\@@title@box{%
        \@whiledim\@@title@temp@ht>0pt%
        \leavevmode%
        \do{%
          \rlap{\@@title@uline}\\%
          \addtolength\@@title@temp@ht{-\normalbaselineskip}%
        }%
      }}}%
      \@@title@box{\raggedright #2}\\[32pt]%
    \else
    \parbox[t]{15em}{\uline{\cupset@opt@title\hfill\mbox{}}}\\[5pt]
    %   \rlap{\@@title@uline}%
    %   \@@title@box{\raggedright #2}\\[5pt]%
    \fi
  \fi
}

\renewcommand*\maketitle{%
  \clearpage
  \vspace*{-24pt}
  % 框
  \hfill{\zihao{-4}
    \begin{tabular}{|l@{}l|}
    \hline
    %\textbf{单位代码：}\mbox{}& 
    %\textbf{\fontspec{SimSun}[AutoFakeBold=3]\cupset@opt@code} \\
    %\textbf{学\qquad 号：}\mbox{}& 
    %\textbf{\fontspec{SimSun}[AutoFakeBold=3]\cupset@opt@stunum} \\
    {\hei\textbf{单位代码：}}\mbox{}& 
    {\hei\textbf{\cupset@opt@code}} \\
    {\hei\textbf{学\qquad 号：}}\mbox{}& 
    {\hei\textbf{\cupset@opt@stunum}} \\
    \hline
    \end{tabular}
  }\par
  \vskip1.56cm
  \begin{center}
    % 图片 logo。
    \includegraphics[width=16cm]{cuplogo.jpg}\par
    \vskip10pt
    {\@totaltitle}\par%
    \vskip78pt%
    % 标题表格，但是不用表格。
    %{\btfang\bfseries\zihao{3}
    {\hei\bfseries\zihao{3}
      \begin{tabular}{r@{\hspace{1em}}l}
        题\qquad 目 & \@title@box{\cupset@opt@title} % 这里无需换行
        学院名称    & \parbox[t]{15em}{\uline{\cupset@opt@school\hfill\mbox{}}} \\[5pt]
        专业名称    & \parbox[t]{15em}{\uline{\cupset@opt@major\hfill\mbox{}}} \\[5pt]
        学生姓名    & \parbox[t]{15em}{\uline{\cupset@opt@student\hfill\mbox{}}} \\[5pt]
        指导教师    & \parbox[t]{15em}{\uline{\cupset@opt@teacher\hfill\mbox{}}}
      \end{tabular}
    }\par
    \thispagestyle{empty}
  \end{center}
  \vfill
  %\hfil{\zihao{-3}\fontspec{SimSun}[AutoFakeBold=3]\bfseries 起止时间：\uline{\cupset@opt@datefrom\quad 
  %  至\quad\cupset@opt@dateto}}
  \hfil{\zihao{-3}\hei\bfseries 起止时间：\uline{\cupset@opt@datefrom\quad 
    至\quad\cupset@opt@dateto}}
  \setcounter{footnote}{0}
  \global\let\thanks\relax
  \global\let\maketitle\relax
  \global\let\@thanks\@empty
  \global\let\@author\@empty
  \global\let\@date\@empty
  \global\let\@title\@empty
  \clearpage
}
\AddToHook{begindocument/end}{\maketitle\frontmatter}

% 摘要环境的参数为关键词。
\renewcommand\frontmatter{\clearpage\@mainmatterfalse\pagenumbering{Roman}}
\renewcommand\abstractname{摘\qquad 要}
\def\abstractname@en{Abstract}
\DeclareDocumentEnvironment{abstract}{m}{%
  \chapter{\abstractname}%\addcontentsline{toc}{chapter}{\abstractname}
  \thispagestyle{abstract}
}{\vskip18pt\noindent\textbf{\sffamily 关键词：#1}\clearpage}
\DeclareDocumentEnvironment{enabstract}{m}{%
  \vspace*{1pt}
  \noindent\hfil{\zihao{-3}\parbox{.85\textwidth}{\centering\cupset@opt@entitle}}\hfil\par%
  \vspace*{32pt}
  \noindent\hfil{\zihao{-3}\bfseries\abstractname@en}%
  \addcontentsline{toc}{chapter}{\abstractname@en}%
  \thispagestyle{enabstract}\par
  \vspace*{12pt}
}{\vskip18pt\noindent\textbf{\sffamily Keywords: #1}\clearpage}

% 前言环境，无参数。
\DeclareDocumentEnvironment{preface}{}{%
  \chapter*{前\qquad 言}\addcontentsline{toc}{chapter}{前\qquad 言}
  \pagestyle{preface}
}{\clearpage\pagestyle{cupbthesis}}
% 致谢环境，无参数，放在最后。
\DeclareDocumentEnvironment{finalthanks}{}{%
  \chapter*{致\qquad 谢}\addcontentsline{toc}{chapter}{致\qquad 谢}
  \thispagestyle{finalthanks}\pagestyle{finalthanks}
}{}

% 页面格式（页眉页脚）不通过 fancyhdr 提供支持。
\newcommand\@chapapp@one{第}
\newcommand\@chapapp@two{章}
\def\page@head@line{\rlap{\rule[-4pt]{\textwidth}{1pt}}%
  \rlap{\rule[-5.2pt]{\textwidth}{.5pt}}}
\def\page@foot@line{\def\@@token@ftline{\expandafter{\thepage}}%
  \hfil - {\if@mainmatter%
    \textsf{\@@token@ftline}%
  \else
    {\fontspec{SimSun}\@@token@ftline}%
  \fi} -\hfil
}
\def\ps@cupbthesis{%
  \def\@oddfoot{\page@foot@line}
  \let\@evenfoot\@oddfoot
  \def\@oddhead{\page@head@line%
    \hfil\textsf{\zihao{5}中国石油大学（北京）本科\@@thesis@name}\hfil}
  \def\@evenhead{\page@head@line%
    \hfil\textsf{\zihao{5}\leftmark}\hfil}
  % \leftmark 受 \chaptermark 影响，因此只需修改 \chaptermark
  \def\chaptermark##1{%
    \markboth {%
      \ifnum \c@secnumdepth >\m@ne
        \if@mainmatter
          \@chapapp@one\thechapter\@chapapp@two\quad%
        \fi
      \fi
      ##1}{}
  }
  \let\@mkboth\markboth
}
\def\ps@abstract{%
  \def\@oddfoot{\page@foot@line}
  \let\@evenfoot\@oddfoot
  \def\@oddhead{\page@head@line%
    \hfil\textsf{\zihao{5}\abstractname}\hfil}
  \let\@evenhead\@oddhead
  \let\@mkboth\markboth
}
\def\ps@enabstract{%
  \def\@oddfoot{\page@foot@line}
  \let\@evenfoot\@oddfoot
  \def\@oddhead{\page@head@line%
    \hfil\textsf{\zihao{5}\abstractname@en}\hfil}
  \let\@evenhead\@oddhead
  \let\@mkboth\markboth
}
\renewcommand\contentsname{目\qquad 录}
\let\save@toc\tableofcontents
\let\tableofcontents\relax
\def\tableofcontents{\pagestyle{toc}\thispagestyle{toc}\save@toc\pagestyle{cupbthesis}}
\def\ps@toc{%
  \def\@oddfoot{\page@foot@line}
  \let\@evenfoot\@oddfoot
  \def\@oddhead{\page@head@line%
    \hfil\textsf{\zihao{5}\contentsname}\hfil}
  \let\@evenhead\@oddhead
  \let\@mkboth\markboth
}
\def\ps@preface{%
  \def\@oddfoot{\page@foot@line}
  \let\@evenfoot\@oddfoot
  \def\@oddhead{\page@head@line%
    \hfil\textsf{\zihao{5}中国石油大学（北京）本科\@@thesis@name}\hfil}
  \def\@evenhead{\page@head@line%
    \hfil\textsf{\zihao{5}前\qquad 言}\hfil}
  \let\@mkboth\markboth
}
\def\ps@finalthanks{%
  \def\@oddfoot{\page@foot@line}
  \let\@evenfoot\@oddfoot
  \def\@oddhead{\page@head@line%
    \hfil\textsf{\zihao{5}中国石油大学（北京）本科\@@thesis@name}\hfil}
  \def\@evenhead{\page@head@line%
    \hfil\textsf{\zihao{5}致\qquad 谢}\hfil}
  \let\@mkboth\markboth
}
% 页面格式全局生效：
\pagestyle{cupbthesis}

% 章节标题格式
\renewcommand\chapter{\clearpage
  \global\@topnum\z@
  \@afterindentfalse
  \secdef\@chapter\@schapter
}
% 目录格式 1
\let\@chapter\relax
\def\@chapter[#1]#2{\ifnum \c@secnumdepth >\m@ne
        \if@mainmatter
            \refstepcounter{chapter}%
            \typeout{\@chapapp@one\thechapter\@chapapp@two}%
            \addcontentsline{toc}{chapter}%
            {\protect\numberline{\@chapapp@one\thechapter\@chapapp@two}#1}%
       \else
         \addcontentsline{toc}{chapter}{#1}%
       \fi
    \else
      \addcontentsline{toc}{chapter}{#1}%
    \fi
    \chaptermark{#1}%
    \addtocontents{lof}{\protect\addvspace{10\p@}}%
    \addtocontents{lot}{\protect\addvspace{10\p@}}%
    \if@twocolumn
      \@topnewpage[\@makechapterhead{#2}]%
    \else
      \@makechapterhead{#2}%
      \@afterheading
    \fi}
% 目录格式 2
\renewcommand*\l@chapter[2]{%
  \ifnum \c@tocdepth >\m@ne
    \addpenalty{-\@highpenalty}%
    \vskip 0\p@
    \setlength\@tempdima{4em}%
    \begingroup
      \parindent \z@ \rightskip \@pnumwidth
      \parfillskip -\@pnumwidth
      \leavevmode %\bfseries
      \advance\leftskip\@tempdima
      \hskip -\leftskip
      #1\nobreak\dotfill
      \nobreak\hb@xt@\@pnumwidth{\hss #2%
                                 \kern-\p@\kern\p@}\par
      \penalty\@highpenalty
    \endgroup
  \fi
}
\renewcommand\@dotsep{1.7}
\renewcommand\mainmatter{%
    \clearpage
  \@mainmattertrue
  \pagenumbering{arabic}
}%
\let\toc@old\tableofcontents
\let\tableofcontents\relax
\def\tableofcontents{\toc@old\mainmatter}
\renewcommand\backmatter{}

\renewcommand\appendix{\par
  \setcounter{chapter}{0}%
  \setcounter{section}{0}%
  \gdef\@chapapp@one{\appendixname}%
  \gdef\@chapapp@two{}%
  \gdef\thechapter{\@Alph\c@chapter}
}
\let\@makechapterhead\relax
\gdef\@makechapterhead#1{%
  \vspace*{-5pt}%
  \noindent\hfil\textsf{\zihao{-3}%
    \if@mainmatter
      \@chapapp@one\thechapter\@chapapp@two\quad%
    \fi
  #1}\par%
  \vspace*{12pt}%
}
\let\@makeschapterhead\relax
\gdef\@makeschapterhead#1{%
  \vspace*{-5pt}%
  \noindent\hfil\textsf{\zihao{-3}#1}\par%
  \vspace*{12pt}%
}
\renewcommand\section{\@startsection {section}{1}{\z@}%
  {16pt}%
  {4pt}%
  {\zihao{4}\sffamily}}
\renewcommand\subsection{\@startsection {subsection}{2}{\z@}%
  {12pt}%
  {4pt}%
  {\zihao{-4}\sffamily}}
% 为了保证 robust，对不支持的章节层次做出报错信息的设定。
\renewcommand\subsubsection{
  \errmessage{The ``subsubsection'' command is not supported in this document class. 
  Use tags like (1), (2), (3) instead.}
}
\renewcommand\paragraph{
  \errmessage{The ``paragraph'' command is not supported in this document class. 
  Just input the circled numerals (Unicode from uni2460 to uni2469) instead.}
}
\renewcommand\subparagraph{
  \errmessage{The ``subparagraph'' command is not supported in this document class. 
  Maybe you can try the ``enumerate'' environment instead.}
}

% 图表格式处理。可以通过 LaTeX 底层的 \@captype 来设置，但是这里直接使用 bicaption 宏包。
\RequirePackage{bicaption}
\DeclareCaptionFont{wuhao}{\zihao{5}}
\captionsetup{font=wuhao}
\setlength{\abovecaptionskip}{6pt}
\setlength{\belowcaptionskip}{0pt}
\setlength{\textfloatsep}{10pt plus 2pt minus 2pt}
\setlength{\floatsep}{8pt plus 2pt minus 2pt}
\setlength{\intextsep}{8pt plus 2pt minus 2pt}
\captionsetup*[figure][bi-first]
    {name=图,labelfont=rm,textfont=rm,labelsep=quad}
\captionsetup*[table][bi-first]
    {name=表,labelfont=rm,textfont=rm,labelsep=quad}
\captionsetup*[figure][bi-second]
    {name=Figure,labelfont={rm,bf},textfont={rm,bf},labelsep=quad}
\captionsetup*[table][bi-second]
    {name=Table,labelfont={rm,bf},textfont={rm,bf},labelsep=quad}
% 备用图表标题解决方案。
% 如果不需要使用双语标题，可把前面 9 行注释掉，将后面 5 行取消注释
% \RequirePackage{caption}
% \captionsetup*[figure]
%     {name=图,labelfont=sf,textfont=sf,labelsep=quad}
% \captionsetup*[table]
%     {name=表,labelfont=sf,textfont=sf,labelsep=quad}
\RequirePackage{booktabs}


% 参考文献处理。
\renewcommand\bibname{参\hspace{.5em}考\hspace{.5em}文\hspace{.5em}献}
% 使用 BibLaTeX 作为支持方案。
\RequirePackage[backend=biber,style=gb7714-2015,gbnamefmt=lowercase,gbpub=false,gbpunctin=false]{biblatex}
\AtBeginBibliography{\zihao{5}}

% 针对 hyperref 的 check
\AtBeginDocument{
  \ifdefined\pdfstringdefDisableCommands
    \pdfstringdefDisableCommands{
      \def\qquad{}
      \def\quad{}
    }
  \fi
}

\endinput
