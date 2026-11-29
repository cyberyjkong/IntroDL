\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{slides}[2026/08/09 Unified modern minimalist slide class]

% 选项透传给 beamer
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{beamer}}
\ProcessOptions\relax

\PassOptionsToPackage{dvipsnames,svgnames}{xcolor}
\LoadClass[aspectratio=43]{beamer}

% 中文及基础支持
\RequirePackage[UTF8]{ctex}
\RequirePackage{graphicx}
\RequirePackage{tikz}
\usetikzlibrary{calc}
\RequirePackage{amsmath, amsfonts, amssymb}
\RequirePackage{xparse}   
\RequirePackage{etoolbox} 

% ==========================================
% 自定义调色盘（现代冷感科技/学术配色）
% ==========================================
\definecolor{titlebg}{HTML}{081120}     % 封面/结尾底色（高级藏青黑）
\definecolor{titleglow}{HTML}{132644}   % 封面中心环境微光
\definecolor{slidebg}{HTML}{F2F3F5}     % 正文浅灰背景
\definecolor{slidetitle}{HTML}{1E40AF}  % 标题科技蓝
\definecolor{accentCyan}{HTML}{38BDF8}  % 高阶点缀色：冰青（四角角标、核心晶点）
\definecolor{borderDark}{HTML}{1E293B}  % 外层暗色边线
\definecolor{borderLight}{HTML}{334155} % 内层刻度细线
\definecolor{subtext}{HTML}{94A3B8}     % 弱化文字：浅冷灰（深色背景下的副标题/作者）
\definecolor{odpgray}{HTML}{475569}     % 辅助文字：深石板灰（浅色背景下的页码与图注）
\definecolor{imgborder}{HTML}{334155}   % 图片边框：高级深蓝炭灰

% ==========================================
% 主题与全局颜色设置
% ==========================================
\usetheme{default}
\setbeamertemplate{navigation symbols}{}

% 统一全局的页面左右边距
\setbeamersize{text margin left=0.8cm, text margin right=0.8cm}

\setbeamercolor{background canvas}{bg=slidebg}
\setbeamercolor{normal text}{fg=black}
\setbeamercolor{frametitle}{fg=slidetitle}
\setbeamercolor{structure}{fg=slidetitle}
\setbeamercolor{itemize item}{fg=accentCyan}
\setbeamercolor{itemize subitem}{fg=accentCyan}
\setbeamercolor{enumerate item}{fg=accentCyan}
\setbeamercolor{footline}{fg=odpgray}

% ==========================================
% 正文行距与列表（itemize / enumerate）间距优化
% ==========================================
% 1. 单个 item 内部及正文行距保持 16.3pt，保证多行公式与中文不拥挤
\AtBeginDocument{\linespread{1.2}\selectfont}

% 2. 列表项之间额外间距缩减为上一版的 30%（同时覆盖普通页面与 columns 双栏环境）
\def\@listi{%
    \leftmargin\leftmargini
    \topsep 5\p@ \@plus 1.5\p@ \@minus 1.5\p@
    \parsep 0.9\p@ \@plus 0.3\p@ \@minus 0.3\p@
    \itemsep 1.8\p@ \@plus 0.6\p@ \@minus 0.3\p@
}
\let\@listI\@listi

\def\@listii{%
    \leftmargin\leftmarginii
    \topsep 1.5\p@ \@plus 0.5\p@ \@minus 0.5\p@
    \parsep 0.6\p@ \@plus 0.3\p@ \@minus 0.3\p@
    \itemsep 1.2\p@ \@plus 0.4\p@ \@minus 0.3\p@
}

\def\@listiii{%
    \leftmargin\leftmarginiii
    \topsep 1.2\p@ \@plus 0.4\p@ \@minus 0.4\p@
    \parsep 0.5\p@ \@plus 0.2\p@ \@minus 0.2\p@
    \itemsep 1\p@ \@plus 0.3\p@ \@minus 0.2\p@
}

% ==========================================
% 页面元素排版 
% ==========================================
\setbeamertemplate{frametitle}{
    \vspace*{\dimexpr 0.5cm - 4pt\relax} 
    \begin{beamercolorbox}[wd=\paperwidth,leftskip=\dimexpr 0.8cm - 5pt\relax,rightskip=0.8cm]{frametitle}
        \usebeamerfont{frametitle}\textbf{\insertframetitle}
    \end{beamercolorbox}
    \par\nointerlineskip
    \vspace*{6pt} 
    \begin{beamercolorbox}[wd=\paperwidth]{}
        {\color{slidetitle}\rule{\paperwidth}{0.5pt}}
    \end{beamercolorbox}
}

