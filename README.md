# Jun Gu 的个人简历（LaTeX）

基于 [Awesome-CV](https://github.com/posquit0/Awesome-CV)（CC BY-SA 4.0，见 [LICENCE](LICENCE)）定制的学术简历，提供中、英文两个版本，使用 XeLaTeX + Biber 编译。

## 文件结构

```text
.
├── CV-cn.tex               # 中文版主文件（导言区、个人信息、章节装配顺序）
├── CV-en.tex               # 英文版主文件
├── Makefile                # 构建脚本（自动发现 CV-*.tex / CL-*.tex）
├── awesome-cv.cls          # 定制模板类（样式、页眉页脚、cventry/cvhonor/cvgrant* 等宏、文献样式）
├── my_publications.bib     # 全部论文条目，中英文共用
├── shared/publications.tex # 双语共用的代表作与参与论文清单、排序和编号
├── cv-cn/                  # 中文各章节，被 CV-cn.tex 通过 \input 引入
├── cv-en/                  # 英文各章节，被 CV-en.tex 通过 \input 引入
├── fonts/                  # 中文字体 STDongGuanTi（仅 CV-cn 使用，随仓库提供）
├── LICENCE
└── build-CV-cn/、build-CV-en/   # 编译输出（已被 .gitignore 忽略，可随时删除）
```

`cv-cn/` 与 `cv-en/` 中的章节文件同名、一一对应：

| 文件 | 内容 | 备注 |
| --- | --- | --- |
| `research-interests.tex` | 研究方向 | 中文版当前在 `CV-cn.tex` 中被注释，未启用 |
| `education.tex` | 教育背景 | |
| `experiences.tex` | 工作经历 | |
| `presentation.tex` | 学术报告 | |
| `honors.tex` | 学术奖励 | |
| `grants.tex` | 科研资助 | 使用 `cvgrantcategory` / `\cvgrantentry` |
| `academic-service.tex` | 学术服务 | |
| `skills.tex` | 研究技能 | |

两份主文件通过 `\input` 引入各自的章节，用 `\cvSelectedPublications{标题}` 和 `\cvCoauthoredPublications{标题}` 指定论文分组的位置和本地化标题。

## 环境要求

- TeX Live（或 MiKTeX）完整安装，需包含 `xelatex`、`biber` 以及宏包 `fontawesome7`、`accsupp`、`tabularx`、`roboto`、`sourcesans`、`xeCJK`、`biblatex`。
- 中文字体已放在 `fonts/`，无需系统安装；英文字体由 `roboto`/`sourcesans` 宏包提供。

## 编译

在仓库根目录（即本 README 所在目录）执行，完整链路为 `xelatex → biber → xelatex ×2`。

**Makefile（需要 `make`，Windows 下可用 `scoop install make`）：**

```bash
make            # 编译全部文档（CV-*.tex 与 CL-*.tex，自动发现）
make en         # 仅英文版；make cn 为中文版；也可 make CV-en
make watch D=CV-en   # 保存即重新编译
make clean      # 清理中间文件，保留 PDF
make distclean  # 删除 build-*/ 目录
```

新增求职信时，将根文件命名为 `CL-<名称>.tex`（输出到 `build-CL-<名称>/`），无需修改 Makefile；CI 工作流需另行添加对应 job。

**命令行（不使用 make 时，直接调用 latexmk）：**

```powershell
latexmk -xelatex -outdir=build-CV-en CV-en.tex   # 英文版 -> build-CV-en/CV-en.pdf
latexmk -xelatex -outdir=build-CV-cn CV-cn.tex   # 中文版 -> build-CV-cn/CV-cn.pdf
latexmk -c -outdir=build-CV-en CV-en.tex         # 清理中间文件（保留 PDF）
```

**VS Code（LaTeX Workshop）：** 工作区设置位于上一级目录的 `.vscode/settings.json`，其配置为：

- 输出目录 `%DIR%/build-%DOCFILE%`，即 `CV-en.tex → build-CV-en/`；
- 默认编译链 `xelatex → biber → xelatex ×2`；
- 编译成功后自动清理 `.aux/.bbl/.bcf/.blg/.fls/.fdb_latexmk/.run.xml/.xdv`，保留 PDF。

打开 `CV-cn.tex` 或 `CV-en.tex` 后直接编译即可。

## 如何更新内容

1. **个人信息**：修改主文件导言区的 `\name`、`\position`、`\affiliation`、`\email`、`\homepage`、`\github`、`\googlescholar`、`\orcid` 等；只提交打算公开的信息，注释也会随源码公开。
2. **教育 / 经历 / 报告 / 奖励 / 技能**：直接编辑 `cv-cn/`、`cv-en/` 下对应文件。更新时中英文两边同步修改，保持一致。
3. **论文**：
   1. 在 `my_publications.bib` 中更新文献。导入 Zotero 导出文件时去掉 `file` 字段，保留手工添加的 `addendum`。
   2. 在 [shared/publications.tex](shared/publications.tex) 的对应分组中添加一行 `\nocite{<bibkey>}`。每篇只列一次，两种语言同步生效。
   3. 代表作按清单顺序从 J1 编号（`sorting=none`），参与论文按年份倒序（`sorting=ydnt`）接续编号。调整分组时把原行移到另一组。
4. **作者姓名高亮、通讯作者标记**：由 `awesome-cv.cls` 中的 `\myname`、`\mynamestyle`、`\correspondingmark`、`\setcorrespondingauthors` 控制，可在主文件导言区用 `\renewcommand` 覆盖。
5. **科研资助**：`grants.tex` 中的 `\cvgrantnolabel`、`\cvgranttitleskip` 等宏用于调整标签与间距，条目格式为
   `\cvgrantentry{<项目名称>}{<资助来源>}{<资助类型>}{<项目编号>}{<金额>}{<资助周期>}`。
6. **版式**：页边距在主文件的 `\geometry{...}` 中；主题色由 `\colorlet{awesome}{...}` 设置（当前为 `awesome-red`）；字号与字体样式集中在 `awesome-cv.cls` 的 “Configuration for fonts” 部分。

## 中英文版本差异

- `CV-cn.tex` 额外加载 `xeCJK` 并设置 `STDongGuanTi` 字体，页脚为“顾俊 · 个人简历”；
- `CV-en.tex` 启用了 `\quote{...}` 座右铭，并默认引入 `research-interests`；
- 两者共用 `awesome-cv.cls`、`my_publications.bib` 和 `shared/publications.tex`。

## 云端构建与发布

[.github/workflows/build-cv.yml](.github/workflows/build-cv.yml) 使用语言矩阵复用编译和上传步骤。

- 修改某一语言的主文件或章节时只编译该版本，`fonts/` 只触发中文。
- 修改 `shared/`、`my_publications.bib`、`awesome-cv.cls` 或工作流本身时编译两个版本。手动触发也编译两版。
- 构建前检查简历源文件中的电话、生日、地址字段，以及文献库中的本地附件字段。检查包含注释，命中时只列文件名。推送前仍需自行核对公开内容。

各版本分别上传同名 PDF 到 GitHub Actions artifacts。只有在 `main` 上运行时才发布到 Cloudflare R2。

- `CV-en-latest.pdf`、`CV-cn-latest.pdf`：固定链接，`Cache-Control: max-age=300`；
- `CV/CV-en-<UTC 时间>.pdf`、`CV/CV-cn-<UTC 时间>.pdf`：带时间戳的存档（如 `20261208T014932Z`），永不覆盖。

需要在仓库的 Actions secrets 中配置 `R2_ACCESS_KEY_ID`、`R2_SECRET_ACCESS_KEY`、`R2_ACCOUNT_ID`、`R2_BUCKET`（后两项也可放在 Variables）。

## 版本管理约定

`.gitignore` 已忽略 LaTeX 中间文件、PDF、`build-*/` 输出目录、`.vscode/` 以及压缩包，仓库仅保存源码与字体。
