# Anthropic Research —— 一个 Typora 主题

[English](README.md) | 中文

一个非官方的 Typora 主题，面向长文、文字优先的 Markdown，设计参照 Anthropic 的研究文章（如 [Working with AI](https://www.anthropic.com/research/working-with-ai)）。屏幕端是暖色纸面与克制的衬线阅读栏；打印端是与美国 Letter 纸型对齐的版式，以一篇 29 页的研究文章参考稿校准：衬线正文、克制的无衬线标题、出血图、代码面板、尾注与页脚。侧边栏大纲被排成那些文章开头的编号、带横线的目录列表，并移除了 Typora 的标签栏。中文与拉丁字体并列设置（Noto Serif SC / Noto Sans SC，强调用 LXGW WenKai），字重经过校准，使两种文字保持同等的视觉灰度。

## 快速开始

1. **获取文件。** 克隆本仓库，或下载 release ZIP。
2. **补上拉丁字体。** 把[拉丁字体](#拉丁字体)章节列出的 13 个 OTF 放入 `anthropic-research-fonts/`，与 `cjk/` 平级。这些字体不随主题分发；缺少时 Typora 会回退到系统衬线字体。
3. **把主题拷进 Typora。** 将 `anthropic-research.css` 和整个 `anthropic-research-fonts/` 文件夹放入 Typora 的主题目录：

    - macOS：`~/Library/Application Support/abnerworks.Typora/themes`
    - Windows：`%APPDATA%\Typora\themes`
    - Linux：`~/.config/Typora/themes`

    ```bash
    # macOS，在仓库根目录执行
    THEMES="$HOME/Library/Application Support/abnerworks.Typora/themes"
    cp anthropic-research.css "$THEMES/"
    cp -R anthropic-research-fonts "$THEMES/"
    ```

4. **切换并检查。** 重启 Typora，在**偏好设置 → 外观**中选择本主题，打开 `demo.md` 检查屏幕与打印效果。PDF 导出设置见[这里](#pdf-导出)。

欢迎任何人提交 bug 报告与兼容性问题——[提一个 issue](../../issues/new)，附上你的 Typora 版本、操作系统、问题出现在屏幕还是打印，方便的话再加一小段 Markdown 复现样例。报告是修复 bug 的前提。

![主题屏幕预览](preview/demo-top.png)

![打印预览：五个美国 Letter 页面](preview/demo-print-pages.png)

## 包含内容

- **屏幕设计** —— 646px 阅读宽度，17.5px/1.74 的 Anthropic Serif Text 正文（中文为 Noto Serif SC Text 450），42px 展示标题配一条 53% 的发丝线，无衬线章节标题、蓝色链接、暖色纸面 `#FAF9F5`。
- **编号大纲** —— 侧边栏为 13/20 的 sans 加 Anthropic Mono 目录列表：细线行、补零的章节编号、展示衬线的文档标题，以及安静的当前项状态。Files / Outline / Search 标签栏被隐藏，面板直接展开为列表。
- **打印设计** —— 612 × 792pt 页面，406pt 版心，11/18pt 衬线，H2 15/19.5pt，H3 11/18pt，438.16pt 代码面板，出血图与表格，8/11pt 图注与尾注。
- **内置中文字体** —— 7 个 WOFF2 子集（Noto Serif SC 450/550 与 Display 500、Noto Sans SC 400/600、Noto Sans Mono CJK SC、LXGW WenKai），全部为 SIL Open Font License 授权，中文离线渲染，不发网络请求。
- **不含拉丁字体** —— 主题需要在 `anthropic-research-fonts/` 中放置 13 个 Anthropic Serif Text、Sans Text、Mono 与 Serif Display 的静态实例，它们是 Anthropic 的专有字体，不在本仓库分发；见[拉丁字体](#拉丁字体)。缺少时拉丁文字回退到 Iowan Old Style / Georgia，度量会轻微偏移。
- **唯一的装饰** —— 标题下的那条发丝线。其余全部是间距、字体与线条。
- **无封面** —— 参考文章的鼠尾草绿封面被有意省略；第 1 页是排版式标题页。
- **无深色模式** —— 这是一个单浅色主题，不包含深色版本。

## 仓库结构

```text
anthropic-research.css        主题样式表
anthropic-research-fonts/     拉丁字体（13 个 OTF，不在本仓库）
  cjk/                        中文子集（7 WOFF2 + OFL 许可）
demo.md                       演示文章
assets/
  figure-adoption.png         demo 使用的示意图表
preview/
  demo-top.png                屏幕：页面顶部（1440 × 1000）
  demo-full.png               屏幕：整篇文章（1440 × 5157）
  demo-overview.png           屏幕：缩小总览（720 × 2578）
  demo-print-p1.png           打印：第 1 页（1.5×）
  demo-print-pages.png        打印：全部五页
  sidebar-outline.html        用于大纲预览的 Typora-DOM 模拟
  sidebar-outline.png         屏幕：大纲与文章并排
  sidebar-outline-detail.png  屏幕：仅大纲面板
```

## 安装

把样式表和字体文件夹复制到 Typora 的主题目录。

```bash
# macOS
THEMES="$HOME/Library/Application Support/abnerworks.Typora/themes"
cp anthropic-research.css "$THEMES/"
cp -R anthropic-research-fonts "$THEMES/"
```

Windows 的目录是 `%APPDATA%\Typora\themes`，Linux 是 `~/.config/Typora/themes`。重启 Typora，或重新打开**偏好设置 → 外观**并选择 **Anthropic Research**。

字体文件夹带命名空间（`anthropic-research-fonts/`），不会与其他主题的字体冲突。保持 `cjk/` 子文件夹原位：样式表引用它来渲染中文，缺了它中文会回退到系统字体。拉丁字体不在本仓库：请把[拉丁字体](#拉丁字体)列出的 13 个 OTF 直接放进 `anthropic-research-fonts/`，与 `cjk/` 平级，再重启 Typora。

## 拉丁字体

设计建立在 Anthropic 的专有字体之上，本仓库不分发这些文件。样式表按文件名映射 13 个文件；字体内部的 name table 不重要，重要的是文件名与字形轮廓：

| `anthropic-research-fonts/` 中的文件 | 家族 | 字重 / 样式 |
|---|---|---|
| `AnthropicSerif-Text-Regular.otf` | Anthropic Serif Text | 400 |
| `AnthropicSerif-Text-Italic.otf` | Anthropic Serif Text | 400 italic |
| `AnthropicSerif-Text-Semibold.otf` | Anthropic Serif Text | 600 |
| `AnthropicSerif-Text-SemiboldItalic.otf` | Anthropic Serif Text | 600 italic |
| `AnthropicSans-Text-Regular.otf` | Anthropic Sans Text | 400 |
| `AnthropicSans-Text-Italic.otf` | Anthropic Sans Text | 400 italic |
| `AnthropicSans-Text-Semibold.otf` | Anthropic Sans Text | 600 |
| `AnthropicSans-Text-SemiboldItalic.otf` | Anthropic Sans Text | 600 italic |
| `AnthropicMono-Regular.otf` | Anthropic Mono | 400 |
| `AnthropicMono-Italic.otf` | Anthropic Mono | 400 italic |
| `AnthropicSerif-Display-Regular.otf` | Anthropic Serif Display | 400 |
| `AnthropicSerif-Display-Medium.otf` | Anthropic Serif Display | 500 |
| `AnthropicSerif-Display-Italic.otf` | Anthropic Serif Display | 400 italic |

**从哪里获取。** 如果你已通过授权渠道拥有这些字体，把它们重命名为上表列出的文件名即可。否则，维护者的副本是用 fontTools 从 Anthropic 的变量网页字体生成的静态实例——字重 400 和 600，正文光学尺寸 16——anthropic.com 提供的变量字体也可以用同样的方法在本地实例化，仅供个人使用：

```bash
# 上表每一行对应一个静态实例，例如
fonttools varLib.instancer <variable-font> opsz=16 wght=400 \
  -o AnthropicSerif-Text-Regular.otf
```

轴名和源文件取决于你手上的变量字体提供什么，先检查它的 `fvar` 表。请使用静态实例，而不是把一个变量文件改名成 13 个文件名：样式表设置了 `font-synthesis: none`，粗体和斜体只会来自真实的字体切面。

这些文件被有意排除在仓库之外，也请让它们远离 fork——它们是 Anthropic 的财产，本主题获授权随附的只有 OFL 中文字体子集。

**缺少这些字体时**，拉丁文字回退到 Iowan Old Style、Georgia 或系统衬线（见样式表顶部的字体栈），页面度量会随之变化。中文不受影响，因为 CJK 子集是内置的。所有预览图与 demo 都是在完整字体集下渲染的。

## 侧边栏大纲

![带有编号章节的 Typora 大纲面板](preview/sidebar-outline-detail.png)

侧边栏大纲是对 Anthropic 研究文章开头目录列表的转写：一列编号、带横线的目录，而不是一摞胶囊按钮。文档 H1 以 Anthropic Serif Display 排在列表上方；H2 章节用 Anthropic Mono 编号为 01、02……；H3 与章节标签对齐，每深一级再缩进 32px。标签为 13px/20px 的 Anthropic Sans Text，字距 0.01em。每行上下各留 12px 的呼吸，行顶部有一条 1px `#DCD7CB` 细线；编号行使用 16px 宽的 mono 列，编号与标签之间相距 16px。

当前标题仅通过把编号和标签加深为 `#231F20` 来标示——没有底色、胶囊或字重变化，对应网站上那种克制的激活状态。悬停只加深标签而不添加背景；折叠箭头只在悬停或章节展开时出现。章节号是由标题顺序生成的 CSS 计数器，每个 H1 重新开始，因此 Markdown 保持朴素，正文标题永远不会被重新编号。

上图是 Typora 大纲标记在 300px 面板宽度下的浏览器模拟；[查看它与正文并排的效果](preview/sidebar-outline.png)。该面板只是屏幕界面：打印时隐藏，对 PDF 没有影响。

Typora 的标签栏是被移除而不是重新设计。两种标签栏变体、大纲标题与分隔线、搜索模式下重复出现的 Files 标签都被隐藏；面板内容直接从纸色标题条下方开始，列表上方没有黑色条带或第二行。面板切换请使用 Typora 的**视图**菜单或侧边栏快捷键。

## 为这套主题写作

### 标题与导语

以一个 `#` 标题开头。紧随其后的段落会被设为导语（standfirst）：字号略大、颜色更柔和，每行限制 56 个字符。标题下的发丝线由 CSS 生成，而不是 Markdown 的水平线。

```markdown
# The Unit of Adoption

AI arrives as a tool, but it changes the shape of a workflow.
```

### 图与图注

把图片放在独立段落中，图注放在下一段、以加粗的图号开头。打印时，图片与图注会扩展到完整的 504pt 宽度；屏幕上图注为 13px 无衬线。

```markdown
![一张关于采用瓶颈的水平条形图](assets/figure-adoption.png)

**Figure 1:** Where adoption stalls. The values are illustrative.
```

打印端的出血处理使用 `p:has(> img:only-child)`，当前的 WebKit、Chromium 和 WeasyPrint 都支持。如果较旧的引擎忽略它，图片会留在正文宽度内，但依然可读。

### 表格、列表、引用与代码

标准 GFM 均可使用。表格在打印时得到出血处理：0.75pt 细线、8pt 大写表头。无序与有序列表使用自定义标记，使打印几何与参考一致（文字在 126pt，标记在 108pt）。引用块在打印时缩进到 144pt，不带线条或底色。围栏代码变成 438.16pt 宽、底色 `#E6E7E8` 的面板；长行会折行而不是溢出。

### 脚注

使用普通的 Markdown 脚注：

```markdown
A tool becomes useful inside a repeatable unit of work.[^1]

[^1]: A repeatable unit of work has an owner, inputs, and a finish line.
```

Typora 的 `.footnotes` 和 Python-Markdown 的 `.footnote` 容器都有样式。打印时脚注块上方有一条 207pt 的发丝线，文字为 8/11pt，标记为 6.5pt。

### YAML front matter

文件顶部的 YAML 块会被排成安静的元数据块，而不是代码面板。在支持 CSS named strings 的引擎上，页脚左侧文字取自第一个 H1；即使 YAML 块还携带其他元数据，也请把文档标题留在 H1 中。

## 中文排版

中文被当作一等文字系统处理，而不是回退选项。每个字体栈都先列 Anthropic 字体、再列中文伴随字体，因此拉丁单词、数字与标点保持原字体，汉字则使用中文字体；`unicode-range` 把中文字体限制在汉字与 CJK 标点上，纯英文文档永远不会下载它们。

字重按文字系统分别校准，因为 Noto 名义上的 400 在同字号下看起来比 Anthropic Serif Text 更重。中文正文实例化为 450、粗体为 550，既保持拉丁文的对比度，又不让中文粗体喧宾夺主；展示标题使用 Noto Serif SC 的 500 切面，无衬线标题与表头使用 Noto Sans SC 600。

| 场景 | 拉丁 | 中文 |
|---|---|---|
| 正文 | Anthropic Serif Text 400 | Noto Serif SC Text 450 |
| 粗体 | Anthropic Serif Text 600 | Noto Serif SC Text 550 |
| H1 | Anthropic Serif Display 400 | Noto Serif SC Display 500 |
| H2–H5、表头 | Anthropic Sans Text 600 | Noto Sans SC Text 600 |
| 图注、标签、侧边栏 | Anthropic Sans Text 400 | Noto Sans SC Text 400 |
| 代码 | Anthropic Mono 400 | Noto Sans Mono CJK SC 400 |
| 强调、H6 | Anthropic Serif Text Italic | LXGW WenKai |

中文的强调是更换字体而不是倾斜。LXGW WenKai 被声明为 `font-style: italic`，尽管文件本身是直立的，因此对中文使用 `*强调*` 会渲染成楷体，而拉丁强调仍会在字体栈中先找到真正的 Anthropic 斜体。`font-synthesis: none` 阻止浏览器在文章任何位置伪造粗体或斜体。

正文为 17.5px/1.74，并开启 `line-break: strict` 让中文标点留在版心内；640px 断点处变为 16.5px/1.7。字体子集覆盖 GB2312（6,889 个字符）加 CJK 标点；更罕见的字符会落到 Songti SC、PingFang SC 或读者的系统中文字体。打印使用同样的伴随字体，Chromium 打印为 PDF 时会把中文字体与拉丁字体一并嵌入。

由于每个字体栈中拉丁字体排在前面，弯引号、省略号这类共用标点由 Anthropic 字体绘制；汉字和全角形式来自中文子集。这是 CSS 字体栈顺序的自然结果，在混排文本中读起来很自然。

## PDF 导出

为复现参考几何，请使用以下设置：

| 设置 | 值 |
|---|---|
| 纸张尺寸 | US Letter |
| 上边距 | 18.15 mm |
| 下边距 | 18 mm |
| 左右边距 | 19.05 mm |
| 页眉 / 页脚 | 关闭——主题自己绘制页脚 |
| 背景图形 | 开启 |

同样的值也声明在样式表的 `@page` 规则中，因此即使导出对话框不提供边距控制，WeasyPrint 和 Chromium 也会使用它们。如果你的 Typora 版本同时应用对话框边距与 `@page` 边距，请把对话框边距设为零，让样式表接管页面几何。

页脚由 CSS 页边距盒（page-margin boxes）绘制。WeasyPrint 70 能同时渲染左侧标题和右侧页码；Chromium 渲染页码，但不实现 `string(doctitle)` 标题；Typora 的 macOS 导出可能完全忽略这些盒子。如果 PDF 中缺少页脚，可以启用 Typora 自带的页脚来显示页码，或把文档导出为 HTML 再用 Chrome 打印。正文布局、图、图注与脚注不依赖页边距盒。

## 保真度

打印设计是通过用本主题重排一份 29 页美国 Letter 参考稿的第 2 页来验证的。样张与参考稿在成品尺寸、406pt 版心、11/18pt 衬线正文以及下表的几何上一致；测得偏差是用 PyMuPDF 从两个 PDF 中提取的，不是目测估计。该验证早于中文排版对 H1/H2 行距与字距的小幅调整（打印 H1 行距 1.1 → 1.16，打印 H2 18.75 → 19.5pt，外加减小的负字距）；正文行距、版心、页边距、代码、图、表格、脚注与页脚均未改变。

| 属性 | 参考 | 主题 |
|---|---|---|
| 成品尺寸 | 612 × 792pt | 612 × 792pt |
| 版心 | 406pt（x 108–514） | 406pt（x 108–514） |
| 正文 | Serif 11/18pt，`#231F20` | Anthropic Serif Text 11/18pt，`#231F20` |
| H2 | Sans 600，15/18.75pt，顶部 51.5pt | Sans 600，15/19.5pt（为中文增加的行距），顶部 51.46pt |
| 代码面板 | 438.16pt 宽，9 行样张 150pt，`#E6E7E8` | 相同 |
| 图 / 图注 | 504pt 宽，x 54；8/11pt 无衬线 | 相同；图注在图片下方 14.9pt |
| 页脚 | 8pt sans 600 `#939598`，顶部 758pt | 相同 |
| 脚注 | 线 99–306pt，8/11pt，标记 6.5pt | 相同 |

开篇 Summary 段落有一行的断行不同：参考稿第 4 行在 "enterprise" 处结束，把 "customers. We found:" 带到第 5 行；主题把 "customers." 放进了第 4 行，只把 "We found:" 带到第 5 行。这是亚点级的字体度量差异，不是间距差异；段落行数与首行位置保持相同。demo 渲染为 5 页；参考稿是 29 页，因为它的文章更长，而不是因为它的字排得更密。

## 设计说明与限制

- **WebKit 页边距盒。** WeasyPrint 70 生成了参考与验证 PDF，它支持 `@bottom-left` / `@bottom-right`。Typora 的 macOS 打印引擎可能不支持；见上面的页脚说明。
- **字体是静态实例。** 拉丁 OTF（不随仓库分发；见[拉丁字体](#拉丁字体)）是从 Anthropic 的变量网页字体生成的，字重 400 和 600，正文光学尺寸 16。字宽与字形与源一致，但不同的栅格化或断行器可能相差不到一个点，这正是上面那处断行差异的来源。中文字体是 Noto CJK 变量字体的静态实例（Noto Serif SC 450/550/500、Noto Sans SC 400/600），用 `pyftsubset` 子集化为 GB2312 加 CJK 标点，并以 WOFF2 存储。
- **正文没有编号标题。** 侧边栏大纲会自动为 H2 章节编号，但文章本身保持朴素的标题；文档内没有目录或正文编号。如果某篇文章需要，请在 Markdown 中添加。
- **demo 图表只是示意。** 它用于展示图、图注与全宽版式；其中的数值不是真实数据。

## 版权与署名

这是一个粉丝制作的主题，与 Anthropic 无关联，也未获其背书。Claude、Anthropic、Anthropic Serif、Anthropic Sans、Anthropic Mono 以及研究文章的设计均为 Anthropic 的财产。拉丁字体文件不在本仓库中：请在本地获取并仅供个人使用，不要重新分发。

中文伴随字体为 Noto Serif SC、Noto Sans SC 和 Noto Sans Mono CJK SC（SIL Open Font License，来自 Noto 项目），以及 LXGW WenKai（LXGW，SIL OFL 1.1）。LXGW WenKai 的保留名称附带一项额外许可，允许仅为网页字体分发而转换的 WOFF/WOFF2 子集——本主题正是这样分发它的。三份许可文件保存在 `anthropic-research-fonts/cjk/` 中，与子集放在一起。

演示文章和图表是原创的，仅用于展示主题的排版、图、代码、表格与脚注处理。

## 开源协议

本主题自有文件（CSS、演示文章、预览图与文档）以 [MIT 许可证](LICENSE) 发布。随附的中文 WOFF2 子集仍按上述 SIL Open Font License 授权；Anthropic 的拉丁字体不在本协议范围内，也不随本仓库分发。