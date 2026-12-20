# LaTeX-Templates-collected

收集整理的高校本科学位论文 LaTeX 模板。每个模板目录自包含：主文件、文档类、参考文献库、示例图片、说明文档与一键编译配置，可直接上传 Overleaf 或在本地用 `latexmk` 编译。

## 模板列表

| 目录 | 学校 | 文档类 | 说明 |
|---|---|---|---|
| [`lsu-thesis-template/`](lsu-thesis-template/) | 丽水学院 | `lsu-thesis.cls` | 依据教师教育学院 2026 届《正文格式及参考文献》制作；支持文史类 / 理工类两种标题编号；BibTeX + gbt7714（GB/T 7714-2015） |
| [`xjnu-thesis-template/`](xjnu-thesis-template/) | 新疆师范大学 | `xjnuthesis.cls` + `xjnuthesis.sty` | 复刻教务处《本科毕业论文（设计）范例》版式；含中英文摘要、图表中英文双语注；BibTeX + gbt7714 |

## 快速开始

```bash
cd lsu-thesis-template     # 或 xjnu-thesis-template
latexmk                    # 自动 XeLaTeX + BibTeX（读取各自目录下的 latexmkrc）
```

要求 TeX Live 2022+，使用 **XeLaTeX** 编译。各模板的具体用法、选项与格式说明见其目录内的 `README.md`。

## 统一目录约定

```
<模板目录>/
├── README.md            # 使用说明
├── main.tex             # 论文主文件
├── main.pdf             # 编译样例
├── *.cls / *.sty        # 文档类与版式宏包
├── references.bib       # 参考文献数据库
├── latexmkrc            # latexmk 配置
├── .gitignore
├── figures/             # 论文插图与封面素材
└── docs/                # 学校原始范例/规范（如有）
```

## 备注

- 两个模板均针对各自学校的 Word 范例逐项还原，其他学校或学院使用前请核对本校最新格式要求。
- `xjnu-thesis-template/figures/` 中的校名题字（启功先生手迹）由原始低清截图经平滑、矢量化重绘，提供 PDF 矢量、高清 PNG 与 SVG 三种格式。
