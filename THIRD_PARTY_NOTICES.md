# 第三方组件与许可

本仓库只分发编译所必需的第三方文件，均未修改。

## Elsevier CAS Bundle

| 文件 | 版本 | 许可 |
| --- | --- | --- |
| `paper/cas-sc.cls` | 2.4（2024/05/04） | LaTeX Project Public License 1.3c |
| `paper/cas-common.sty` | 2024/05/04 | LaTeX Project Public License 1.3c |
| `paper/thumbnails/*.jpeg` | 随 CAS Bundle | 同上 |

版权归 Elsevier 所有。文件头保留原始版权与许可声明。LPPL 1.3c 允许原样再分发；本仓库未修改这些文件，若需修改请改名后分发。
官方来源：Elsevier 作者指南页提供的 `els-cas-templates.zip`。
许可全文：<https://www.latex-project.org/lppl.txt>

## `paper/cn-stubs/`

`stix.sty` 与 `charis.sty` 是本仓库编写的**空宏包**（仅 `\ProvidesPackage` 一行），用于阻止 CAS 类在 XeLaTeX 下加载 Type1 数学字体。属原创内容，随本仓库 MIT 许可。

## 字体

仓库**不分发**字体文件，只引用系统字体：

| 字体 | 用途 | 许可 |
| --- | --- | --- |
| SimSun / SimHei | 中文正文与粗体 | 随 Windows 分发，不可再分发 |
| TeX Gyre Termes | 西文与数字 | GUST Font License |
| STIX Two Math | 数学 | SIL Open Font License 1.1 |

PDF 中嵌入了上述字体的子集，属正常排版嵌入。

## LaTeX 宏包

`tikz`/`pgf`、`booktabs`、`tabularx`、`fontspec`、`xeCJK`、`natbib`、`lastpage` 等均为 TeX 发行版自带组件，遵循各自的 LPPL 或兼容许可，未在本仓库重复分发。
