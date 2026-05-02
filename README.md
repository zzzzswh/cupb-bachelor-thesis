# 中国石油大学（北京）本科毕业设计（论文）LaTeX 模板

基于 `cupbthesis` 文档类的本科毕业论文项目。

## 目录结构

```
cupb-BenKeBiShe/
├── main.tex                   主入口文件
├── build.sh                   一键编译脚本
├── .gitignore                 忽略编译中间文件
│
├── style/                     模板样式文件（一般不要改）
│   ├── cupbthesis.cls         文档类（封面、页眉、字体、章节样式）
│   ├── cupbthesis/            模板依赖
│   ├── cupcode.sty            代码块样式
│   └── manual/                模板使用手册（PDF 在 style/cupbthesis/manual/ 下）
│
├── figures/                   图片
│   └── cuplogo.jpg            校徽
│
├── bib/                       参考文献数据库
│   ├── main.bib
│   └── ref.bib
│
└── chapters/                  各章节正文
    ├── abstract.tex           中英文摘要
    ├── preface.tex            前言
    ├── chapter1-intro.tex     绪论
    ├── chapter2-related.tex   相关工作
    ├── chapter3-method.tex    研究方法
    ├── chapter4-experiment.tex实验结果
    ├── conclusion.tex         结论
    ├── appendix.tex           附录
    └── acknowledgements.tex   致谢
```

## 环境要求

- **TeX Live**（推荐完整安装）
- **必须用 XeLaTeX 编译**，不能用 pdfLaTeX（中文渲染需要）
- 系统需要中文字体（Windows 自带宋体/黑体即可）

## 编译方法

### 一键编译（推荐）

```bash
./build.sh          # 编译 main.tex
./build.sh manual   # 编译 manual-backup.tex
```

脚本会自动设置搜索路径、跑完 `xelatex → biber → xelatex → xelatex` 整套流程。

### 手动编译

项目根目录下执行：

```bash
export TEXINPUTS="./style//;./figures//;$TEXINPUTS"
xelatex main
biber main
xelatex main
xelatex main
```

### VS Code（LaTeX Workshop）

在 `settings.json` 中设置 `TEXINPUTS` 环境变量，或直接使用 `build.sh` 作为 recipe。

## 填写论文信息

打开 `main.tex`，修改顶部的 `\thesissetup{...}` 块：

```latex
\thesissetup{
  code={11414},                     % 单位代码（中国石油大学北京）
  stunum={2020010101},              % 学号
  title={论文中文题目},
  entitle={English Thesis Title},
  school={地球科学学院},            % 学院名称
  major={资源勘查工程},             % 专业名称
  student={张三},                   % 学生姓名
  teacher={李四教授},               % 指导教师
  datefrom={2026年1月},             % 起始时间
  dateto={2026年5月},               % 截止时间
}
```

## 写作流程

1. **先编译一次**，确认环境没问题、能输出 PDF
2. 对照 `style/cupbthesis/manual/` 下的手册，看每个命令的实际效果
3. 把 `chapters/` 里的占位内容逐段替换成你的论文内容
4. 新增图片放到 `figures/`，参考文献条目加到 `bib/main.bib`

## 参考文献

往 `bib/main.bib` 里加 BibTeX 条目。Google Scholar 文章下方的 "Cite → BibTeX"
直接复制即可。正文中引用用 `\cite{...}`。

## 图片

图片放到 `figures/` 文件夹里，正文中：

```latex
\begin{figure}[htbp]
  \centering
  \includegraphics[width=0.6\textwidth]{figures/your-image.pdf}
  \caption{图片标题}
  \label{fig:your-label}
\end{figure}
```

格式优先级：PDF > PNG > JPG（PDF 矢量图最清晰）。

## 常见问题

**Q: 报错 "File `cupbthesis.cls' not found"**
A: 需要用 `build.sh` 编译，或者手动设置 `TEXINPUTS=./style//;./figures//;$TEXINPUTS`。脚本会自动处理路径。

**Q: 中文显示成方块或缺字**
A: 没用 XeLaTeX 编译，或者系统缺中文字体。确认使用的是 `xelatex` 不是 `pdflatex`。

**Q: 引用显示为 [?]**
A: 没跑 biber，或者 `.bib` 里没有对应的 key。跑一遍 `xelatex → biber → xelatex → xelatex` 即可。

**Q: 改了样式文件但没生效**
A: 删掉 `.aux`、`.log` 等编译中间文件再重新编译。

## 备份

毕业论文**千万记得多处备份**，至少做到：
- 本地 + 云盘（OneDrive / 坚果云 / Dropbox）
- Git + GitHub/Gitee 私有仓库
- 关键节点导出 PDF 单独存一份

不要只放在一个地方。
