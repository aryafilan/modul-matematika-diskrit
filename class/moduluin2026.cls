\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{class/moduluin2026}[2026/08/09 v1.2.0 Desain Modul UIN 2026]

\LoadClass[a4paper,11pt,openany]{report}

\RequirePackage[
  top=3.1cm,
  bottom=2.7cm,
  left=1.7cm,
  right=1.7cm,
  headheight=46pt,
  headsep=14pt,
  footskip=1.2cm
]{geometry}

\RequirePackage{iftex}
% Simpan lokasi class agar aset tetap ditemukan ketika sebuah file di
% `chapters/` dikompilasi secara mandiri.
\makeatletter
\edef\moduluinfontpath{\@currpath../assets/fonts/}
\makeatother
\ifPDFTeX
  \RequirePackage[utf8]{inputenc}
  \RequirePackage[T1]{fontenc}
  \RequirePackage[indonesian]{babel}
  \RequirePackage{lmodern}
  \newcommand{\poppinsfont}{\sffamily}
\else
  \RequirePackage[indonesian]{babel}
  \RequirePackage{fontspec}
  \defaultfontfeatures{Ligatures=TeX}
  \setmainfont{HankenGrotesk}[
    Path={\moduluinfontpath},
    Extension=.ttf,
    UprightFont=*-Regular,
    BoldFont=*-Bold,
    ItalicFont=*-Italic,
    BoldItalicFont=*-BoldItalic
  ]
  \setsansfont{HankenGrotesk}[
    Path={\moduluinfontpath},
    Extension=.ttf,
    UprightFont=*-Regular,
    BoldFont=*-Bold,
    ItalicFont=*-Italic,
    BoldItalicFont=*-BoldItalic
  ]
  \setmonofont{Consolas}
  \newfontfamily\poppinsfont{Poppins}[
    Path={\moduluinfontpath},
    Extension=.ttf,
    UprightFont=*-Regular,
    BoldFont=*-Bold,
    ItalicFont=*-Italic,
    BoldItalicFont=*-BoldItalic
  ]
\fi

\RequirePackage{amsmath}
\ifPDFTeX
  \RequirePackage{amssymb}
  \setmathfont{Latin Modern Math}
\else
  \RequirePackage{unicode-math}
  \setmathfont{Latin Modern Math}[Scale=1.12]
  \setmathfont{Cambria Math}[range=\mathbb, Scale=1.12]
\fi

\RequirePackage{graphicx}
\RequirePackage[table]{xcolor}
\RequirePackage{tikz}
\usetikzlibrary{calc,shapes.geometric,positioning}
\RequirePackage{enumitem}
\RequirePackage{fontawesome5}
\RequirePackage{parskip}
\RequirePackage{xparse}
\RequirePackage{etoolbox}
\RequirePackage[explicit]{titlesec}
\RequirePackage{needspace}
\RequirePackage{fancyhdr}
\RequirePackage{lastpage}
% Modul memakai box berjudul dan box yang dapat berlanjut antarhalaman, tanpa
% membutuhkan library listing, externalization, atau poster dari opsi `most`.
\RequirePackage[skins,breakable]{tcolorbox}
\RequirePackage{longtable,booktabs,tabularx,array}
\RequirePackage{setspace}
\RequirePackage{caption}
\RequirePackage{csquotes}
\RequirePackage{xurl}
\RequirePackage{hyperref}
\setstretch{1.15}

