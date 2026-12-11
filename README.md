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
| `key-publications.tex` | 主要代表作 | 通过 `\nocite` 选取 bib 条目，按给定顺序排列 |
| `presentation.tex` | 学术报告 | |
| `honors.tex` | 学术奖励 | |
| `grants.tex` | 科研资助 | 使用 `cvgrantcategory` / `\cvgrantentry` |
| `academic-service.tex` | 学术服务 | |
| `skills.tex` | 研究技能 | |
| `coauthored-publications.tex` | 参与论文 | 通过 `\nocite` 选取，按年份倒序 |
| `miscellaneous.tex` | 其他 | 两个版本当前均未启用 |

章节的显示顺序由主文件中的 `\input{...}` 顺序决定；不需要的章节注释掉对应行即可。

## 环境要求

- TeX Live（或 MiKTeX）完整安装，需包含 `xelatex`、`biber` 以及宏包 `fontawesome5`、`simpleicons`、`roboto`、`sourcesanspro`、`xeCJK`、`biblatex`。
- 中文字体已放在 `fonts/`，无需系统安装；英文字体由 `roboto`/`sourcesanspro` 宏包提供。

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

1. **个人信息**：修改主文件导言区的 `\name`、`\email`、`\homepage`、`\github`、`\googlescholar`、`\orcid` 等；不需要的项注释掉即可。
2. **教育 / 经历 / 报告 / 奖励 / 技能**：直接编辑 `cv-cn/`、`cv-en/` 下对应文件。更新时中英文两边同步修改，保持一致。
3. **论文**：
   1. 在 `my_publications.bib` 中新增或更新条目（中英文共用）。用提供的 bib 合并时，删掉每条记录的 `file` 字段（Zotero 本地 PDF 路径）；仓库里另行写上、导出文件里没有的字段要保留（目前是 `huangEstablishingModelingSystem2023` 的 `addendum`）；
   2. 在 `key-publications.tex`（代表作）或 `coauthored-publications.tex`（参与论文）中添加 `\nocite{<bibkey>}`；
   3. 代表作使用 `\newrefcontext[sorting=none]`，顺序即 `\nocite` 的书写顺序；参与论文使用 `sorting=ydnt`（年份倒序）；
   4. 两个章节均用 `\renewcommand{\publabelprefix}{J}` 设置编号前缀；代表作使用 `\setcounter{acvpub}{0}` 重置编号。
4. **作者姓名高亮、通讯作者标记**：由 `awesome-cv.cls` 中的 `\myname`、`\mynamestyle`、`\correspondingmark`、`\setcorrespondingauthors` 控制，可在主文件导言区用 `\renewcommand` 覆盖。
5. **科研资助**：`grants.tex` 中的 `\cvgrantnolabel`、`\cvgranttitleskip` 等宏用于调整标签与间距，条目格式为
   `\cvgrantentry{<项目名称>}{<资助来源>}{<资助类型>}{<项目编号>}{<金额>}{<资助周期>}`。
6. **版式**：页边距在主文件的 `\geometry{...}` 中；主题色由 `\colorlet{awesome}{...}` 设置（当前为 `awesome-red`）；字号与字体样式集中在 `awesome-cv.cls` 的 “Configuration for fonts” 部分。

## 中英文版本差异

- `CV-cn.tex` 额外加载 `xeCJK` 并设置 `STDongGuanTi` 字体，页脚为“顾俊 · 个人简历”；
- `CV-en.tex` 启用了 `\quote{...}` 座右铭，并默认引入 `research-interests`；
- 两者共用同一份 `awesome-cv.cls` 与 `my_publications.bib`。

## 云端构建与发布

[.github/workflows/build-cv.yml](.github/workflows/build-cv.yml) 在推送时按改动范围分别编译中、英文版（`bib` / `cls` / 工作流文件的改动会触发两者），PDF 作为 Actions artifact 上传。推送到 `main` 时还会上传到 Cloudflare R2：

- `CV-en-latest.pdf`、`CV-cn-latest.pdf`：固定链接，`Cache-Control: max-age=300`；
- `CV/CV-en-<UTC 时间>.pdf`、`CV/CV-cn-<UTC 时间>.pdf`：带时间戳的存档（如 `20261208T014932Z`），永不覆盖。

需要在仓库的 Actions secrets 中配置 `R2_ACCESS_KEY_ID`、`R2_SECRET_ACCESS_KEY`、`R2_ACCOUNT_ID`、`R2_BUCKET`（后两项也可放在 Variables）。

## 版本管理约定

`.gitignore` 已忽略 LaTeX 中间文件、PDF、`build-*/` 输出目录、`.vscode/` 以及压缩包，仓库仅保存源码与字体。
