%% lsu-thesis.cls —— 丽水学院本科毕业论文（设计）LaTeX 模板
%% 依据：教师教育学院《毕业设计（论文）装订材料目录（学生装订）2026届》
%%       中的《6正文格式及参考文献.docx》及《00.封面.docx》
%%       并参照教务处《丽水学院本科生毕业设计（论文）撰写规范》
%%
%% 编译方式：xelatex 编译两次（生成目录）
%% 文档类选项：
%%   arts    —— 文史类编号（默认）：一、 / （一） / 1.
%%   science —— 理工类编号：第1章 / 1.1 / 1.1.1（每章另起一页）
%% 字体：默认 fontset=windows（宋体/黑体/楷体/隶书 + Times New Roman）
%%       Overleaf 等无 Windows 字体的环境请把下面的 fontset=windows 改为 fandol，
%%       并删去封面中的 \lishu（隶书）。
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{lsu-thesis}[2026/12/21 v1.0 Lishui University undergraduate thesis template]

\newif\iflsu@science
\lsu@sciencefalse
\DeclareOption{science}{\lsu@sciencetrue}
\DeclareOption{arts}{\lsu@sciencefalse}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexart}}
\ProcessOptions\relax

\LoadClass[a4paper,zihao=5,fontset=windows,UTF8]{ctexart}

% ==================== 页面设置 ====================
% 上下右页边距 2.5cm，左 3.0cm（规范要求）
\RequirePackage{geometry}
\geometry{
  a4paper,
  top=2.5cm, bottom=2.5cm, left=3.0cm, right=2.5cm,
  headheight=15pt, headsep=0.45cm, footskip=1.0cm
}

% 1.5 倍行距
\linespread{1.5}
\setlength{\emergencystretch}{3em}

\RequirePackage{graphicx}
\RequirePackage{amsmath}
\RequirePackage{array}
\RequirePackage{booktabs}
\RequirePackage{enumitem}
\RequirePackage{caption}
\RequirePackage{fancyhdr}
\RequirePackage{tocloft}
\RequirePackage[sort&compress]{gbt7714}   % GB/T 7714-2015 参考文献样式（含 natbib）
\RequirePackage[hidelinks,bookmarksnumbered]{hyperref}
\hypersetup{pageanchor=false}   % 封面/摘要/目录不编页码锚点，正文另起页码时再开启

% 西文、数字统一使用 Times New Roman
\setmainfont{Times New Roman}

% ==================== 标题格式 ====================
% 一级标题：黑体四号，左空 2 字，后不加标点
% 二级标题：黑体小四，左空 2 字
% 三级标题：黑体小四，左空 2 字
\iflsu@science
  \ctexset{
    section/name           = {第,章},
    section/number         = \arabic{section},
    section/aftername      = \hspace{0.5em},
    section/break          = \clearpage,
    subsection/name        = {,},
    subsection/number      = \thesection.\arabic{subsection},
    subsection/aftername   = \hspace{0.5em},
    subsubsection/name     = {,},
    subsubsection/number   = \thesection.\arabic{subsection}.\arabic{subsubsection},
    subsubsection/aftername= \hspace{0.5em},
  }
\else
  \ctexset{
    section/name           = {,、},
    section/number         = \chinese{section},
    section/aftername      = {},
    subsection/name        = {（,）},
    subsection/number      = \chinese{subsection},
    subsection/aftername   = {},
    subsubsection/name     = {,},
    subsubsection/number   = \arabic{subsubsection}.,
    subsubsection/aftername= {},
  }
\fi
\ctexset{
  section/format         = \heiti\zihao{4}\raggedright,
  section/indent         = 2\ccwd,
  section/beforeskip     = 1.0ex plus .2ex minus .1ex,
  section/afterskip      = 0.6ex plus .1ex,
  section/afterindent    = true,
  subsection/format      = \heiti\zihao{-4}\raggedright,
  subsection/indent      = 2\ccwd,
  subsection/beforeskip  = 0.8ex plus .2ex minus .1ex,
  subsection/afterskip   = 0.4ex plus .1ex,
  subsection/afterindent = true,
  subsubsection/format   = \heiti\zihao{-4}\raggedright,
  subsubsection/indent   = 2\ccwd,
  subsubsection/beforeskip = 0.6ex plus .1ex minus .1ex,
  subsubsection/afterskip  = 0.3ex plus .1ex,
  subsubsection/afterindent = true,
}

% ==================== 目录 ====================
\renewcommand{\contentsname}{目\hspace{0.8em}录}
\renewcommand{\cfttoctitlefont}{\hfill\heiti\zihao{3}}
\renewcommand{\cftaftertoctitle}{\hfill}
\renewcommand{\cftsecfont}{\songti\zihao{-4}}
\renewcommand{\cftsecpagefont}{\zihao{-4}}
\renewcommand{\cftsubsecfont}{\songti\zihao{-4}}
\renewcommand{\cftsubsecpagefont}{\zihao{-4}}
\renewcommand{\cftsubsubsecfont}{\songti\zihao{-4}}
\renewcommand{\cftsubsubsecpagefont}{\zihao{-4}}
\renewcommand{\cftsecleader}{\cftdotfill{\cftdotsep}}
\renewcommand{\cftsubsecleader}{\cftdotfill{\cftdotsep}}
\renewcommand{\cftsubsubsecleader}{\cftdotfill{\cftdotsep}}
\setlength{\cftbeforesecskip}{0.2ex}
\setlength{\cftsecindent}{0pt}
\setlength{\cftsubsecindent}{1.5em}
\setlength{\cftsubsubsecindent}{3em}
\setcounter{tocdepth}{3}