\setbeamertemplate{footline}{
  \hbox{%
    \begin{beamercolorbox}[wd=\paperwidth,ht=2ex,dp=1.5ex,right,rightskip=3ex]{footline}%
      \footnotesize \insertframenumber{} / \inserttotalframenumber
    \end{beamercolorbox}%
  }%
  \vskip1ex%
}

% 抽取变量
\def\maintitle#1{\gdef\@maintitle{#1}}
\def\chaptertitle#1{\gdef\@chaptertitle{#1}}
\def\authorname#1{\gdef\@authorname{#1}}

% ==========================================
% 封面与封底共用的视觉模板
% ==========================================
\definecolor{slidesCoverDeep}{HTML}{05122B}
\definecolor{slidesCoverBlue}{HTML}{0B2960}
\definecolor{slidesCoverGlow}{HTML}{14469E}
\definecolor{slidesCoverYellow}{HTML}{FFE600}
\definecolor{slidesCoverInk}{HTML}{060A12}
\definecolor{slidesCoverIce}{HTML}{BAE6FD}

% 精致双层科技定位边框
\newcommand{\slides@drawcoverframe}{%
    \coordinate (swOuter) at ([xshift=.42cm,yshift=.42cm]current page.south west);
    \coordinate (neOuter) at ([xshift=-.42cm,yshift=-.42cm]current page.north east);
    \coordinate (nwOuter) at (swOuter |- neOuter);
    \coordinate (seOuter) at (neOuter |- swOuter);

    \coordinate (swInner) at ([xshift=.56cm,yshift=.56cm]current page.south west);
    \coordinate (neInner) at ([xshift=-.56cm,yshift=-.56cm]current page.north east);
    \coordinate (nwInner) at (swInner |- neInner);
    \coordinate (seInner) at (neInner |- swInner);

    % 1. 外层极细主框与内层建筑感双线
    \draw[accentCyan!42!slidesCoverBlue, line width=.45pt] (swOuter) rectangle (neOuter);
    \draw[accentCyan!24!slidesCoverBlue, line width=.35pt] (swInner) rectangle (neInner);

    % 2. 四角高亮 L 型精密角标 + 端点晶点
    \def\bracketLen{0.52cm}
    \draw[accentCyan, line width=1.35pt]
        ([xshift=\bracketLen]swOuter) -- (swOuter) -- ([yshift=\bracketLen]swOuter);
    \draw[accentCyan, line width=1.35pt]
        ([xshift=\bracketLen]nwOuter) -- (nwOuter) -- ([yshift=-\bracketLen]nwOuter);
    \draw[accentCyan, line width=1.35pt]
        ([xshift=-\bracketLen]seOuter) -- (seOuter) -- ([yshift=\bracketLen]seOuter);
    \draw[accentCyan, line width=1.35pt]
        ([xshift=-\bracketLen]neOuter) -- (neOuter) -- ([yshift=-\bracketLen]neOuter);

    \foreach \pt in {swOuter, nwOuter, seOuter, neOuter} {
        \fill[slidesCoverYellow] (\pt) circle (1.35pt);
    }
    \foreach \pt in {swInner, nwInner, seInner, neInner} {
        \fill[accentCyan!75] (\pt) circle (0.85pt);
    }

    % 3. 上下居中微刻度焦点装饰
    \coordinate (topMid) at ($(nwOuter)!0.5!(neOuter)$);
    \coordinate (botMid) at ($(swOuter)!0.5!(seOuter)$);
    \draw[accentCyan!80, line width=1.05pt]
        ([xshift=-.85cm]topMid) -- ([xshift=.85cm]topMid);
    \draw[accentCyan!80, line width=1.05pt]
        ([xshift=-.85cm]botMid) -- ([xshift=.85cm]botMid);
    \fill[accentCyan] (topMid) ++(0,1.6pt) -- ++(1.6pt,-1.6pt) -- ++(-1.6pt,-1.6pt) -- ++(-1.6pt,1.6pt) -- cycle;
    \fill[accentCyan] (botMid) ++(0,1.6pt) -- ++(1.6pt,-1.6pt) -- ++(-1.6pt,-1.6pt) -- ++(-1.6pt,1.6pt) -- cycle;

    % 4. 左右两侧中线卡尺短刻度
    \coordinate (leftMidO) at ($(swOuter)!0.5!(nwOuter)$);
    \coordinate (leftMidI) at ($(swInner)!0.5!(nwInner)$);
    \coordinate (rightMidO) at ($(seOuter)!0.5!(neOuter)$);
    \coordinate (rightMidI) at ($(seInner)!0.5!(neInner)$);
    \draw[accentCyan!65, line width=.6pt] (leftMidO) -- (leftMidI);
    \draw[accentCyan!65, line width=.6pt] (rightMidO) -- (rightMidI);
}

