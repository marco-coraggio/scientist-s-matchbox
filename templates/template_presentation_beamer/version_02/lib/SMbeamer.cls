% COPYRIGHT INFO %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% (c) 2019 Marco Coraggio, CC BY-NC-SA
% (Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International License)
% https://creativecommons.org/licenses/by-nc-sa/4.0/
%
% Using the Metropolis theme by Matthias Vogelgesang (https://github.com/matze/mtheme)


% CLASS OPTIONS %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Send every option not handled here to the original class
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{beamer}}

\def\clsOptFontSize{12pt}
\DeclareOption{8pt}{\def\clsOptFontSize{8pt}}
\DeclareOption{9pt}{\def\clsOptFontSize{9pt}}
\DeclareOption{10pt}{\def\clsOptFontSize{10pt}}
\DeclareOption{11pt}{\def\clsOptFontSize{11pt}}
\DeclareOption{12pt}{\def\clsOptFontSize{12pt}}
\DeclareOption{14pt}{\def\clsOptFontSize{14pt}}
\DeclareOption{17pt}{\def\clsOptFontSize{17pt}}
\DeclareOption{20pt}{\def\clsOptFontSize{20pt}}

\ProcessOptions\relax
\LoadClass[\clsOptFontSize,aspectratio=169,onlytextwidth]{beamer}
\usetheme{metropolis}
\metroset{   % theme settings
  sectionpage = simple, % without progression bar
  block       = fill,   % colored boxes by the theme
  numbering   = none,   % I redefined numbering
}


% PACKAGES %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\RequirePackage{etoolbox}            % \patchcmd, \AfterEndEnvironment

