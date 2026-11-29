# 深度学习入门教程

*Introduction to Deep Learning* · **偷书的孔乙己** 著

这是一份持续更新的中文深度学习讲义。全书从神经元和多层感知机讲起，沿着反向传播、卷积网络和序列建模，一直讲到 Transformer、BERT 与 GPT。讲义结合结构图、公式推导和计算示例，解释数据在模型里如何流动、梯度如何计算，以及结构设计如何影响训练和推理。

**[阅读讲义 PDF](latex/main.pdf)** · [浏览章节源码](latex/chapters/) · [查看 PDF 矢量图](#pdf-矢量图展示)

## LaTeX讲义

### 全书结构

当前讲义共 **4 篇、21 章**。第一次学习深度学习，可以从前两章读起，结合图示手算一次前向传播与反向传播。公式推导会用到矩阵乘法、偏导数、链式法则和条件概率等基础知识。配套课件可从[《相关说明》](latex/slides/part_01/p1_ch00.pdf)和[《多层感知机》](latex/slides/part_01/p1_ch01.pdf)开始看。

#### 第一篇 神经网络入门

| 章节 | 主要内容 |
| --- | --- |
| [第 1 章 多层感知机](latex/chapters/part_01/p1_ch01.tex) | 从神经元、感知机和异或问题出发，介绍多层网络与前向计算的矩阵表示。 |
| [第 2 章 反向传播算法](latex/chapters/part_01/p1_ch02.tex) | 损失函数、激活函数、链式法则、梯度下降、计算图与自动微分。 |
| [第 3 章 神经网络优化算法](latex/chapters/part_01/p1_ch03.tex) | 学习率、批量策略、动量法，以及 AdaGrad、RMSProp 和 Adam 等优化方法。 |
| [第 4 章 神经网络训练与泛化](latex/chapters/part_01/p1_ch04.tex) | 梯度消失与爆炸、批量归一化、过拟合、正则化和 Dropout。 |

#### 第二篇 卷积神经网络

| 章节 | 主要内容 |
| --- | --- |
| [第 5 章 卷积神经网络](latex/chapters/part_02/p2_ch01.tex) | 卷积、填充、池化与全连接分类，通过 LeNet-5 串联各组件。 |
| [第 6 章 卷积网络的训练](latex/chapters/part_02/p2_ch02.tex) | 分类损失，以及梯度如何经过卷积层和池化层传回。 |
| [第 7 章 深层卷积网络](latex/chapters/part_02/p2_ch03.tex) | AlexNet、VGG 与 GoogLeNet 的结构及其设计思路。 |
| [第 8 章 残差连接与密集连接](latex/chapters/part_02/p2_ch04.tex) | 深层网络的退化问题，及 ResNet 和 DenseNet 如何连接不同层。 |
| [第 9 章 卷积结构的改进](latex/chapters/part_02/p2_ch05.tex) | 分组卷积、深度可分离卷积、空洞卷积与 Squeeze-and-Excitation。 |
| [第 10 章 语义分割](latex/chapters/part_02/p2_ch06.tex) | 全卷积网络、U-Net、ASPP 与 DeepLab，理解像素级预测。 |

#### 第三篇 自然语言处理

| 章节 | 主要内容 |
| --- | --- |
| [第 11 章 文本分词](latex/chapters/part_03/p3_ch01.tex) | 词、字符与子词的表示粒度，以及 BPE 和 WordPiece 的分词过程。 |
| [第 12 章 文本的向量表示](latex/chapters/part_03/p3_ch02.tex) | One-Hot 编码、词嵌入、Word2Vec、CBOW 与 Skip-gram。 |
| [第 13 章 循环神经网络](latex/chapters/part_03/p3_ch03.tex) | RNN 的状态更新、序列输入输出形式、反向传播和长期依赖问题。 |
| [第 14 章 LSTM 和 GRU](latex/chapters/part_03/p3_ch04.tex) | 门控机制如何控制信息的保留、写入与输出。 |
| [第 15 章 Seq2Seq](latex/chapters/part_03/p3_ch05.tex) | 编码器、解码器、序列生成的训练过程与固定长度上下文的局限。 |
| [第 16 章 注意力机制](latex/chapters/part_03/p3_ch06.tex) | 加性注意力、点积注意力、查询键值表示与自注意力。 |

#### 第四篇 Transformer

| 章节 | 主要内容 |
| --- | --- |
| [第 17 章 Transformer Encoder](latex/chapters/part_04/p4_ch01.tex) | 位置编码、多头自注意力、残差连接、归一化与前馈网络。 |
| [第 18 章 Transformer Decoder](latex/chapters/part_04/p4_ch02.tex) | 掩码自注意力、交叉注意力，以及解码器在训练和推理中的计算流程。 |
| [第 19 章 BERT](latex/chapters/part_04/p4_ch03.tex) | BERT 的编码器结构、掩码语言模型（MLM）、下一句预测（NSP）和下游微调。 |
| [第 20 章 自回归语言模型](latex/chapters/part_04/p4_ch04.tex) | 从概率分解和 N-gram 开始，过渡到前馈与循环神经网络语言模型。 |
| [第 21 章 GPT 架构设计](latex/chapters/part_04/p4_ch05.tex) | Decoder-Only 架构的输入、网络层和输出，以及 GPT-1 到 GPT-3 的结构演进。 |

后续计划补充 GPT 预训练、Transformer 架构改进、文本生成与推理加速、指令微调、模型对齐与评估。ViT、GAN 和扩散模型等专题将视写作进度补充。

### LaTeX 项目结构

```text
latex/
├── main.tex                 # 整本讲义的编译入口
├── main.pdf                 # 已生成的讲义 PDF
├── template.cls             # 讲义文档类，统一版式、页眉页脚和图表样式
├── .vscode/
│   └── settings.json        # LaTeX Workshop 的 XeLaTeX 编译配方
├── chapters/
│   ├── front_cover.tex      # 封面与关于本书
│   ├── preface.tex          # 前言
│   ├── part_01/             # 神经网络入门
│   ├── part_02/             # 卷积神经网络
│   ├── part_03/             # 自然语言处理
│   ├── part_04/             # Transformer
│   └── back_cover.tex       # 延伸阅读与封底
├── figures/                 # 按篇和章节组织的图件 PDF、绘图源码及部分 Notebook
│   ├── part_01/ … part_04/
│   ├── llm/                 # 大语言模型架构图
│   ├── front_cover/         # 封面用图
│   └── back_cover/          # 赞赏二维码
├── slides/                  # 配套课件的 LaTeX 源码及 PDF
└── temp/                    # 编译日志、目录和交叉引用等辅助文件
```

[`main.tex`](latex/main.tex) 通过 LaTeX 的 `\part` 和 `\include` 组织各篇与章节，并生成目录。各篇在 `chapters/part_XX/` 下分开存放。例如，`p2_ch03.tex` 是第二篇的第 3 个源文件，对应全书第 7 章。对应的图件通常位于 `figures/part_02/p2_ch03/`。全书的字号、版芯、配色和自定义环境集中定义在 [`template.cls`](latex/template.cls)。

### 本地编译与预览

#### 使用 VS Code 和 LaTeX Workshop

1. 安装 TeX Live，macOS 可使用 MacTeX。项目使用 **XeLaTeX** 排版中文，主文件启用了 `fontset=fandol`。选择精简安装时，请确认包含 `latexmk`、XeLaTeX、`ctex` 和 Fandol 字体，以及 TikZ、PGFPlots 和 `tcolorbox` 等宏包。
2. 在 VS Code 安装 **LaTeX Workshop**（扩展 ID 为 `James-Yu.latex-workshop`）。打开一个新终端，分别运行 `latexmk -v` 和 `xelatex --version`，确认两个命令都能输出版本信息。如果找不到命令，将 TeX 发行版的可执行文件目录加入 `PATH`，然后重启 VS Code。
3. 用 VS Code 的 **文件 → 打开文件夹** 直接打开仓库里的 **`latex/`**。这样才能加载项目自带的 [`.vscode/settings.json`](latex/.vscode/settings.json)。在仓库根目录也可以运行 `code latex`。
4. 打开 [`main.tex`](latex/main.tex)，从命令面板运行 **LaTeX Workshop: Build with recipe**，选择 **XeLaTeX (编译中文首选)**。首次使用时若缺少 `temp/chapters/` 下的目录，先执行下方的目录创建命令，再返回 VS Code 构建。
5. 编译成功后，在命令面板运行 **LaTeX Workshop: View LaTeX PDF file in VSCode tab**，即可在编辑器内查看 `main.pdf`。在源码中运行 **LaTeX Workshop: SyncTeX from cursor** 可以跳到 PDF 对应位置。在内置 PDF 预览中按住 `Ctrl` 点击图文，可以跳回对应源码。

编辑章节时，文件开头的 `% !TEX root = ../../main.tex` 会指向整本讲义的入口。配方由 `latexmk` 调用 XeLaTeX，并在目录或交叉引用需要更新时自动重跑。讲义 PDF 和 `main.synctex.gz` 生成在 `main.tex` 旁边，`.log`、`.aux`、`.toc` 等文件写到 `temp/`。独立图件的辅助文件按项目相对路径写入 `temp/` 下的对应子目录。扩展命令和设置详见 [LaTeX Workshop 编译文档](https://github.com/James-Yu/LaTeX-Workshop/wiki/Compile)与[预览文档](https://github.com/James-Yu/LaTeX-Workshop/wiki/View)。

#### 使用命令行

从仓库根目录进入 `latex/`。首次编译先建好章节辅助目录，之后可以直接运行最后一条命令。

**Windows PowerShell**

```powershell
cd latex
New-Item -ItemType Directory -Force -Path 'temp/chapters/part_01', 'temp/chapters/part_02', 'temp/chapters/part_03', 'temp/chapters/part_04' | Out-Null
latexmk -xelatex -synctex=1 -interaction=nonstopmode -file-line-error -emulate-aux-dir -auxdir=temp -outdir=. main.tex
```

**macOS 或 Linux**

```bash
cd latex
mkdir -p temp/chapters/part_01 temp/chapters/part_02 temp/chapters/part_03 temp/chapters/part_04
latexmk -xelatex -synctex=1 -interaction=nonstopmode -file-line-error -emulate-aux-dir -auxdir=temp -outdir=. main.tex
```

| 遇到的问题 | 检查方法 |
| --- | --- |
| 找不到编译配方，或使用了 pdfLaTeX | 确认 VS Code 打开的是 `latex/`，然后在 **Build with recipe** 中选用项目的 XeLaTeX 配方。 |
| 找不到 `template.cls` 或正文引用的图件 | 确认是在 `latex/` 目录编译 `main.tex`，并保留 `chapters/` 和 `figures/` 的目录结构。 |
| 出现 `I can't write on file`，路径指向章节 `.aux` | 补齐 `temp/chapters/part_01/` 至 `part_04/`，检查目录可写后重新构建。 |
| 找不到 `.sty` 文件，或报中文字体错误 | 用 TeX 发行版的包管理器安装缺失的宏包，检查 XeLaTeX 与 Fandol 字体是否已安装。详细报错可在 VS Code 的 LaTeX Workshop 输出面板或 `temp/main.log` 中查看。 |

### PDF 矢量图展示

讲义正文的**模型结构图、计算流程图和函数曲线均以矢量 PDF 插入**。放大 PDF 时，线条、曲线和图中文字仍然清晰，适合逐层查看复杂模型。许多插图由 TikZ 或 PGFPlots 绘制，也有部分曲线和曲面由绘图 Notebook 导出。

| 篇章 | 矢量 PDF 原图 |
| --- | --- |
| 神经网络入门 | [带激活函数的多层感知机](latex/figures/part_01/p1_ch01/mlp_with_activation.pdf) · [前向传播与反向传播](latex/figures/part_01/p1_ch02/forward_back_propagation.pdf) |
| 卷积神经网络 | [LeNet-5](latex/figures/part_02/p2_ch01/lenet.pdf) · [ResNet](latex/figures/part_02/p2_ch04/resnet.pdf) · [U-Net](latex/figures/part_02/p2_ch06/unet.pdf) |
| 自然语言处理 | [LSTM 单元](latex/figures/part_03/p3_ch04/lstm_cell.pdf) · [自注意力计算](latex/figures/part_03/p3_ch06/self_attention.pdf) |
| Transformer | [Transformer 整体结构](latex/figures/part_04/p4_ch01/transformer.pdf) · [BERT](latex/figures/part_04/p4_ch03/bert.pdf) · [讲义中的 GPT-1](latex/figures/part_04/p4_ch05/gpt1.pdf) |

下方使用仓库已有的 PNG 缩略图展示四张大语言模型架构图。点击缩略图即可打开对应的矢量 PDF，更多图件见[大语言模型架构图目录](latex/figures/llm/)。

<table>
  <tr>
    <th align="center">GPT-1</th>
    <th align="center">GPT-3</th>
  </tr>
  <tr>
    <td align="center"><a href="latex/figures/llm/gpt1.pdf"><img src="latex/figures/llm/png/2018_gpt1.png" width="340" alt="GPT-1 架构图，点击查看矢量 PDF" /></a></td>
    <td align="center"><a href="latex/figures/llm/gpt3.pdf"><img src="latex/figures/llm/png/2020_gpt3.png" width="340" alt="GPT-3 架构图，点击查看矢量 PDF" /></a></td>
  </tr>
  <tr>
    <th align="center">LLaMA 2 70B</th>
    <th align="center">DeepSeek-V3</th>
  </tr>
  <tr>
    <td align="center"><a href="latex/figures/llm/llama2_70b.pdf"><img src="latex/figures/llm/png/2023_llama2_70b.png" width="340" alt="LLaMA 2 70B 架构图，点击查看矢量 PDF" /></a></td>
    <td align="center"><a href="latex/figures/llm/deepseek_v3.pdf"><img src="latex/figures/llm/png/2024_deepseek_v3.png" width="340" alt="DeepSeek-V3 架构图，点击查看矢量 PDF" /></a></td>
  </tr>
</table>

**单独编译一张图**时，可以打开带有 `standalone` 文档类的绘图源码，例如 [`residual_block.tex`](latex/figures/part_02/p2_ch04/residual_block.tex)，在 LaTeX Workshop 中选择同一个 XeLaTeX 配方。生成的 `residual_block.pdf` 会留在绘图源码旁边。命令行也可以进入该图所在目录执行 `latexmk -xelatex residual_block.tex`。正文在编译时直接引用已经生成的图件 PDF，所以修改绘图源码后要先重新生成图件，再构建讲义。

## 代码实现

配套实操代码将在后续更新，计划在讲义写完后统一整理模型实现和训练示例。发布后会在这里补充代码入口、依赖安装与运行方式。

## 其他账号

| 平台 | 账号与主页 |
| --- | --- |
| B 站（哔哩哔哩） | 账号与主页链接待补充 |
| 抖音 | 账号与主页链接待补充 |
| 小红书 | **偷书的孔乙己**，新稿会优先在这里发布 |

欢迎在 [GitHub Issues](https://github.com/cyberyjkong/IntroDL/issues) 反馈勘误。附上讲义版本、章节名和对应的页码、公式编号或图号，会更容易定位问题。

## 支持与赞赏

如果这份讲义帮助你理解了某个概念或推导，欢迎把仓库分享给正在学习深度学习的朋友。也可以通过微信或支付宝赞赏，支持后续的讲义撰写、插图绘制和配套代码整理。感谢阅读和支持！

<table>
  <tr>
    <th>微信赞赏</th>
    <th>支付宝赞赏</th>
  </tr>
  <tr>
    <td align="center"><img src="latex/figures/back_cover/wechat_pay.png" width="180" alt="微信赞赏二维码" /></td>
    <td align="center"><img src="latex/figures/back_cover/ali_pay.png" width="180" alt="支付宝赞赏二维码" /></td>
  </tr>
</table>

## 版权与使用声明

本讲义及配套图件仅供个人学习与学术交流。未经作者许可，请勿用于商业用途。

书中原创文字及插图的版权归作者 **偷书的孔乙己** 所有。引用时请注明书名《深度学习入门教程》、作者和仓库出处，并保留图件中的作者水印。
