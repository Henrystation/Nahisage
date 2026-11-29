# 南京理工大学 2026 本科毕设模板

[南京理工大学 2026 本科毕设模板 · 下载完整工程 ZIP](https://raw.githubusercontent.com/Henrystation/Nahisage/main/examples/njust-2026/NJUST-Bachelor-Template.zip) · [查看 main.tex](NJUST-Bachelor/main.tex) · [浏览起稿工程](NJUST-Bachelor)

解压整个 ZIP，打开 `NJUST-Bachelor/main.tex`。包内有封面、章节、校标、版式文件、参考文献和使用说明。封面及声明使用占位字段，示例正文、读数和书目供起稿练习。

## 第 24、49 集演示

[下载两集填写示例 ZIP](https://raw.githubusercontent.com/Henrystation/Nahisage/main/examples/njust-2026/NJUST-2026-LaTeX-Examples-EP24-EP49.zip) · [第 24 集 main.tex](EP24/main.tex) · [第 49 集 main.tex](EP49/main.tex)

第 24 集演示填写封面、插入引用和检查 PDF。第 49 集演示外封与内封的姓名联动，以及英文扉页独立填写。两集使用演示身份，解压后可分别打开 `EP24/main.tex` 和 `EP49/main.tex`。

## 编译

在纳知中打开对应的 `main.tex`，选择 XeLaTeX 后编译。使用 TeX Live 时，需要 XeLaTeX、latexmk、BibTeX 和 CTeX。在 `main.tex` 所在目录也可以运行以下命令。

```sh
latexmk -xelatex -interaction=nonstopmode -halt-on-error main.tex
```

## 适用范围与来源

这份纳知教程配套起稿的版式依据学校 2026 年 11 月 6 日公布的本科毕设报告撰写格式整理。正式提交前按所在学院当届的封面、声明、签字和装订要求核对。 [校方撰写格式](https://bysj.njust.edu.cn/NewsDetail.aspx?ConfigurationID=n5IuBXqj3nE%3D&HomePageManagementID=dfVN%2FGIodGo%3D) · [校方工作管理规定](https://bysj.njust.edu.cn/NewsDetail.aspx?ConfigurationID=n5IuBXqj3nE%3D&HomePageManagementID=P0CAS8Y3vaM%3D)

版式沿用本科版 njustThesis。各工程保留原作者署名和文件许可，许可证随包放在 `licenses/`。参考文献使用 CTAN 的 `gbt7714` v3.1.2。校标按学校对标识的使用要求使用。 [来源与许可](NJUST-Bachelor/来源与许可.txt) · [早期模板源码档案](https://code.google.com/archive/p/latex-njust808/) · [GB/T 7714 样式 v3.1.2 源码](https://github.com/zepinglee/gbt7714-bibtex-style/tree/v3.1.2)

[ZIP 的 SHA-256 校验表](SHA256SUMS.txt)