% Text packages ----------------------------------
\RequirePackage{notomath}            % math font
\RequirePackage[sfdefault]{roboto}   % text font
\RequirePackage[lining]{FiraMono}           % monospace font
\RequirePackage[T1]{fontenc}      % for font encodings and compatibility
\RequirePackage[style=verbose,backend=bibtex,citetracker=false,ibidtracker=false]{biblatex} % citations
\DeclareFieldFormat{bibhypertarget}{#1}  % no link targets on citations: avoids duplicate-destination warnings; not needed with citetracker=false (remove this line if citetracker is enabled)
\RequirePackage{tikz}                % for background drawings


% Figures packages -------------------------------
\RequirePackage[export]{adjustbox}  % use max width in includegraphics
\RequirePackage{booktabs}           % for tables


% Structure Packages -----------------------------
\RequirePackage{appendixnumberbeamer} % to have numbers in appendix


% Custom packages --------------------------------
\RequirePackage{\CurrentFilePath/SMbeamer_colors}
\RequirePackage{\CurrentFilePath/SMbeamer_measurements}
\RequirePackage{\CurrentFilePath/SMbeamer_math_macros}
\RequirePackage{\CurrentFilePath/SMbeamer_boxes}
\RequirePackage{\CurrentFilePath/SMbeamer_frames}


% STRUCTURE AND SETTINGS %%%%%%%%%%%%%%%%%%%%%%%%%
% Various settings -------------------------------
\graphicspath{{figures/}}       % set images directory
\usefonttheme[onlymath]{serif}  % use serif font for math


% Layout -----------------------------------------
\setlength{\parskip}{\fontScaled{4.4pt}}
\newcommand{\SMsetItemSep}{%
  \ifnum\@listdepth>\@ne % if nested list
    \setlength{\itemsep}{\topsep}%
  \else
    \setlength{\itemsep}{\fontScaled{4.4pt}}%
  \fi}
\AddToHook{cmd/itemize/after}{\SMsetItemSep}
\AddToHook{cmd/enumerate/after}{\SMsetItemSep}
\setlength{\leftmargini}{\fontScaled{10pt}}  % left margin with lists
\setlength{\leftmarginii}{\leftmargini}
\setlength{\leftmarginiii}{\leftmargini}
\setlength{\abovecaptionskip}{\fontScaled{6pt}}
\pretocmd{\beamer@makecaption}{\nointerlineskip}{}{\ClassWarning{SMbeamer}{Could not patch captions}}
\setlength{\belowcaptionskip}{0pt}
\setbeamersize{%
  text margin left  = \sideMargin,
  text margin right = \sideMargin
  }

% With [c]: same margin between title and text as [t], and a bottom margin to center the content
\newdimen\SMbeamer@minTopSkip  % minimum space between title and content in [t] frames (rigid: without the stretch of [t])
\begingroup
  \setkeys{beamerframe}{t}%                               apply [t] momentarily
  \global\SMbeamer@minTopSkip=\beamer@frametopskip\relax% save margin
\endgroup
\apptocmd{\KV@beamerframe@c}{%                            append to the [c] option:
  \advance\beamer@frametopskip\SMbeamer@minTopSkip\relax% add margin above content
  \advance\beamer@framebottomskip\SMbeamer@minTopSkip%    add margin below content (to keep centering)
    minus\SMbeamer@minTopSkip\relax%                      ...this can shrink to 0 when frame is full
  \ifbeamer@plainframe\else%                              if not in plain frames (which have no footline):
    \advance\beamer@framebottomskip\dimexpr\centerBottomMargin\relax% add bottom margin for centering
      minus\dimexpr\centerBottomMargin\relax%             ...this can shrink to 0 when the frame is full
  \fi%
}{}{\ClassWarning{SMbeamer}{Could not patch the [c] frame option}}
\apptocmd{\KV@beamerframe@plain}{%                        append to the [plain] option:
  \ifdim\beamer@framebottomskip>\SMbeamer@minTopSkip%     if the bottom margin for centering was added (we modify [c] to do it)
    \advance\beamer@framebottomskip-\dimexpr\centerBottomMargin\relax% remove it
      minus-\dimexpr\centerBottomMargin\relax%
  \fi%
}{}{\ClassWarning{SMbeamer}{Could not patch the [plain] frame option}}

% Paragraph break after displayed equations: avoids a large gap when a list follows
\AfterEndEnvironment{displaymath}{\par}
\AfterEndEnvironment{equation}{\par}
\AfterEndEnvironment{equation*}{\par}
\AfterEndEnvironment{align}{\par}
\AfterEndEnvironment{align*}{\par}
\AfterEndEnvironment{gather}{\par}
\AfterEndEnvironment{gather*}{\par}
\AfterEndEnvironment{multline}{\par}
\AfterEndEnvironment{multline*}{\par}

\setbeamertemplate{section in toc}[sections numbered]

\newcommand{\groupskip}{\vspace{\fontScaled{\bigskipamount}}}

% Font colors ------------------------------------
\setbeamercolor{normal text}{fg=colorText, bg=colorFrame}
\setbeamercolor{alerted text}{fg=colorAccentLight}
\setbeamercolor{frametitle}{fg=colorAccent, bg=colorFrame}
\setbeamercolor{caption}{fg=colorTextLight} 
\setbeamercolor{footnote}{fg=colorTextLight}
\setbeamercolor{title}{fg=colorAccent}
\setbeamercolor{date}{fg=colorEventAndDate}
\setbeamercolor{author}{fg=colorAccent}
\setbeamercolor{institute}{fg=colorAccent}

\setbeamercolor{bibliography item}{fg=colorTextLight}
\setbeamercolor{bibliography entry author}{fg=colorTextLight}
\setbeamercolor{bibliography entry title}{fg=colorTextLight}
\setbeamercolor{bibliography entry location}{fg=colorTextLight}
\setbeamercolor{bibliography entry note}{fg=colorTextLight}

\setbeamertemplate{itemize items}{\color{colorAccent}\textbullet}
\setbeamertemplate{enumerate items}{\color{colorAccent}\insertenumlabel.}
\setbeamertemplate{enumerate subitem}{\color{colorAccent}\insertsubenumlabel.}

\setbeamercolor{section title}{fg=colorFrame}%
\setbeamercolor{subsection title}{fg=colorAccent}%


% Font sizes and styles --------------------------
\setbeamerfont{alerted text}{series=\bfseries}
\setbeamerfont{frametitle}{size=\large, series=\bfseries}
\setbeamerfont{title}{size=\Large, series=\bfseries}
\setbeamerfont{caption}{size=\scriptsize}
\setbeamerfont{footnote}{size=\tiny}
\setbeamerfont{institute}{size=\scriptsize, shape=\itshape}
\setbeamerfont{date}{size=\small}
\setbeamerfont{itemize/enumerate subbody}{size=\footnotesize}

\setbeamerfont{bibliography item}{size=\tiny}
\setbeamerfont{bibliography entry author}{size=\tiny}
\setbeamerfont{bibliography entry title}{size=\tiny}
\setbeamerfont{bibliography entry location}{size=\tiny}
\setbeamerfont{bibliography entry note}{size=\tiny}

\AtBeginEnvironment{tabular}{\ifx\@currsize\normalsize\small\fi}


% Hyperlinks -------------------------------------
\hypersetup{
  colorlinks = true,
  linkcolor  = .,      % "inherit current text color"
  urlcolor   = colorLink,
  citecolor  = colorLink
}


% Frame titles -----------------------------------
\newcommand{\setFrameTitle}{%
  \setbeamertemplate{frametitle}{\nointerlineskip%
    \begin{beamercolorbox}[wd=\paperwidth,sep=0pt,leftskip=\sideMargin,rightskip=\sideMargin,vmode]{}%
      \vspace{\topMargin}% margin between top and title
      \vspace{\frameTitleMargin}% small margin above title
      \vphantom{Ag}\insertframetitle% vphantom to ensure consistent vertical space
      \vspace{\frameTitleMargin}% small margin below title
    \end{beamercolorbox}\nointerlineskip%
    \begin{beamercolorbox}[wd=\paperwidth,leftskip=\sideMargin,rightskip=\sideMargin,ht=3.25pt,sep=0pt,dp=0pt]{}%
      \begin{tikzpicture}[trim left=0pt, trim right=\textwidth]
        \draw[colorAccent!50, line width=0.75pt](0,0) -- (\textwidth,0);
        \draw[black!4, line width=1.5pt](0,-1pt) -- (\textwidth,-1pt);
        \draw[black!2, line width=1.5pt](0,-2.25pt) -- (\textwidth,-2.25pt);
      \end{tikzpicture}%
    \end{beamercolorbox}%
    \vspace*{\frameTitleBelowCorrection}
  }%
}
\setFrameTitle  % set the frametitle template for all frames

\setbeamertemplate{frametitle continuation}{%
	\normalfont \ (\romannumeral \insertcontinuationcount) % font kind for frametitle continuation (e.g. references)
}


% Footline ---------------------------------------
% Footline holds the page number.
\newcommand{\SMframeNumberPrefix}{}
\newcommand{\setFootline}{%
  \setbeamertemplate{footline}{%
    \begin{beamercolorbox}[wd=\paperwidth,right,rightskip=\rightMarginPageNumber,ht=\heightPageNumber,vmode]{}%
      \footnotesize\color{colorPageNumber}\SMframeNumberPrefix\insertframenumber%
      \vspace{\bottomMargin}
    \end{beamercolorbox}%
  }%
}

\setFootline


% Title page -------------------------------------
\setbeamertemplate{title page}{%
  \drawBorders%
  \ifbeamer@centered\else\vfill\fi  % if [t] class option is given, to center the slide
  \centering%
  \begin{minipage}[c][\titlePageLogoHeight][c]{\textwidth}%
    \centering\inserttitlegraphic%
  \end{minipage}\par\nointerlineskip%
  \begin{tikzpicture}[trim left=0pt, trim right=\textwidth]
    \draw[colorAccent, line width=1pt](0,0) -- (\textwidth,0);
    \draw[black!10, line width=1.5pt](0,1.25pt) -- (\textwidth,1.25pt);
    \draw[black!5, line width=1.5pt](0,2.5pt) -- (\textwidth,2.5pt);
  \end{tikzpicture}\par\nointerlineskip%
  \begin{minipage}[c][\titlePageTitleHeight][c]{\textwidth}%
    \centering
    {\usebeamerfont{title}\usebeamercolor[fg]{title}\inserttitle}%
  \end{minipage}\par\nointerlineskip%
  \begin{tikzpicture}[trim left=0pt, trim right=\textwidth]
    \draw[colorAccent, line width=1pt](0,0) -- (\textwidth,0);
    \draw[black!10, line width=1.5pt](0,-1.25pt) -- (\textwidth,-1.25pt);
    \draw[black!5, line width=1.5pt](0,-2.5pt) -- (\textwidth,-2.5pt);
  \end{tikzpicture}\par\nointerlineskip%
  \begin{minipage}[c][\titlePageAuthorHeight][c]{\textwidth}%
    \centering%
    {\usebeamerfont{author}\usebeamercolor[fg]{author}\insertauthor\par}%
    \vspace{\titlePageAuthorInstituteSkip}%
    {\usebeamerfont{institute}\usebeamercolor[fg]{institute}\insertinstitute\par}%    
    \vspace{\titlePageInstituteDateSkip}%
    {\usebeamerfont{date}\usebeamercolor[fg]{date}\insertdate\par}%
  \end{minipage}\par%
  \ifbeamer@centered\else\vfill\fi
}


% Captions ---------------------------------------
\setbeamertemplate{caption}{\centering\insertcaption\par}  % style of caption


% Footnotes --------------------------------------
% Footnotes are printed just above the footline.

\AtBeginEnvironment{frame}{\setcounter{footnote}{0}} % Restart counter at each frame

% Make footnotes go to the bottom of the frame also in columns and boxes
\expandafter\patchcmd\csname beamerx@\string\footnote\endcsname%
  {\setkeys{beamerfootnote}{#1}}%
  {\setkeys{beamerfootnote}{frame,#1}}%
  {}{\ClassWarning{SMbeamer}{Could not patch footnotes}}

% Make footnotes without overlay specification (e.g. \footcite) appear together with their item, following \pause
\expandafter\patchcmd\csname beamerx@\string\beamer@framefootnotetext\endcsname%
  {\uncover#2}%
  {\ifblank{#2}{\uncover<\value{beamerpauses}->}{\uncover#2}}%
  {}{\ClassWarning{SMbeamer}{Could not patch footnotes with pauses}}

\renewcommand{\footnoterule}{\kern-3pt\color{colorFootnoteSeparator}\hrule width \linewidth height 0.5pt\kern2pt}
\setbeamertemplate{footnote}{
  \parindent 0pt\noindent\raggedright
  \usebeamerfont{footnote}\insertfootnotemark\,\insertfootnotetext\par
}

% Plain citation format: no bold/italic, commas between units, no "In:"
\DeclareFieldFormat*{title}{\normalfont\mkbibquote{#1}}
\DeclareFieldFormat*{journaltitle}{\itshape#1}
\renewbibmacro*{in:}{}
\renewcommand*{\newunitpunct}{\addcomma\space}

% use [1] as footnote rather than ^1
\def\@makefnmark{{{\usebeamerfont*{footnote mark}[\@thefnmark]}}}
%
\def\@makefntext#1{%
  \def\insertfootnotetext{\ #1}%
  \def\insertfootnotemark{\@makefnmark}%
  \usebeamertemplate***{footnote}
}
\patchcmd{\blx@mkbibfootnote}{\unspace}{}{}{\ClassWarning{SMbeamer}{Could not patch footnote citations}} % normally \footcite and \footnote removes the space before. This prevents it


% Bibliography -----------------------------------
\addbibresource{\myBibliographyFile}  % source of bibliography
\setbeamertemplate{bibliography item}{} % no symbol for bib items


% Appendix ---------------------------------------
\pdfstringdefDisableCommands{\let\translate\@firstofone}  % \appendix bookmark
\AddToHook{cmd/appendix/after}{%  % add custom code after \appendix
  \setFrameTitle%
  \setFootline%
  \renewcommand{\SMframeNumberPrefix}{A}%
}


% FRONT MATTER %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\title{\myTitle}
\author{\myAuthor}
\date{\myEventAndDate}
\institute{\myInstitution}
\titlegraphic{\myLogo}
