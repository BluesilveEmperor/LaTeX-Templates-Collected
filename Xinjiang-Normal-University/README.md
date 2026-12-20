# 新疆师范大学本科毕业论文（设计）LaTeX 模板

依据教务处《本科毕业论文（设计）范例》（附件4）的 Word 原版逐项复刻版式，
交付 **`xjnuthesis.cls`**（文档类·结构层）与 **`xjnuthesis.sty`**（宏包·版式层）。

## 目录结构

```
Xinjiang-Normal-University/
├── README.md                       # 本说明
├── main.tex                        # 论文主文件（示例，改这里）
├── main.pdf                        # 编译样例（10 页，供预览）
├── xjnuthesis.cls                  # 文档类：封面、摘要、目录、参考文献、附录、致谢
├── xjnuthesis.sty                  # 版式宏包：页面、字体、标题、页眉页脚、图表双语注
├── references.bib                  # 参考文献数据库（GB/T 7714）
├── latexmkrc                       # latexmk 配置（XeLaTeX + BibTeX）
├── .gitignore                      # 忽略编译中间文件
├── figures/
│   ├── fig-demo.png                # 示例插图（受访者月收入结构图）
│   ├── xjnu-cover-logo.pdf         # 封面校名题字图·矢量版（默认使用）
│   ├── xjnu-cover-logo.png         # 封面校名题字图·高清位图 4979×898
│   └── xjnu-cover-logo.svg         # 封面校名题字图·SVG 矢量源
└── docs/
    └── 本科毕业论文（设计）范例.doc   # 教务处 Word 原版范例
```

> 封面校名“新疆师范大学”为启功先生手迹（非字库字体；风格最接近的商业字库为方正启体）。
> 高清版由原始低清截图经高斯平滑、阈值化、potrace 矢量化重绘，笔画边缘为贝塞尔曲线，可任意缩放。

## 快速开始

```bash
latexmk                # 推荐：读取 latexmkrc，自动 XeLaTeX + BibTeX
latexmk -pvc           # 监听修改自动编译
# 或手动四步：xelatex main → bibtex main → xelatex main → xelatex main
```

要求 TeX Live 2022+（需 `ctex`、`gbt7714`、`tocloft`、`fancyhdr`、`caption` 等常见宏包，
均为 TeX Live 完整安装自带）。Windows 下自动使用宋体/黑体/楷体/仿宋；
Linux/macOS 请安装对应中易/仿制字体或通过类选项改用其他字集，
例如 `\documentclass[fontset=fandol]{xjnuthesis}`。

## 文档结构

```latex
\documentclass{xjnuthesis}
\xjusetup{ ... }                 % 见下表
\begin{document}
  \makecover                     % 封面
  \tableofcontents               % 目录（页码 1）
  \begin{cnabstract} ... \end{cnabstract}   % 中文摘要（页码 2）
  \begin{enabstract} ... \end{enabstract}   % 英文摘要（紧随其后，同范例）
  \xjnumainmatter                % 正文开始：页码重新从 1 计，页眉出现
  \section{引言} ...
  \bibliography{references}      % 参考文献（GB/T 7714，\cite 引用输出 [1]）
  \begin{xjnuappendix} ... \end{xjnuappendix}
  \begin{xjnutanks}   ... \end{xjnutanks}
\end{document}
```

## `\xjusetup` 键值一览

| 键 | 说明 | 默认 |
|---|---|---|
| `title` / `entitle` | 中 / 英文论文题目（用于封面与摘要页标题） | 空 |
| `year` | 届次（封面大标题与页眉中的年份） | `20XX` |
| `school` | 学校名称（页眉、封面、教务处落款） | `新疆师范大学` |
| `department` / `major` / `author` / `supervisor` / `defenddate` | 封面信息栏 | 空 |
| `keywords` / `enkeywords` | 中 / 英文关键词（自动排入摘要末尾） | 空 |
| `logo` | 封面校名图路径 | `figures/xjnu-cover-logo.pdf` |
| `headeralign` | 页眉对齐：`right`（同范例）/ `center` | `right` |
| `attachment` | 封面左上角“附件4：”标记（教务处文档编号，正式论文一般不需要），`true`/`false` | `false` |

## 图表双语注（范例要求中英文对照）

```latex
% 表：表注在表上方，两条中文/英文注
\begin{table}[htbp]
  \centering
  \bicaption{受访者基本资料}{Basic information on the respondents}
  \begin{tabular}{llrr} \toprule ... \bottomrule \end{tabular}   % 三线表用 booktabs
\end{table}

% 图：图注在图下方，图片统一放在 figures/ 目录
\begin{figure}[htbp]
  \centering
  \includegraphics[width=0.72\textwidth]{figures/fig-demo.png}
  \bicaption{受访者月收入结构图}{Structure of respondents' monthly income}
\end{figure}
```

编号按章（节）自动生成：表 4-1 / Tab. 4-1，图 5-1 / Fig. 5-1。

## 版式规格（复刻自 Word 范例实测值）

- **页面**：A4；上/下边距 2.54cm，左/右 3.17cm；页眉横线 + 距边界 1.5cm
- **正文**：宋体（西文 Times New Roman）小四，行距固定值 20pt，首行缩进 2 字符
- **标题**：一级黑体三号、二级黑体小三、三级黑体四号，均缩进 2 字符，段前段后 0.5 行
- **页眉**：宋体五号“新疆师范大学〈届次〉届本科毕业论文（设计）”，右对齐，下横线
- **页码**：小五居中；封面不编页码，目录页起显示，正文从 1 重新计数
- **参考文献**：gbt7714 宏包（GB/T 7714—2015 顺序编码制），条目宋体五号、行距 16pt
- **加粗**：黑体/楷体/仿宋加粗采用伪粗（AutoFakeBold），与 Word 的加粗观感一致

## 与范例的少量刻意差异

1. 范例中英文摘要的 `Abstracts：`（拼写与冒号）更正为 `Abstract: `；
   英文关键词分隔符统一为半角分号。
2. 范例封面“学院”标签间距与其他四字标签不一致（Word 原稿如此），模板统一为四字等宽。
3. 图表编号在范例中前后矛盾（正文“表4-1”出现在第 3 章），模板统一按所在章编号。
4. 范例正文标题“参考文献：”带冒号，模板按规范不带。