% Palet modern yang diturunkan dari Modul Pelatihan terbaru.
\definecolor{mbNavy}{HTML}{153A5B}
\definecolor{mbDarkBlue}{HTML}{0B2D4D}
\definecolor{mbGold}{HTML}{D4AF37}
\definecolor{mbSky}{HTML}{EAF4FF}
\definecolor{mbBlue}{HTML}{1565C0}
\definecolor{mbBlueLight}{HTML}{E3F2FD}
\definecolor{mbGreen}{HTML}{2E7D32}
\definecolor{mbGreenLight}{HTML}{E8F5E9}
\definecolor{mbRed}{HTML}{C62828}
\definecolor{mbRedLight}{HTML}{FFEBEE}
\definecolor{mbOrange}{HTML}{EF6C00}
\definecolor{mbOrangeLight}{HTML}{FFF3E0}
\definecolor{mbPurple}{HTML}{6A1B9A}
\definecolor{mbPurpleLight}{HTML}{F3E5F5}
\definecolor{mbTeal}{HTML}{00897B}
\definecolor{mbTealLight}{HTML}{E0F2F1}
\definecolor{mbGray}{HTML}{607D8B}
\definecolor{mbGrayLight}{HTML}{ECEFF1}
\definecolor{mbFooterGray}{HTML}{D9DEE3}
\definecolor{mbFooterText}{HTML}{455A64}
\definecolor{mbText}{HTML}{202124}
\AtBeginDocument{\color{mbText}}

\newif\ifmbfrontmatter
\mbfrontmatterfalse

% Metadata modul.
\makeatletter
\newcommand{\mb@title}{}
\newcommand{\mb@session}{}
\newcommand{\mb@topic}{}
\newcommand{\mb@institution}{}
\newcommand{\mb@author}{}
\newcommand{\mb@year}{2026}
\newcommand{\mb@logo}{assets/branding/logouin.png}
\newcommand{\mb@weekcover}{assets/cover/cover-diago.pdf}
\newcommand{\mb@footertext}{}