% 正中央全对称 5 层神经网络水印 (3 - 4 - 5 - 4 - 3)
\newcommand{\slides@drawcovernet}{%
    \begin{scope}[shift={(current page.center)}]
        % 水印透明度控制（已进一步调低，更细腻通透）
        \def\netLineOp{0.075}
        \def\netNodeOp{0.115}

        % 第1层(3节点) <-> 第2层(4节点)
        \foreach \yA in {-1.25, 0.00, 1.25} {
            \foreach \yB in {-1.65, -0.55, 0.55, 1.65} {
                \draw[slidesCoverIce, opacity=\netLineOp, line width=0.5pt] (-3.40, \yA) -- (-1.70, \yB);
            }
        }
        % 第2层(4节点) <-> 第3层(5节点)
        \foreach \yB in {-1.65, -0.55, 0.55, 1.65} {
            \foreach \yC in {-2.00, -1.00, 0.00, 1.00, 2.00} {
                \draw[accentCyan, opacity=\netLineOp, line width=0.5pt] (-1.70, \yB) -- (0.00, \yC);
            }
        }
        % 第3层(5节点) <-> 第4层(4节点)
        \foreach \yC in {-2.00, -1.00, 0.00, 1.00, 2.00} {
            \foreach \yD in {-1.65, -0.55, 0.55, 1.65} {
                \draw[accentCyan, opacity=\netLineOp, line width=0.5pt] (0.00, \yC) -- (1.70, \yD);
            }
        }
        % 第4层(4节点) <-> 第5层(3节点)
        \foreach \yD in {-1.65, -0.55, 0.55, 1.65} {
            \foreach \yE in {-1.25, 0.00, 1.25} {
                \draw[slidesCoverIce, opacity=\netLineOp, line width=0.5pt] (1.70, \yD) -- (3.40, \yE);
            }
        }

        % 两侧外层节点 (x = ±3.40, 各3个)
        \foreach \xOuter in {-3.40, 3.40} {
            \foreach \yA in {-1.25, 0.00, 1.25} {
                \fill[slidesCoverDeep, opacity=0.45] (\xOuter, \yA) circle (4.0pt);
                \filldraw[fill=accentCyan, fill opacity=0.05, draw=accentCyan, draw opacity=\netNodeOp, line width=0.85pt] (\xOuter, \yA) circle (4.0pt);
            }
        }

        % 两侧次外层节点 (x = ±1.70, 各4个)
        \foreach \xMid in {-1.70, 1.70} {
            \foreach \yB in {-1.65, -0.55, 0.55, 1.65} {
                \fill[slidesCoverDeep, opacity=0.45] (\xMid, \yB) circle (4.2pt);
                \filldraw[fill=accentCyan, fill opacity=0.08, draw=slidesCoverIce, draw opacity=\netNodeOp, line width=0.85pt] (\xMid, \yB) circle (4.2pt);
            }
        }

        % 正中轴核心层节点 (x = 0.00, 5个)
        \foreach \yC in {-2.00, -1.00, 0.00, 1.00, 2.00} {
            \fill[slidesCoverDeep, opacity=0.45] (0.00, \yC) circle (4.5pt);
            \filldraw[fill=accentCyan, fill opacity=0.11, draw=white, draw opacity=\netNodeOp, line width=0.9pt] (0.00, \yC) circle (4.5pt);
        }
    \end{scope}
}

\newsavebox{\slides@coverheadingbox}
\newcommand{\slides@coverheading}{%
    \parbox[c]{.84\paperwidth}{%
        \centering\sffamily\bfseries\fontsize{32pt}{39pt}\selectfont
        \slides@chapterlines\par
    }%
}

