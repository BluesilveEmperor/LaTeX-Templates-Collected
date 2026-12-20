# 丽水学院本科毕业论文（设计）LaTeX 模板

依据丽水学院教师教育学院《毕业设计（论文）装订材料目录（学生装订）2026 届》中的
《6 正文格式及参考文献.docx》《00. 封面.docx》制作，并参照教务处《丽水学院本科生毕业设计（论文）撰写规范》。
封面、摘要、目录、正文、图表公式、参考文献、致谢、附录均已按模板格式实现。

## 目录结构

```
lsu-thesis-template/
├── README.md                  # 本说明
├── main.tex                   # 论文主文件（示例，改这里）
├── main.pdf                   # 编译样例
├── lsu-thesis.cls             # 文档类：全部格式定义
├── references.bib             # 参考文献数据库（GB/T 7714-2015）
├── latexmkrc                  # latexmk 配置（XeLaTeX + BibTeX）
├── .gitignore
└── figures/
    ├── example-figure.pdf     # 示例插图（main.tex 中引用）
    └── example-figure.tex     # 示例插图源码（pgfplots）
```

## 环境要求

- TeX Live 2023 及以上（或 MiKTeX），使用 **XeLaTeX** 编译
- 主要宏包：`ctex`、`geometry`、`fancyhdr`、`tocloft`、`caption`、`booktabs`、`gbt7714`、`natbib`、`hyperref`
- 字体：宋体、黑体、楷体、隶书（Windows 自带）及 Times New Roman

## 编译方法

任选其一：

```bash
latexmk                      # 推荐：读取 latexmkrc，自动 XeLaTeX + BibTeX
latexmk -pvc                # 监听修改自动编译（配合编辑器预览）
```

或手动执行：

```bash
xelatex main
bibtex  main
xelatex main
xelatex main
```

不运行 BibTeX 时，需把 `main.tex` 中 `\bibliography{references}` 换成注释里的手工 `thesisbib` 写法，然后 `xelatex main` 编译两次。

> Overleaf：新建项目上传整个文件夹，编译器选 XeLaTeX，主文档设为 `main.tex`。
> Overleaf 没有 Windows 字体，需把 `lsu-thesis.cls` 中的 `fontset=windows` 改为 `fontset=fandol`，
> 并删去封面里的 `\lishu`（隶书）两行，改用 `\songti` 或 `\heiti`。

## 修改指南

| 要改的内容 | 位置 |
|---|---|
| 题目、学院、导师、班级、姓名、学号、届别、日期 | `main.tex` 开头 `\covertitle` … `\coverdate` |
| 页眉文字 | `\lsuheader{...}` |
| 中文摘要、关键词 | `cnabstract` 环境、`\cnkeywords{}` |
| 英文题目、作者信息、摘要、关键词 | `\entitle{}`、`\enauthorinfo{专业}{班级}{姓名}{导师}`、`enabstract`、`\enkeywords{}` |
| 正文章节 | `\section{}`、`\subsection{}`、`\subsubsection{}` |
| 不编号但进目录的标题（引言、结论） | `\lsusectionstar{...}` |
| 致谢、附录标题 | `\lsuheading{致\hspace{0.8em}谢}` |
| 插图 | 图片放入 `figures/`，`\includegraphics[width=0.72\textwidth]{figures/xxx.pdf}` |
| 参考文献 | 编辑 `references.bib`，正文用 `\citep{key}` 引用 |

## 文档类选项

```latex
\documentclass{lsu-thesis}           % 文史类（默认）：一、/（一）/1.
\documentclass[science]{lsu-thesis}  % 理工类：第1章 / 1.1 / 1.1.1，每章另起一页
```

## 参考文献

- 默认采用 `gbt7714-numerical` 样式（GB/T 7714-2015 顺序编码制），上标引用：
  - `\citep{key}` → 上标 `[1]`
  - 同一文献多次引用标页码：`\citep[12]{key}`
- `references.bib` 已给出期刊论文、专著、学位论文、报纸、专利、标准、报告、电子资源等示例条目。
- 文献类型与 BibTeX 入口对应：`article`=J、`book`=M、`incollection`=M//、`inproceedings`=C、
  `phdthesis`/`mastersthesis`=D、`techreport`=R、`patent`=P、`standard`=S、`newspaper`=N、
  `electronic`/`online`=EB/OL、`misc`=[Z]。

## 主要格式（与学院模板一致）

- A4；上下右页边距 2.5 cm，左 3.0 cm；1.5 倍行距
- 正文宋体五号，首行缩进 2 字；一级标题黑体四号、二级/三级标题黑体小四，左空 2 字，后不加标点
- 摘要/关键词标签黑体小五，内容宋体小五，换行顶格；英文全部 Times New Roman
- 页眉宋体小五居中；页码从正文起为 1，页脚右侧
- 图题在图下、表题在表上，按章编号：图 3-1、表 3-1、式 (3-1)

## 常见问题

1. **封面题目太长**：`\covertitle{}` 目前为单行居中，约 17 个三号字以内；更长时请拆成主副标题或自行改用 `\parbox` 换行。
2. **编译后目录为空或引用显示 ??**：多编译几次（或直接用 `latexmk`）。
3. **`gbt7714.sty` not found**：用 TeX Live 管理器安装 `gbt7714` 宏包，或改用 `thesisbib` 手工写法。
4. **页面边距想微调**：修改 `lsu-thesis.cls` 中 `\geometry{...}` 一行。