% 目录另起一页，标题“目  录”黑体三号居中
% （tocloft 在 \AtBeginDocument 里会重定义 \tableofcontents，故这里也放到其后执行）
\AtBeginDocument{%
  \renewcommand{\tableofcontents}{%
    \clearpage
    \begingroup
      \centering\heiti\zihao{3}\contentsname\par
    \endgroup
    \vspace{0.8ex}%
    \begingroup
      \parindent\z@
      \@starttoc{toc}%
    \endgroup
  }%
}

% ==================== 页眉页脚 ====================
% 页眉：丽水学院××××届学生毕业设计（论文），宋体小五居中
% 页脚：页码，宋体小五，居右；从正文开始用阿拉伯数字连续编排
\newcommand{\lsu@header}{丽水学院××××届学生毕业设计（论文）}
\newcommand{\lsuheader}[1]{\renewcommand{\lsu@header}{#1}}

\fancypagestyle{lsu@main}{%
  \fancyhf{}%
  \fancyhead[C]{\songti\zihao{-5}\lsu@header}%
  \fancyfoot[R]{\songti\zihao{-5}\thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}
\fancypagestyle{plain}{%
  \fancyhf{}%
  \fancyhead[C]{\songti\zihao{-5}\lsu@header}%
  \fancyfoot[R]{\songti\zihao{-5}\thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}
\pagestyle{empty}   % 封面、摘要、目录不显示页眉页码

% ==================== 封面 ====================
\newcommand{\lsu@covertitle}{××××××××××××}
\newcommand{\lsu@covercollege}{××××学院}
\newcommand{\lsu@covermentor}{×××}
\newcommand{\lsu@coverrank}{×××}
\newcommand{\lsu@covermentorii}{}
\newcommand{\lsu@coverclass}{×××}
\newcommand{\lsu@covername}{×××}
\newcommand{\lsu@coverid}{××××××××}
\newcommand{\lsu@coveryear}{20××}
\newcommand{\lsu@coverdate}{20××年××月××日}

\newcommand{\covertitle}[1]{\renewcommand{\lsu@covertitle}{#1}}
\newcommand{\covercollege}[1]{\renewcommand{\lsu@covercollege}{#1}}
\newcommand{\covermentor}[1]{\renewcommand{\lsu@covermentor}{#1}}
\newcommand{\coverrank}[1]{\renewcommand{\lsu@coverrank}{#1}}
\newcommand{\covermentorii}[1]{\renewcommand{\lsu@covermentorii}{#1}}
\newcommand{\coverclass}[1]{\renewcommand{\lsu@coverclass}{#1}}
\newcommand{\covername}[1]{\renewcommand{\lsu@covername}{#1}}
\newcommand{\coverid}[1]{\renewcommand{\lsu@coverid}{#1}}
\newcommand{\coveryear}[1]{\renewcommand{\lsu@coveryear}{#1}}
\newcommand{\coverdate}[1]{\renewcommand{\lsu@coverdate}{#1}}

\newcommand{\lsu@coverfield}[2]{%
  \noindent\hspace{2\ccwd}{\zihao{3}\bfseries #1}\hspace{0.4em}%
  \underline{\makebox[9.8cm][c]{\zihao{3}\bfseries #2}}\par
}

\newcommand{\makecover}{%
  \begin{titlepage}
    \thispagestyle{empty}%
    \centering
    \vspace*{0.3cm}
    {\lishu\fontsize{50pt}{64pt}\selectfont 丽水学院\par}
    {\lishu\fontsize{50pt}{64pt}\selectfont 毕业论文（设计）\par}
    \vspace{0.3cm}
    {\songti\fontsize{36pt}{44pt}\selectfont（\lsu@coveryear 届）\par}
    \vspace{0.6cm}
    \begingroup
      \zihao{3}\bfseries\selectfont
      \setlength{\baselineskip}{40pt}%
      \noindent\hspace{2\ccwd}{\zihao{3}\bfseries 题\hspace{0.9em}目}\hspace{0.4em}%
      \underline{\makebox[9.8cm][c]{\zihao{3}\bfseries\lsu@covertitle}}\par
      \lsu@coverfield{院\hspace{0.9em}别}{\lsu@covercollege}%
      \lsu@coverfield{校内导师}{\lsu@covermentor}%
      \lsu@coverfield{职\hspace{0.9em}称}{\lsu@coverrank}%
      \lsu@coverfield{校外导师}{\lsu@covermentorii}%
      \lsu@coverfield{班\hspace{0.9em}级}{\lsu@coverclass}%
      \lsu@coverfield{姓\hspace{0.9em}名}{\lsu@covername}%
      \lsu@coverfield{学\hspace{0.9em}号}{\lsu@coverid}%
    \endgroup
    \vspace{0.5cm}
    {\zihao{3}\lsu@coverdate\par}
  \end{titlepage}
}

% ==================== 中文摘要 ====================
% 摘要/关键词：标签黑体小五、左空 2 字；内容宋体小五；换行顶格
\newenvironment{cnabstract}{%
  \par\vspace{0.5\baselineskip}%
  \begingroup
  \zihao{-5}%
  \setlength{\parindent}{0pt}%
  \noindent\hspace{2\ccwd}{\heiti 摘\hspace{0.5em}要：}%
}{%
  \par\endgroup
}
\newcommand{\cnkeywords}[1]{%
  \par\begingroup
  \zihao{-5}\setlength{\parindent}{0pt}%
  \noindent\hspace{2\ccwd}{\heiti 关键词：}#1%
  \par\endgroup
}

% ==================== 英文摘要 ====================
% 英文题目：加粗四号，段前 1 行；英文信息、摘要、关键词：小五，Times New Roman
\newcommand{\entitle}[1]{%
  \par\vspace{\baselineskip}%
  {\centering\bfseries\zihao{4}#1\par}%
}
\newcommand{\enauthorinfo}[4]{%
  \par{\centering\zihao{-5}Major: #1\quad Class: #2\quad Name: #3\quad Instructor: #4\par}%
}
\newenvironment{enabstract}{%
  \par\vspace{\baselineskip}%
  \begingroup
  \zihao{-5}\setlength{\parindent}{0pt}%
  \noindent\hspace{2\ccwd}{\bfseries Abstract: }%
}{%
  \par\endgroup
}
\newcommand{\enkeywords}[1]{%
  \par\begingroup
  \zihao{-5}\setlength{\parindent}{0pt}%
  \noindent\hspace{2\ccwd}{\bfseries Keywords: }#1%
  \par\endgroup
}

% ==================== 正文开始 ====================
% 在目录之后调用：另起一页、页码从 1 开始、显示页眉页脚
\newcommand{\startbody}{%
  \clearpage
  \hypersetup{pageanchor=true}%
  \pagenumbering{arabic}%
  \pagestyle{lsu@main}%
  \thispagestyle{lsu@main}%
}

% 不编号但进目录的一级标题（引言、结论等）
\newcommand{\lsusectionstar}[1]{%
  \section*{#1}%
  \addcontentsline{toc}{section}{#1}%
}

% 居中黑体三号大标题（目录、致谢、附录等）
\newcommand{\lsuheading}[1]{%
  \par\addvspace{1.2ex}%
  {\centering\heiti\zihao{3}#1\par}%
  \addvspace{0.6ex}%
}

% ==================== 图、表、公式 ====================
% 图题在图下、表题在表上，按章编号：图2-4 / 表2-2 / 式(3-3)
\DeclareCaptionLabelFormat{lsu}{#1#2}
\captionsetup{labelformat=lsu,labelsep=quad,font={small}}
\captionsetup[figure]{position=bottom}
\captionsetup[table]{position=top}
\renewcommand{\thefigure}{\arabic{section}-\arabic{figure}}
\renewcommand{\thetable}{\arabic{section}-\arabic{table}}
\renewcommand{\theequation}{\arabic{section}-\arabic{equation}}

% ==================== 参考文献 ====================
% 方式一（推荐）：BibTeX + references.bib，正文用 \citep{key} 上标引用
%   参考文献标题“参考文献：”黑体小四左顶格；条目宋体小五
\bibliographystyle{gbt7714-numerical}
\renewcommand{\bibsection}{%
  \par\addvspace{1.0ex}%
  \noindent{\heiti\zihao{-4}参考文献：}\par
  \nobreak\vspace{0.2ex}%
}
\renewcommand{\bibfont}{\zihao{-5}}
\setlength{\bibsep}{0pt plus 0.3ex}

% 方式二（不跑 BibTeX 时的手工写法）：\begin{thesisbib} ... \end{thesisbib}
% 标题“参考文献：”黑体小四左顶格；条目宋体小五，悬挂缩进
\newenvironment{thesisbib}{%
  \par\addvspace{1.0ex}%
  \noindent{\heiti\zihao{-4}参考文献：}\par
  \begingroup
  \zihao{-5}%
  \setlength{\parindent}{0pt}%
  \setlength{\parskip}{0pt}%
}{%
  \par\endgroup
}
\newcommand{\lsuitem}[1]{%
  \par\noindent\hangindent=2.4em\hangafter=1\relax #1\par
}

% 上标引用：\upcite{1} -> [1]；\upcite[12]{1} -> [1]12（同一条文献多次引用时标页码）
\newcommand{\upcite}[2][]{\textsuperscript{[#2]#1}}

\endinput
