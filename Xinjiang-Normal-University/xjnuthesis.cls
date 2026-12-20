%% ==========================================================================
%% xjnuthesis.cls —— 新疆师范大学本科毕业论文（设计）LaTeX 模板
%% --------------------------------------------------------------------------
%% 结构层：封面、中英文摘要、目录、参考文献（GB/T 7714）、附录、致谢，
%%         以及 \xjusetup 键值接口。版式由 xjnuthesis.sty 提供。
%%
%% 用法示例：
%%   \documentclass{xjnuthesis}
%%   \xjusetup{
%%     year       = {2026},
%%     title      = {论文中文题目},
%%     entitle    = {Thesis Title in English},
%%     department = {××学院},
%%     major      = {××专业××班},
%%     author     = {张三},
%%     supervisor = {李四 教授},
%%     defenddate = {2026年6月1日},
%%     keywords   = {关键词1；关键词2},
%%     enkeywords = {keyword1; keyword2},
%%   }
%%   \begin{document}
%%     \makecover            % 封面
%%     \tableofcontents      % 目录
%%     \begin{cnabstract} ... \end{cnabstract}
%%     \begin{enabstract} ... \end{enabstract}
%%     \xjnumainmatter       % 正文开始（页码从 1 起，页眉出现）
%%     \section{引言} ...
%%     \bibliography{references}   % 参考文献
%%     \begin{xjnuappendix} ... \end{xjnuappendix}
%%     \begin{xjnutanks} ... \end{xjnutanks}
%%   \end{document}
%%
%% 编译：xelatex（需运行 bibtex，推荐直接 latexmk，读取 latexmkrc）
%% ==========================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{xjnuthesis}[2026/12/14 v1.0 XJNU undergraduate thesis class]

% ----------------------------------------------------------------------------
% 1. 载入基类 ctexart（正文小四），其余选项原样传递
% ----------------------------------------------------------------------------
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexart}}
\ProcessOptions\relax
\LoadClass[zihao=-4, UTF8]{ctexart}

\RequirePackage{xjnuthesis}              % 版式层（sty）
\RequirePackage{graphicx}
\RequirePackage{gbt7714}                 % GB/T 7714 参考文献样式
\bibliographystyle{gbt7714-numerical}
\RequirePackage[hidelinks]{hyperref}

\setcounter{tocdepth}{2}                 % 目录收录到二级标题（与范例一致）

% ----------------------------------------------------------------------------
% 2. 键值接口 \xjusetup
% ----------------------------------------------------------------------------
\ExplSyntaxOn

\tl_new:N  \xjnu@title
\tl_new:N  \xjnu@entitle
\tl_new:N  \xjnu@year
\tl_new:N  \xjnu@school
\tl_new:N  \xjnu@department
\tl_new:N  \xjnu@major
\tl_new:N  \xjnu@author
\tl_new:N  \xjnu@supervisor
\tl_new:N  \xjnu@defenddate
\tl_new:N  \xjnu@keywords
\tl_new:N  \xjnu@enkeywords
\tl_new:N  \xjnu@logo
\bool_new:N \xjnu@showattachment

% 默认值
\tl_set:Nn \xjnu@school {新疆师范大学}
\tl_set:Nn \xjnu@year   {20XX}
\tl_set:Nn \xjnu@logo   {figures/xjnu-cover-logo.pdf}
% 默认不显示“附件4”标记（教务处文档编号，正式论文不保留）；
% 需要时 \xjusetup{attachment=true} 打开。
\bool_set_false:N \xjnu@showattachment

\keys_define:nn { xjnu }
  {
    title        .tl_set:N  = \xjnu@title,
    entitle      .tl_set:N  = \xjnu@entitle,
    year         .tl_set:N  = \xjnu@year,
    school       .tl_set:N  = \xjnu@school,
    department   .tl_set:N  = \xjnu@department,
    major        .tl_set:N  = \xjnu@major,
    author       .tl_set:N  = \xjnu@author,
    supervisor   .tl_set:N  = \xjnu@supervisor,
    defenddate   .tl_set:N  = \xjnu@defenddate,
    keywords     .tl_set:N  = \xjnu@keywords,
    enkeywords   .tl_set:N  = \xjnu@enkeywords,
    logo         .tl_set:N  = \xjnu@logo,
    headeralign  .choices:nn = {right, center}
      { \tl_set_eq:NN \xjnu@headeralign \l_keys_choice_tl },
    attachment   .bool_set:N = \xjnu@showattachment,
    attachment   .default:n  = true,
  }

