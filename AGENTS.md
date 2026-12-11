# 代理约定

## 文献列表

用提供的 `.bib` 更新 `my_publications.bib` 时：

- 删除每条记录的 `file` 字段。这些是 Zotero 的本地 PDF 路径，不要写入仓库。
- 保留仓库里手工添加、导出文件中没有的字段。目前是 `huangEstablishingModelingSystem2023` 的 `addendum`。

## 编译

文献条目、文字、章节内容这类简单替换：改完文件、开好 PR 即可。不要在代理虚拟机上安装 TeX，也不要本地编译 PDF。

用户同意该 PR 之后，再合并到 `main`。推到 `main` 后由 GitHub Actions 编译中英文 PDF。

编译并上传成功后，把这次的公开链接发给用户：

- 英文最新：https://imgbed.kyuinkoo.top/CV-en-latest.pdf
- 中文最新：https://imgbed.kyuinkoo.top/CV-cn-latest.pdf
- 本次存档：从该次构建日志里的 `s3://imgbed/CV/CV-en-<时间>.pdf`、`s3://imgbed/CV/CV-cn-<时间>.pdf` 取出路径，前面加上 `https://imgbed.kyuinkoo.top/`。存档不会被后续编译覆盖。

最新链接有约 5 分钟缓存。存档链接对应该次 PDF。