\newcommand{\slides@coverlayout}[1]{%
    % 在第一个中文冒号处分行，同时保留章名中的后续标点。
    \let\slides@chapterlines\@chaptertitle
    \patchcmd{\slides@chapterlines}{：}{\\[.35cm]}{}{}%
    \sbox{\slides@coverheadingbox}{\slides@coverheading}%
    \let\slides@fittedheading\slides@coverheading
    \ifdim\dimexpr\ht\slides@coverheadingbox+\dp\slides@coverheadingbox\relax>.32\paperheight
        \def\slides@fittedheading{\resizebox*{!}{.32\paperheight}{\slides@coverheading}}%
    \fi
    \begin{tikzpicture}[remember picture, overlay]
        % 渐变底色与中心环境微光
        \shade[top color=slidesCoverDeep, bottom color=slidesCoverBlue]
            (current page.south west) rectangle (current page.north east);
        \shade[inner color=slidesCoverGlow, outer color=slidesCoverDeep, opacity=0.45]
            (current page.center) circle (.46\paperwidth);

        % 正中央全对称 5 层神经网络水印（置于文字底层）
        \slides@drawcovernet

        % 精致科技双层边框
        \slides@drawcoverframe

        \begin{scope}[shift={(current page.south west)}, x=\paperwidth, y=\paperheight]
            \node[inner sep=0pt, align=center, text width=.78\paperwidth,
                text=slidesCoverIce, font=\sffamily\bfseries\fontsize{13pt}{17pt}\selectfont]
                at (.5,.77) {\@maintitle};

            \coordinate (cover title) at (.5,.51);
            \tikzset{cover headline/.style={inner sep=0pt}}
            \node[cover headline, text=slidesCoverInk]
                at ([xshift=.045cm,yshift=-.06cm]cover title) {\slides@fittedheading};
            \foreach \outlineAngle in {0,20,...,340} {
                \node[cover headline, text=slidesCoverInk]
                    at ([shift={(\outlineAngle:.055cm)}]cover title) {\slides@fittedheading};
            }
            \node[cover headline, text=slidesCoverYellow]
                at (cover title) {\slides@fittedheading};

            \node[inner sep=0pt, align=center, text width=.72\paperwidth,
                text=slidesCoverIce, font=\sffamily\fontsize{8.5pt}{12pt}\selectfont]
                at (.5,.22) {#1};
        \end{scope}
    \end{tikzpicture}%
}

\newcommand{\makecover}{
    \begin{frame}[plain,c]
        \slides@coverlayout{\@authorname}
    \end{frame}
}

\newcommand{\makebackcover}{
    \begin{frame}[plain,c]
        \slides@coverlayout{本章结束}
    \end{frame}
}

% ==========================================
% 底层图片带框组件 (0.3pt 细灰线，零内边距)
% ==========================================
\NewDocumentCommand{\boxedimage}{ O{} m }{%
    \begingroup
    \setlength{\fboxsep}{0pt}%
    \setlength{\fboxrule}{0.3pt}%
    {\color{imgborder}\fbox{\includegraphics[#1]{#2}}}%
    \endgroup
}

% ==========================================
% 幻灯片版式封装（基于横线下方实际可用区域严格限位）
% ==========================================

% 1. 纯文本页
\NewDocumentCommand{\textpage}{ m +O{} }{
    \begin{frame}[t]{#1}
        \notblank{#2}{\vspace{0.25cm}#2}{}
    \end{frame}
}

% 2. 左图右文版式（左图宽度 <= 横线下方矩形的一半，垂直居中）
\NewDocumentCommand{\leftimage}{ m m O{1} +O{} }{
    \begin{frame}[c]{#1}
        \begin{columns}[c, onlytextwidth]
            \begin{column}{0.48\textwidth}
                \centering
                \boxedimage[width=#3\linewidth,height=0.72\textheight,keepaspectratio]{#2}
            \end{column}
            \begin{column}{0.48\textwidth}
                \notblank{#4}{#4}{}
            \end{column}
        \end{columns}
    \end{frame}
}

% 3. 右图左文版式（右图宽度 <= 横线下方矩形的一半，垂直居中）
\NewDocumentCommand{\rightimage}{ m m O{1} +O{} }{
    \begin{frame}[c]{#1}
        \begin{columns}[c, onlytextwidth]
            \begin{column}{0.48\textwidth}
                \notblank{#4}{#4}{}
            \end{column}
            \begin{column}{0.48\textwidth}
                \centering
                \boxedimage[width=#3\linewidth,height=0.72\textheight,keepaspectratio]{#2}
            \end{column}
        \end{columns}
    \end{frame}
}

% 4. 上图下文版式（图片最多占横线下方空间的 60%，即 0.46\textheight）
\NewDocumentCommand{\topimage}{ m m O{0.85} +O{} }{
    \begin{frame}[t]{#1}
        \vspace{0.15cm}
        \begin{center}
            \boxedimage[width=#3\linewidth,height=0.46\textheight,keepaspectratio]{#2}
        \end{center}
        \notblank{#4}{\vspace{0.2cm}#4}{}
    \end{frame}
}

% 5. 下图上文版式（文字在上方，图片在下方且最多占横线下方空间的 60%）
\NewDocumentCommand{\downimage}{ m m O{0.85} +O{} }{
    \begin{frame}[t]{#1}
        \notblank{#4}{\vspace{0.15cm}#4\par}{}
        \vfill
        \begin{center}
            \boxedimage[width=#3\linewidth,height=0.46\textheight,keepaspectratio]{#2}
        \end{center}
        \vspace{0.1cm}
    \end{frame}
}
\let\bottomimage\downimage

% 6. 全幅居中大图版式（严格处于横线下方矩形区域的几何中心）
\NewDocumentCommand{\fullimage}{ m m O{0.95} +O{} }{
    \begin{frame}[c]{#1}
        \centering
        \boxedimage[width=#3\linewidth,height=0.74\textheight,keepaspectratio]{#2}
        \notblank{#4}{\par\vspace{0.2cm}{\footnotesize\color{odpgray}#4}}{}
    \end{frame}
}

\endinput