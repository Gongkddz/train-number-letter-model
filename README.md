<div align="center">

# 列车车次字头分配的兼容性约束模型

**从 26 个拉丁字母到 2 个：2026 版《列车车次编排规定》为什么是 Z、N、V**

[![LaTeX](https://img.shields.io/badge/LaTeX-XeLaTeX-008080?logo=latex&logoColor=white)](paper/manuscript.tex)
[![Pages](https://img.shields.io/badge/Pages-6-informational)](paper/manuscript.pdf)
[![License](https://img.shields.io/badge/Code-MIT-blue)](LICENSE)
[![Manuscript](https://img.shields.io/badge/Manuscript-CC%20BY%204.0-lightgrey)](MANUSCRIPT-LICENSE.md)
[![Language](https://img.shields.io/badge/%E8%AF%AD%E8%A8%80-%E4%B8%AD%E6%96%87-red)](#)

[论文 PDF](paper/manuscript.pdf) · [LaTeX 源文件](paper/manuscript.tex) · [数据表](data/) · [复现](#复现) · [引用](#引用)

</div>

---

## 这是什么

2026 年 11 月 25 日起，中国铁路普速旅客列车启用 **Z、N、V** 三个字头：原 T 字头并入 N，原 K 字头与纯数字车次并入 V，Z 保留。这套方案最反直觉的地方在于 N 和 V —— 它们没有汉语含义，只能按英文字母读音念。

本文不解释"官方怎么定的"，而是把字母选择写成一个**带约束的筛选问题**：在既有信息系统的编码格式、车次转译机制与标识辨识要求之下，26 个字母的可行域会被压缩到几个？

答案是 **2 个**。而且正好是官方方案的 N 和 V。

> 这篇稿子是用 [sci-paper-writing](https://github.com/) 的写作规范从零起草的分析性论文，不是实验类研究。数据全部来自公开报道与 2026 版规定，没有一手系统资料。

## 结论速览

| 约束 | 作用 | 效果 |
| --- | --- | --- |
| 字段结构 | 车次字段固定为 1 字母 + 4 位数字，字头写死在老系统里 | 双字母、加位数全部出局 |
| 转译配对 | 转译字母与其伙伴成对占用名额，映射预设不可改 | 一步吃掉 10 个字母 |
| 标识辨识 | 读音像数字、字形像数字、与检票口 A/B 口混同 | 早期筛掉 6 个 |

筛选链条：`26 → 22 → 20 → 10 → 9 → 7 → 5 → 3 → 2`

<table>
<tr>
<td width="50%"><img src="docs/figure1-funnel.png" alt="可行字母集的逐步收缩"></td>
<td width="50%"><img src="docs/figure2-speed-ladder.png" alt="字头与最高运行时速的对应"></td>
</tr>
<tr>
<td align="center"><sub>图 1　可行字母集的逐步收缩</sub></td>
<td align="center"><sub>图 2　字头与最高运行时速的对应</sub></td>
</tr>
</table>

最后剩下的 N 与 V 按速度等级赋义：Z 160 km/h、N 140 km/h、V 120 km/h。V 的转正与纯数字车次并入 V 号段是同一件事的两面 —— 转译映射因此可以反向使用，体系保持闭合。

## 仓库结构

```
.
├── paper/
│   ├── manuscript.tex        # 论文源文件（XeLaTeX）
│   ├── manuscript.pdf        # 编译结果，6 页
│   ├── cas-sc.cls            # Elsevier CAS 单栏类（LPPL 1.3c，原样分发）
│   ├── cas-common.sty        # 同上
│   ├── cn-stubs/             # 空 stix/charis 桩，让数学字体回退到 OpenType
│   └── thumbnails/           # CAS 类依赖的小图
├── data/
│   ├── letters_2026.csv      # 2026 版在用字头、读法、号段与速度档位
│   ├── excluded_letters.csv  # 退出可行域的字母与原因
│   ├── funnel_stages.csv     # 筛选漏斗逐步计数
│   └── segment_capacity.csv  # 各号段端点与容量
├── docs/                     # 两张图的 400 dpi 预览
├── build.ps1 / build.sh      # 一键编译
├── LICENSE                   # MIT（脚本与数据）
├── MANUSCRIPT-LICENSE.md     # CC BY 4.0（论文正文与图）
├── CITATION.cff
└── THIRD_PARTY_NOTICES.md
```

## 复现

**环境**：TeX Live 2023+ 或 MiKTeX（含 `xelatex`、`xeCJK`、`fontspec`、`tikz`、`booktabs`）。

**字体**（本稿依赖系统字体，缺字会静默替换）：

| 用途 | 字体 | 来源 |
| --- | --- | --- |
| 中文正文 | SimSun（宋体） | Windows 自带；macOS/Linux 可换成 Source Han Serif |
| 中文粗体 | SimHei（黑体） | Windows 自带；或 Source Han Sans Bold |
| 西文与数字 | TeX Gyre Termes | TeX 发行版自带 |
| 数学 | STIX Two Math | TeX 发行版自带 |

换字体只需改 `paper/manuscript.tex` 导言区的 4 行 `\setCJKmainfont` / `\setmainfont`。

```powershell
# Windows
./build.ps1
```

```bash
# macOS / Linux
./build.sh
```

编译要点：**必须**带 `-include-directory=cn-stubs`。CAS 类会加载 STIX/Charis 的 Type1 数学字体，XeLaTeX 下字形映射错乱（`\in`、`\setminus` 会印成无关字符）；`cn-stubs/` 里的同名空宏包让类退回 OpenType 数学字体。

## 数据字典

| 文件 | 列 | 说明 |
| --- | --- | --- |
| `letters_2026.csv` | 字头 / 读法 / 含义 / 号段 / 最低时速_kmh / 最高时速_kmh / 类别 | 13 个字头。速度档位留空表示公开材料未给出该字头的速度区间（D、C、S、Y、B、DH），未作推测填充 |
| `excluded_letters.csv` | 字母 / 退出原因 / 约束类别 | 12 个退出旅客字头池的字母 |
| `funnel_stages.csv` | 步 / 筛选规则 / 本步退出 / 剩余字母数 | 9 步，与图 1 一一对应 |
| `segment_capacity.csv` | 字头 / 号段 / 起始 / 终止 / 数量 | 容量按区间端点计数，含端点 |

CSV 为 UTF-8 with BOM，Excel 直接双击不乱码。

## 缘起

最初的问题来自 B 站 UP 主"**深度揭秘！铁路新车次方案如何形成，为什么是 Z、N、V？**"（[BV1rXyqzqEzD](https://www.bilibili.com/video/BV1rXyqzqEzD/)）：它指出老系统把字头写死、转译字母成对占用，从而把可用字母压到极少。

本文在那条线索上做了 3 件事：把约束写成可复现的筛选算子、逐项核对国铁集团与新华社的公开口径、补上号段容量计数与体系闭合条件。视频未涉及的一手系统资料与完整转译表，本文按公开材料能支持的范围处理，边界写在 5.3 节。

## 事实与边界

写这篇稿子时逐条核对过公开材料，有 3 处值得写下来：

1. **时间**：实施日是 **2026 年 11 月 25 日**，不是 1 月。动车组字头（X/G/T/K/D/C/S 的新含义）要等 **12 月下旬**第二批才落地，所以在第二批之前，T、K 开头的车仍是普速车。
2. **转译配对**：配对闭包内共 10 个字母（7 个保留字头 + 3 个转译伙伴），但公开材料没有逐条列出那 3 个伙伴是谁。论文按名额计数处理，`excluded_letters.csv` 把 P、Q、W 列为配对占用 —— 这是由"去掉 10 个后剩 10 个"的算术反推的，拿到完整转译表可逐字母复核。
3. **老系统约束**：字段写死、源码丢失这类细节来自公开技术解读，论文以"2026 版继续采用单字母与 4 位数字"作为间接证据，并在 5.3 节写明了这个边界。

本文主题属铁路运输组织与信息标准化，版式借用了 Elsevier CAS 模板，**与 Fire Safety Journal 的收稿范围无关**。

## 引用

```bibtex
@misc{gongkedaduizhang2026trainnumber,
  author       = {攻科大队长},
  title        = {列车车次字头分配的兼容性约束模型与 Z、N、V 方案的可行域推导},
  year         = {2026},
  month        = {12},
  howpublished = {\url{https://github.com/Gongkddz/train-number-letter-model}},
  note         = {中文预印本}
}
```

仓库根目录的 [`CITATION.cff`](CITATION.cff) 可被 GitHub 的 "Cite this repository" 直接读取。

## 许可

- **论文正文与图**：CC BY 4.0，见 [MANUSCRIPT-LICENSE.md](MANUSCRIPT-LICENSE.md)
- **构建脚本与数据表**：MIT，见 [LICENSE](LICENSE)
- **`paper/cas-sc.cls`、`paper/cas-common.sty`**：Elsevier CAS Bundle，LPPL 1.3c，原样分发未修改，版权归 Elsevier。详见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)

引用本文时请保留作者署名与本仓库链接。