\NewDocumentCommand{\judulmodul}{m}{\renewcommand{\mb@title}{#1}}
\NewDocumentCommand{\sesi}{m}{\renewcommand{\mb@session}{#1}}
\NewDocumentCommand{\topik}{m}{\renewcommand{\mb@topic}{#1}}
\NewDocumentCommand{\institusi}{m}{\renewcommand{\mb@institution}{#1}}
\NewDocumentCommand{\penulis}{m}{\renewcommand{\mb@author}{#1}}
\NewDocumentCommand{\tahun}{m}{\renewcommand{\mb@year}{#1}}
\NewDocumentCommand{\logomodul}{m}{\renewcommand{\mb@logo}{#1}}
\NewDocumentCommand{\coverpekanasset}{m}{\renewcommand{\mb@weekcover}{#1}}
\NewDocumentCommand{\footerteks}{m}{\renewcommand{\mb@footertext}{#1}}

% Daftar isi lokal per pekan.
% Entri section dan subsection disimpan di berkas aux, terpisah menurut
% urutan pemanggilan \modul. Dengan cara ini, daftar isi lokal tidak perlu
% mengubah metadata header dan tidak menampilkan entri part milik pekan.
\newcounter{mbmodule}
% Penomoran kotak pedagogis dimulai kembali pada setiap modul, bukan section.
% \refstepcounter memungkinkan \label di dalam kotak dirujuk dengan \ref.
\newcounter{mbdefinition}[mbmodule]
\newcounter{mbtheorem}[mbmodule]
\newcounter{mbexample}[mbmodule]
\renewcommand{\thembdefinition}{\arabic{mbdefinition}}
\renewcommand{\thembtheorem}{\arabic{mbtheorem}}
\renewcommand{\thembexample}{\arabic{mbexample}}
\newif\ifmb@capturetoc
\mb@capturetocfalse

\newcommand{\mb@localtocentry}[5]{%
  \ifcsundef{mb@toc@#1}{\csgdef{mb@toc@#1}{}}{}%
  \csgappto{mb@toc@#1}{\mb@localtocline{#2}{#3}{#4}{#5}}%
}

\newcommand{\mb@localtocline}[4]{%
  \csname l@#1\endcsname
    {\hyperlink{#4}{#2}}%
    {\hyperlink{#4}{#3}}%
}

\newcommand{\mb@writelocaltoc}[2]{%
  \protected@write\@auxout{}{%
    \string\mb@localtocentry
      {\arabic{mbmodule}}{#1}{#2}{\thepage}{\@currentHref}}%
}

\let\mb@originaladdcontentsline\addcontentsline
\renewcommand{\addcontentsline}[3]{%
  \mb@originaladdcontentsline{#1}{#2}{#3}%
  \ifmb@capturetoc
    \ifstrequal{#1}{toc}{%
      \ifstrequal{#2}{section}{%
        \mb@writelocaltoc{#2}{#3}%
      }{%
        \ifstrequal{#2}{subsection}{\mb@writelocaltoc{#2}{#3}}{}%
      }%
    }{}%
  \fi
}

% Pembuka modul tanpa judul visual pada halaman.
% Informasi modul tampil di header dan sebagai level tertinggi pada daftar isi.
\NewDocumentCommand{\modul}{m m}{%
  \clearpage
  \stepcounter{mbmodule}%
  \sesi{#1}%
  \topik{#2}%
  \setcounter{section}{0}%
  \phantomsection
  \addcontentsline{toc}{part}{#1: #2}%
  \mb@capturetoctrue
}

% Halaman pembuka setiap pekan. Desainnya menyalin sampul utama: aset latar,
% logo, tata letak judul, dan footer tetap sama. Empat argumen pertama adalah
% penanda pekan, judul, subjudul naratif, dan ringkasan; isi environment adalah
% peta bahasan yang ditempatkan pada ruang bawah sampul.
\NewDocumentEnvironment{coverpekan}{m m m m +b}{%
  \begin{titlepage}
    \thispagestyle{empty}
    \begin{tikzpicture}[remember picture,overlay]
      \node[inner sep=0pt] at (current page.center)
        {\includegraphics[width=\paperwidth,height=\paperheight]{\mb@weekcover}};
      \fill[mbDarkBlue] (current page.south west)
        rectangle ($(current page.south east)+(0,1.05cm)$);
      \node[anchor=north east,inner sep=0pt]
        at ($(current page.north east)+(-1cm,-1cm)$)
        {\includegraphics[height=2cm]{\mb@logo}};
      \node[anchor=west,text=mbDarkBlue,
        font=\poppinsfont\bfseries\fontsize{12}{10}\selectfont]
        at ($(current page.north west)+(2.25cm,-2.75cm)$)
        {\MakeUppercase{Modul \mb@title: #1}};
      \node[anchor=west,align=left,text=mbDarkBlue,text width=15cm,
        font=\poppinsfont\bfseries\fontsize{32}{35}\selectfont]
        at ($(current page.north west)+(2.25cm,-7.15cm)$)
        {\MakeUppercase{#2}};
      \node[anchor=west,fill=mbDarkBlue,text=white,rounded corners=4pt,
        inner xsep=9pt,inner ysep=4.5pt,
        font=\poppinsfont\bfseries\fontsize{13}{14}\selectfont]
        at ($(current page.north west)+(2.25cm,-9.05cm)$)
        {#3};
      \node[anchor=west,align=left,text=black!68,text width=13.5cm,
        font=\poppinsfont\fontsize{9.2}{12.5}\selectfont]
        at ($(current page.north west)+(2.25cm,-10.55cm)$)
        {\textbf{Ringkasan.}~#4};
      \node[anchor=west,inner sep=0pt]
        at ($(current page.north west)+(2.25cm,-14.15cm)$)
        {\begin{minipage}{13.5cm}
          \poppinsfont\fontsize{10.2}{13}\selectfont\raggedright
          \textcolor{mbDarkBlue}{\textbf{Peta Bahasan}}\par\smallskip
          #5
        \end{minipage}};
      \node[anchor=south east,align=right,text=white,text width=12cm,
        font=\poppinsfont\fontsize{8.5}{10}\selectfont]
        at ($(current page.south east)+(-2.55cm,.25cm)$)
        {\mb@institution\\\mb@author};
      \draw[white,line width=0.7pt]
        ($(current page.south east)+(-2.25cm,.25cm)$) --
        ($(current page.south east)+(-2.25cm,1.2cm)$);
      \node[anchor=south east,text=white,
        font=\poppinsfont\bfseries\fontsize{15}{19}\selectfont]
        at ($(current page.south east)+(-.5cm,.45cm)$) {\mb@year};
    \end{tikzpicture}
  \end{titlepage}
}{}

\newcommand{\mbLogo}{%
  \IfFileExists{\mb@logo}{\includegraphics[height=1.15cm]{\mb@logo}}{%
    \tikz\node[draw=mbGold,rounded corners=2pt,text=mbGold,inner sep=4pt,
      font=\sffamily\bfseries\scriptsize]{LOGO};%
  }%
}

% Header dan footer penuh pada setiap halaman isi.
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0pt}
\renewcommand{\footrulewidth}{0pt}

\newcommand{\mbHeaderBar}{%
  \begin{tikzpicture}[remember picture,overlay]
    \fill[mbDarkBlue] (current page.north west)
      rectangle ([yshift=-1.35cm]current page.north east);
    \draw[mbGold,line width=1.1pt]
      ([yshift=-1.35cm]current page.north west) --
      ([yshift=-1.35cm]current page.north east);
    \node[anchor=west,align=left,text=white,font=\sffamily\bfseries\small]
      at ([xshift=1.70cm,yshift=-0.48cm]current page.north west)
      {\mb@title};
    \node[anchor=west,align=left,text=white,font=\sffamily\scriptsize]
      at ([xshift=1.70cm,yshift=-0.90cm]current page.north west)
      {\mb@session\;--\;\mb@topic};
    \node[anchor=east]
      at ([xshift=-1.70cm,yshift=-0.68cm]current page.north east)
      {\mbLogo};
  \end{tikzpicture}%
}

\newcommand{\mbFooterBar}{%
  \begin{tikzpicture}[remember picture,overlay]
    \fill[mbFooterGray] (current page.south west)
      rectangle ([yshift=0.82cm]current page.south east);
    \node[anchor=center,align=center,text=mbFooterText,
      font=\sffamily\bfseries\scriptsize]
      at ([yshift=0.42cm]current page.south) {\mb@footertext};
    \node[anchor=east,text=mbFooterText,font=\sffamily\scriptsize]
      at ([xshift=-1.70cm,yshift=0.42cm]current page.south east)
      {\ifmbfrontmatter\thepage\else\thepage/\pageref{LastPage}\fi};
  \end{tikzpicture}%
}

\fancyhead[C]{\mbHeaderBar}
\fancyfoot[C]{\mbFooterBar}
\fancypagestyle{plain}{%
  \fancyhf{}
  \renewcommand{\headrulewidth}{0pt}
  \renewcommand{\footrulewidth}{0pt}
  \fancyhead[C]{\mbHeaderBar}
  \fancyfoot[C]{\mbFooterBar}
}

\makeatother

% Struktur halaman depan, isi, dan penutup.
\newcommand{\modulfrontmatter}{%
  \clearpage\mbfrontmattertrue\pagenumbering{roman}\setcounter{page}{1}%
}
\newcommand{\modulmainmatter}{%
  \clearpage\mbfrontmatterfalse\pagenumbering{arabic}\setcounter{page}{1}%
}
\newcommand{\modulbackmatter}{\clearpage}

\NewDocumentCommand{\frontmattertitle}{m}{%
  \clearpage
  \section*{#1}
  \addcontentsline{toc}{chapter}{#1}
}

\NewDocumentCommand{\modulechapter}{m m}{%
  \clearpage
  \sesi{}
  \topik{#2}
  \refstepcounter{chapter}
  \setcounter{section}{0}
  \addcontentsline{toc}{chapter}{#2}
  \markboth{#2}{#2}
  \thispagestyle{fancy}
  \noindent\begin{tikzpicture}
    \node[anchor=west,align=left,text=mbDarkBlue,text width=.98\textwidth,
      font=\poppinsfont\bfseries\Large]
      (topic) at (0,0) {#2};
    \draw[mbGold,line width=2pt]
      ([yshift=-8pt]topic.south west) -- ++(.995\textwidth,0);
  \end{tikzpicture}
  \par\vspace{8mm}
}

\renewcommand{\thesection}{\arabic{section}}

\titleformat{\section}
  {\Large\bfseries\poppinsfont\color{mbNavy}}
  {}
  {0pt}
  {\tikz[baseline=(num.base)]{%
      \node[fill=mbNavy,text=white,rounded corners=3pt,
        inner xsep=7pt,inner ysep=5pt,font=\bfseries\poppinsfont]
        (num) {\thesection};
      \draw[mbGold,line width=2pt,overlay]
        ([yshift=-2pt]num.south west) -- ++(\textwidth,0);%
    }\hspace{0.75em}#1}
\titlespacing*{\section}{0pt}{7mm}{5mm}

\titleformat{\subsection}
  {\large\bfseries\poppinsfont\color{mbNavy}}
  {\thesubsection}{0.7em}{#1}
\titlespacing*{\subsection}{0pt}{5mm}{2mm}

% Jangan biarkan heading menjadi baris terakhir halaman. Bila ruang tidak
% cukup untuk judul dan isi pembuka, heading dipindahkan bersama isinya.
\pretocmd{\section}{\Needspace{8\baselineskip}}{}{}
\pretocmd{\subsection}{\Needspace{5\baselineskip}}{}{}

\setlist{topsep=2pt,itemsep=0pt,parsep=0pt,partopsep=0pt}
\setlist[itemize]{leftmargin=1.6em,label=\textcolor{mbGold}{\faChevronRight}}
\setlist[enumerate]{leftmargin=1.7em}
\setcounter{tocdepth}{2}
\setcounter{secnumdepth}{2}

\tcbset{
  mbbox/.style={
    enhanced,breakable,arc=2mm,boxrule=0.8pt,
    left=8pt,right=8pt,top=15pt,bottom=7pt,
    before skip=4mm,after skip=4mm,
    fonttitle=\poppinsfont\bfseries,coltitle=white,
    attach boxed title to top left={xshift=4mm,yshift=-3mm},
    before upper={\setlength{\parskip}{6pt}\setlength{\parindent}{0pt}},
    boxed title style={enhanced,rounded corners,arc=1.5mm,boxrule=0pt,
      top=2pt,bottom=2pt,left=7pt,right=7pt}
  }
}

\NewDocumentEnvironment{capaian}{o}{%
  \IfNoValueTF{#1}
    {\begin{tcolorbox}[mbbox,colframe=mbPurple,colback=mbPurpleLight,
      colbacktitle=mbPurple,title={Capaian Pembelajaran}]}
    {\begin{tcolorbox}[mbbox,colframe=mbPurple,colback=mbPurpleLight,
      colbacktitle=mbPurple,title={#1}]}}
  {\end{tcolorbox}}

\NewDocumentEnvironment{materipendukung}{o}{%
  \IfNoValueTF{#1}
    {\begin{tcolorbox}[mbbox,colframe=mbBlue,colback=mbBlueLight,
      colbacktitle=mbBlue,title={Materi Pendukung}]}
    {\begin{tcolorbox}[mbbox,colframe=mbBlue,colback=mbBlueLight,
      colbacktitle=mbBlue,title={#1}]}}
  {\end{tcolorbox}}

\NewDocumentEnvironment{pemantik}{o}{%
  \IfNoValueTF{#1}
    {\begin{tcolorbox}[mbbox,colframe=mbOrange,colback=mbOrangeLight,
      colbacktitle=mbOrange,title={Masalah Pemantik}]}
    {\begin{tcolorbox}[mbbox,colframe=mbOrange,colback=mbOrangeLight,
      colbacktitle=mbOrange,title={#1}]}}
  {\end{tcolorbox}}

\NewDocumentEnvironment{konteksbiologi}{o}{%
  \IfNoValueTF{#1}
    {\begin{tcolorbox}[mbbox,colframe=mbTeal,colback=mbTealLight,
      colbacktitle=mbTeal,title={Konteks Biologi}]}
    {\begin{tcolorbox}[mbbox,colframe=mbTeal,colback=mbTealLight,
      colbacktitle=mbTeal,title={#1}]}}
  {\end{tcolorbox}}

\NewDocumentEnvironment{definisi}{o}{%
  \refstepcounter{mbdefinition}%
  \IfNoValueTF{#1}
    {\begin{tcolorbox}[mbbox,colframe=mbRed,colback=mbRedLight,
      colbacktitle=mbRed,title={Definisi \thembdefinition}]}
    {\begin{tcolorbox}[mbbox,colframe=mbRed,colback=mbRedLight,
      colbacktitle=mbRed,title={Definisi \thembdefinition: #1}]}}
  {\end{tcolorbox}}

\NewDocumentEnvironment{teorema}{o}{%
  \refstepcounter{mbtheorem}%
  \IfNoValueTF{#1}
    {\begin{tcolorbox}[mbbox,colframe=mbRed,colback=mbRedLight,
      colbacktitle=mbRed,title={Teorema \thembtheorem}]}
    {\begin{tcolorbox}[mbbox,colframe=mbRed,colback=mbRedLight,
      colbacktitle=mbRed,title={Teorema \thembtheorem: #1}]}}
  {\end{tcolorbox}}

\NewDocumentEnvironment{contoh}{o}{%
  \refstepcounter{mbexample}%
  \IfNoValueTF{#1}
    {\begin{tcolorbox}[mbbox,colframe=mbGreen,colback=mbGreenLight,
      colbacktitle=mbGreen,title={Contoh \thembexample}]}
    {\begin{tcolorbox}[mbbox,colframe=mbGreen,colback=mbGreenLight,
      colbacktitle=mbGreen,title={Contoh \thembexample: #1}]}}
  {\end{tcolorbox}}

\NewDocumentEnvironment{jawab}{o}{%
  \IfNoValueTF{#1}
    {\begin{tcolorbox}[mbbox,colframe=mbGray,colback=mbGrayLight,
      colbacktitle=mbGray,title={Penyelesaian}]}
    {\begin{tcolorbox}[mbbox,colframe=mbGray,colback=mbGrayLight,
      colbacktitle=mbGray,title={#1}]}}
  {\end{tcolorbox}}

\NewDocumentEnvironment{latihan}{o}{%
  \phantomsection
  \IfNoValueTF{#1}
    {\def\@currentlabel{Latihan}%
     \begin{tcolorbox}[mbbox,colframe=mbGreen,colback=mbGreenLight,
      colbacktitle=mbGreen,title={Latihan}]}
    {\def\@currentlabel{#1}%
     \begin{tcolorbox}[mbbox,colframe=mbGreen,colback=mbGreenLight,
      colbacktitle=mbGreen,title={#1}]}}
  {\end{tcolorbox}}

\NewDocumentEnvironment{aktivitas}{o}{%
  \IfNoValueTF{#1}
    {\begin{tcolorbox}[mbbox,colframe=mbBlue,colback=mbBlueLight,
      colbacktitle=mbBlue,title={Aktivitas}]}
    {\begin{tcolorbox}[mbbox,colframe=mbBlue,colback=mbBlueLight,
      colbacktitle=mbBlue,title={#1}]}}
  {\end{tcolorbox}}

\NewDocumentEnvironment{tugas}{o}{%
  \IfNoValueTF{#1}
    {\begin{tcolorbox}[mbbox,colframe=mbBlue,colback=mbBlueLight,
      colbacktitle=mbBlue,title={Tugas}]}
    {\begin{tcolorbox}[mbbox,colframe=mbBlue,colback=mbBlueLight,
      colbacktitle=mbBlue,title={#1}]}}
  {\end{tcolorbox}}

\NewDocumentEnvironment{refleksi}{o}{%
  \IfNoValueTF{#1}
    {\begin{tcolorbox}[mbbox,colframe=mbPurple,colback=mbPurpleLight,
      colbacktitle=mbPurple,title={Refleksi}]}
    {\begin{tcolorbox}[mbbox,colframe=mbPurple,colback=mbPurpleLight,
      colbacktitle=mbPurple,title={#1}]}}
  {\end{tcolorbox}}

\newtcolorbox{catatan}[1][]{%
  enhanced,breakable,colback=gray!10,colframe=gray!10,
  borderline west={3pt}{0pt}{gray!70},sharp corners,boxrule=0pt,
  before upper={\ifstrempty{#1}{}{\textbf{#1}\par\smallskip}}
}

\newtcolorbox{highlight}[1][]{%
  enhanced,breakable,colback=mbSky,colframe=mbSky,
  borderline west={3pt}{0pt}{mbBlue},sharp corners,boxrule=0pt,
  before upper={\ifstrempty{#1}{}{\textbf{#1}\par\smallskip}}
}

\newif\ifshowdraftnotes
\showdraftnotestrue
\NewDocumentCommand{\draftnote}{m}{%
  \ifshowdraftnotes
    \begin{tcolorbox}[enhanced,breakable,colback=mbOrangeLight,
      colframe=mbOrange!60,boxrule=.5pt,arc=1mm,
      left=7pt,right=7pt,top=6pt,bottom=6pt]
      \textcolor{mbOrange}{\textbf{Catatan pengembangan.}} #1
    \end{tcolorbox}
  \fi
}

\hypersetup{
  colorlinks=true,
  linkcolor=mbNavy,
  urlcolor=mbBlue,
  citecolor=mbTeal,
  pdfauthor={Mohammad Nafie Jauhari},
  pdftitle={Matematika untuk Biologi}
}

\newcommand{\mbListIcon}{%
  \begin{tikzpicture}[x=1pt,y=1pt,baseline=-2pt]
    \foreach \y in {0,4,8}{%
      \fill[white] (0,\y) circle (.75pt);
      \draw[white,line width=1.15pt] (3,\y) -- (11,\y);
    }
  \end{tikzpicture}%
}

\makeatletter
% Jarak nomor dan judul pada daftar isi dibuat lebih rapat.
\renewcommand*\l@section{\@dottedtocline{1}{1.2em}{1.15em}}
\renewcommand*\l@subsection{\@dottedtocline{2}{2.35em}{1.85em}}

% Daftar isi pekan aktif. Perintah ini mempertahankan sesi dan topik pada
% header, serta hanya menampilkan section dan subsection pekan tersebut.
\NewDocumentCommand{\daftarisi}{}{%
  \par\vspace{5mm}
  {\Large\bfseries\color{mbDarkBlue}
    \tikz[baseline=(N.base)]{%
      \node[fill=mbDarkBlue,rounded corners=4pt,text=white,
        inner sep=5pt,minimum size=.8cm,font=\bfseries,anchor=base] (N) {\mbListIcon};
      \draw[mbGold,line width=2.5pt,overlay]
        (N.south west) -- ++(\textwidth,0);}%
    \hspace{.7em}Daftar Isi\par}
  \vspace{4mm}
  \begingroup
    \@ifundefined{mb@toc@\arabic{mbmodule}}{%
      \emph{Daftar isi akan tampil setelah dokumen dikompilasi ulang.}\par
    }{%
      \csuse{mb@toc@\arabic{mbmodule}}%
    }%
  \endgroup
  \vspace{3mm}
}

\renewcommand\tableofcontents{%
  % Header "Daftar Isi" hanya berlaku pada halaman daftar isi. Simpan
  % metadata aktif supaya header materi berikutnya dapat dipulihkan.
  \let\mb@savedsession\mb@session
  \let\mb@savedtopic\mb@topic
  \sesi{Modul Mata Kuliah}
  \topik{Daftar Isi}
  \thispagestyle{fancy}
  \vspace*{8mm}
  {\Large\bfseries\color{mbDarkBlue}
    \tikz[baseline=(N.base)]{%
      \node[fill=mbDarkBlue,rounded corners=4pt,text=white,
        inner sep=5pt,minimum size=.8cm,font=\bfseries,anchor=base] (N) {\mbListIcon};
      \draw[mbGold,line width=2.5pt,overlay]
        (N.south west) -- ++(\textwidth,0);}%
    \hspace{.7em}Daftar Isi\par}
  \vspace{4mm}
  \@starttoc{toc}
  \clearpage
  \let\mb@session\mb@savedsession
  \let\mb@topic\mb@savedtopic
}
\makeatother

\hyphenpenalty=8000
\exhyphenpenalty=8000
\tolerance=2500
\emergencystretch=3em

\endinput
