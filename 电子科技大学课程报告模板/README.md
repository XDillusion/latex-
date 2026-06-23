# 电子科技大学课程报告模板

基于 ThesisUESTC 修改的课程作业/实验报告 LaTeX 模板。

## 文件结构

```
├── uestc-report.cls       ← 文档类（核心）
├── thesis-uestc.bst       ← 参考文献样式（复用自 ThesisUESTC）
├── main.tex               ← 单文件版（所有内容写在一个文件里，适合短报告）
├── main_multifile.tex     ← 多文件版入口（分章节管理，适合长文档）
├── chapters/              ← 分章节文件
│   ├── c1_intro.tex
│   ├── c2_basics.tex
│   ├── c3_experiment.tex
│   ├── c4_conclusion.tex
│   └── template.tex       ← 章节模板
├── misc/                  ← 其他内容
│   ├── chinese_abstract.tex
│   ├── english_abstract.tex
│   ├── acknowledgement.tex
│   └── appendix.tex
├── reference.bib          ← 参考文献数据库
├── latexmkrc              ← latexmk 自动编译配置
├── pic/
│   └── logo.pdf           ← 学校 Logo
├── README.md
└── .gitignore
```

## 使用方法

### 1. 填写封面信息

打开 `main.tex`（单文件版）或 `main_multifile.tex`（多文件版），在导言区修改：

```latex
\title{你的报告题目}
\author{你的姓名}
\school{你的学院}
\major{你的专业}
\advisor{导师姓名}
\coursename{课程名称}
\studentid{你的学号}
\date{提交日期}
```

### 2. 编译

**推荐方式（一行命令）：**
```bash
# 单文件
latexmk main.tex
# 或多文件
latexmk main_multifile.tex
```

**手动编译：**
```bash
xelatex main.tex
bibtex main
xelatex main.tex
xelatex main.tex
```

**清理缓存：**
```bash
latexmk -c main.tex
```

### 3. 写内容

- `\chapter{章标题}` — 新建一章（自动编号"第一章"）
- `\section{节标题}` — 新建一节
- `\subsection{子节标题}` — 新建子节
- `\begin{equation}...\end{equation}` — 公式
- `\begin{figure}...\end{figure}` — 图片
- `\begin{table}...\end{table}` — 表格
- `\begin{algorithm}...\end{algorithm}` — 算法
- `\cite{label}` — 引用文献（上标）
- `\citing{label}` — 引用文献（行内）
- `\thesisfigurelist` — 图目录
- `\thesistablelist` — 表目录
- `\thesisglossarylist` — 缩略词表
- `\thesisappendix` — 开始附录

### 4. 文档类选项

```latex
\documentclass[print]{uestc-report}   % 双面打印（默认）
\documentclass[oneside]{uestc-report} % 单面
\documentclass[blind]{uestc-report}   % 盲审模式（隐藏作者信息）
```

## 两种写作方式

| 方式 | 入口文件 | 适用场景 |
|------|--------|---------|
| 单文件 | `main.tex` | 报告较短（<10页），所有内容写在一个文件里 |
| 多文件 | `main_multifile.tex` | 报告较长，分章节管理，各章写在 `chapters/` 下 |

## VS Code 配置建议

安装 LaTeX Workshop 扩展后在 `.vscode/settings.json` 中添加：

```json
{
    "latex-workshop.latey.recipes": [{
        "name": "xelatex ➔ bibtex ➔ xelatex × 2",
        "tools": ["xelatex", "bibtex", "xelatex", "xelatex"]
    }],
    "latex-workshop.view.pdf.viewer": "tab",
    "latex-workshop.latex.autoBuild.run": "never"
}
```

## 与原始 ThesisUESTC 的区别

| 项目 | 课程报告模板 | 学位论文模板 |
|------|------------|------------|
| 文档类 | `uestc-report.cls` | `thesis-uestc.cls` |
| 页眉（偶） | 电子科技大学课程报告 | 论文标题 |
| 页眉（奇） | 当前章名 | 当前章名 |
| 封面 | 课程报告风格 | 学位论文风格 |
| 盲审 | ✅ 支持 | ❌ 不支持 |
| 独创性声明 | ❌ 无 | ✅ 有 |
| 研究成果列表 | ❌ 无 | ✅ 有 |
| 外文翻译 | ❌ 无 | ✅ 有 |
| 学位选项 | ❌ 无 | ✅ 5种学位 |
