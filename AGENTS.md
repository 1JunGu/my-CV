# 代理约定

## 文献列表

用提供的 `.bib` 更新 `my_publications.bib` 时：

- 删除每条记录的 `file` 字段。这些是 Zotero 的本地 PDF 路径，不要写入仓库。
- 保留仓库里手工添加、导出文件中没有的字段。目前是 `huangEstablishingModelingSystem2023` 的 `addendum`。

## 编译

文献条目、文字、章节内容这类简单替换：改完文件、开好 PR 即可。不要在代理虚拟机上安装 TeX，也不要本地编译 PDF。

用户同意该 PR 之后，再合并到 `main`。推到 `main` 后由 GitHub Actions 编译中英文 PDF。
