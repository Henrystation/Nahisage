# 南京理工大学 2026 本科毕设 LaTeX 演示工程

这份压缩包包含纳知第 24 集和第 49 集中实际使用的可编辑示例。版式依据南京理工大学 2026 年 11 月 6 日公开的本科毕设报告撰写格式整理，属于纳知教程示例。正式交稿请按学院当届要求核对封面、声明、签字和装订。 [校方 2026 撰写格式](https://bysj.njust.edu.cn/NewsDetail.aspx?ConfigurationID=n5IuBXqj3nE%3D&HomePageManagementID=dfVN%2FGIodGo%3D) · [本科毕业设计工作管理规定（2026 版）](https://bysj.njust.edu.cn/NewsDetail.aspx?ConfigurationID=n5IuBXqj3nE%3D&HomePageManagementID=P0CAS8Y3vaM%3D)

## 选择入口

| 目录 | 对应视频和内容 |
| --- | --- |
| [EP24/main.tex](EP24/main.tex) | 打开模板、填写外封与内封、插入参考文献并检查 PDF。保留演示学生、DEMO-0001、演示导师和结论中插入的演示文献。 |
| [EP49/main.tex](EP49/main.tex) | 核对外封和中文内封的共用作者定义，以及英语扉页的独立作者定义。保留演示作者林和 Lin Demo。 |

每个目录都是完整工程。将 ZIP 整体解压到有写权限的目录，打开相应的 `main.tex`。封面字段在 `tex/cover.tex`，正文各章在 `tex/`，文献在 `bib/references.bib`。样例身份、读数和书目用于教学演示。

## 编译

在纳知 Windows 1.2.5 中打开 `main.tex`，选择 XeLaTeX，编译后用「文件 → 导出 PDF」。命令行可进入对应目录运行以下命令，TeX Live 需要 XeLaTeX、latexmk、BibTeX 和 CTeX。

```sh
latexmk -xelatex -interaction=nonstopmode -halt-on-error main.tex
```

各目录随附原版式文件的来源、作者署名和许可文本。封面里的校标按校方标识使用要求使用。 [公开版式基础项目](https://github.com/jiec827/njustThesis) · [GB/T 7714 BibTeX 样式来源](https://ctan.org/pkg/gbt7714)