\newcommand{\xjusetup}[1]{\keys_set:nn { xjnu } { #1 }}

% 附件4 标记条件输出：\xjnu@ifattachment{显示}{不显示}
\cs_new:Npn \xjnu@ifattachment #1 #2
  { \bool_if:NTF \xjnu@showattachment {#1} {#2} }

\ExplSyntaxOff

% 页眉文字（范例：“新疆师范大学2010届本科毕业论文（设计）”）
\renewcommand{\xjnuheadertext}{\xjnu@school\xjnu@year 届本科毕业论文（设计）}

% ----------------------------------------------------------------------------
% 3. 无编号结构章（参考文献 / 附录 / 致谢）：另起一页，黑体三号，进目录
% ----------------------------------------------------------------------------
\newcommand{\xjnu@unnumbered@section}[1]{%
  \clearpage
  \phantomsection
  \addcontentsline{toc}{section}{#1}%
  \section*{#1}}

% ----------------------------------------------------------------------------
% 4. 封面 \makecover
%    版式依据范例：（可选）附件4（楷体四号）→ 校名题字图 → “20XX届本科毕业论文
%    （设计）”（黑体一号加粗）→ 信息栏（楷体加粗标签 + 仿宋加粗下划线，
%    三号）→ “新疆师范大学教务处”（仿宋四号加粗）
% ----------------------------------------------------------------------------
% 信息栏内容下划线框：内容左对齐，宽度自适应（最短 7cm）
\newsavebox{\xjnu@coverbox}
\newcommand{\xjnu@ulbox}[1]{%
  \sbox\xjnu@coverbox{\fangsong\bfseries #1}%
  \ifdim\wd\xjnu@coverbox<7cm
    \underline{\makebox[7cm][l]{\box\xjnu@coverbox}}%
  \else
    \underline{\box\xjnu@coverbox}%
  \fi}

\newcommand{\makecover}{%
  \begingroup
    \thispagestyle{xjnu@cover}%
    \xjnu@ifattachment{{\kaishu\zihao{4}附件4：\par}}{}%
    \vspace*{0.6cm}%
    \begin{center}
      \IfFileExists{\xjnu@logo}
        {\includegraphics[width=8.9cm]{\xjnu@logo}}
        {}%
    \end{center}
    \vspace*{1.2cm}%
    \begin{center}
      {\heiti\bfseries\zihao{1}\xjnu@year 届本科毕业论文（设计）\par}
    \end{center}
    \vspace*{2.6cm}%
    \begin{center}
      \kaishu\bfseries\zihao{3}%
      \renewcommand{\arraystretch}{1.55}%
      \begin{tabular}{@{}l@{}}
        论文题目：\xjnu@ulbox{\xjnu@title}        \\
        学\quad\quad 院：\xjnu@ulbox{\xjnu@department} \\
        专业班级：\xjnu@ulbox{\xjnu@major}        \\
        学生姓名：\xjnu@ulbox{\xjnu@author}       \\
        指导教师：\xjnu@ulbox{\xjnu@supervisor}   \\
        答辩日期：\xjnu@ulbox{\xjnu@defenddate}   \\
      \end{tabular}
    \end{center}
    \vspace*{2.5cm}%
    \begin{center}
      {\fangsong\bfseries\zihao{4}\xjnu@school 教务处\par}
    \end{center}
  \endgroup
  \clearpage
  % 封面不计页码：目录页从 1 起、摘要页为 2（与 Word 原版一致）
  \setcounter{page}{1}%
}

% ----------------------------------------------------------------------------
% 5. 摘要环境
%    中文：标题（黑体三号居中）+ “摘要：” + 正文 + “关键词：”
%    英文：标题（三号加粗居中）+ “Abstract:” + 正文 + “Key words:”
%    关键词通过 \xjusetup 的 keywords / enkeywords 键给定。
% ----------------------------------------------------------------------------
\newenvironment{cnabstract}{%
  \clearpage
  {\centering\heiti\bfseries\zihao{3}\xjnu@title\par}%
  \vspace{0.55\baselineskip}%
  \noindent{\bfseries 摘要：}\ignorespaces
}{%
  \par
  \vspace{0.45\baselineskip}%
  \noindent{\bfseries 关键词：}\xjnu@keywords\par
}

\newenvironment{enabstract}{%
  \vspace{1\baselineskip}%
  {\centering\bfseries\zihao{3}\xjnu@entitle\par}%
  \vspace{0.55\baselineskip}%
  \noindent{\bfseries Abstract:~}\ignorespaces
}{%
  \par
  \vspace{0.45\baselineskip}%
  \noindent{\bfseries Key~words:~}\xjnu@enkeywords\par
}

% ----------------------------------------------------------------------------
% 6. 目录：标题“目 录”黑体三号居中（条目样式见 xjnuthesis.sty）
% ----------------------------------------------------------------------------
\renewcommand{\tableofcontents}{%
  \clearpage
  \phantomsection
  \begingroup
    \parindent\z@
    {\centering\heiti\zihao{3}目\quad 录\par}%
    \vspace{0.6\baselineskip}%
    \@starttoc{toc}%
  \endgroup
  \clearpage
}

% ----------------------------------------------------------------------------
% 7. 参考文献：标题与一级标题一致并进目录；条目宋体五号、行距固定 16pt
%    （悬挂缩进与著录格式由 gbt7714 处理，引用命令 \cite 输出 [1]）
% ----------------------------------------------------------------------------
\providecommand{\bibsection}{}
\renewcommand{\bibsection}{%
  \clearpage
  \phantomsection
  \addcontentsline{toc}{section}{参考文献}%
  \section*{\refname}%
}

\AtBeginEnvironment{thebibliography}{%
  \songti\zihao{5}\linespread{1.27}\selectfont
  \setlength{\bibsep}{4pt}%
}

% ----------------------------------------------------------------------------
% 8. 附录与致谢
% ----------------------------------------------------------------------------
\newenvironment{xjnuappendix}
  {\xjnu@unnumbered@section{附　录}}   % U+3000 全角空格
  {}

\newenvironment{xjnutanks}
  {\xjnu@unnumbered@section{致　谢}}   % U+3000 全角空格
  {}

% ----------------------------------------------------------------------------
% 9. 正文开始：\xjnumainmatter —— 页码从 1 重新计数，启用页眉与页脚页码
% ----------------------------------------------------------------------------
\newcommand{\xjnumainmatter}{%
  \clearpage
  \hypersetup{pageanchor=true}%
  \pagenumbering{arabic}%
}

% 前置部分（摘要/目录）与正文一样显示页眉和页码（封面计为第 1 页但不
% 显示页码，摘要页从 2 起，与 Word 原版一致）；正文从 1 重新计数。
% 前置部分关闭 PDF 页锚点，避免与正文的阿拉伯页码锚点冲突。
\pagestyle{xjnu@main}
\AtBeginDocument{\hypersetup{pageanchor=false}}

\endinput
