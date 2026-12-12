% COPYRIGHT INFO %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% (c) 2019 Marco Coraggio, CC BY-NC-SA
% (Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International License)  
% https://creativecommons.org/licenses/by-nc-sa/4.0/


% CLASS OPTIONS %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Send every option not handled here to the original class
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}

\def\clsOptNumCols{onecolumn}
\DeclareOption{onecolumn}{\def\clsOptNumCols{onecolumn}}
\DeclareOption{twocolumn}{\def\clsOptNumCols{twocolumn}}

\def\isUseTightHeaders{0}
\DeclareOption{looseheaders}{\def\isUseTightHeaders{0}}
\DeclareOption{tightheaders}{\def\isUseTightHeaders{1}}

\def\dateMode{1}
\DeclareOption{nodate}{\def\dateMode{0}}
\DeclareOption{todaydate}{\def\dateMode{1}}
\DeclareOption{fixeddate}{\def\dateMode{2}}

\def\bibStyleMode{0}
\DeclareOption{numberrefs}{\def\bibStyleMode{0}}
\DeclareOption{authorrefs}{\def\bibStyleMode{1}}

\def\clsOptPaperSize{a4paper}
\DeclareOption{letterpaper}{\def\clsOptPaperSize{letterpaper}}
\DeclareOption{legalpaper}{\def\clsOptPaperSize{legalpaper}}
\DeclareOption{executivepaper}{\def\clsOptPaperSize{executivepaper}}
\DeclareOption{a4paper}{\def\clsOptPaperSize{a4paper}}
\DeclareOption{a5paper}{\def\clsOptPaperSize{a5paper}}
\DeclareOption{b5paper}{\def\clsOptPaperSize{b5paper}}

\ProcessOptions\relax
\LoadClass[\clsOptPaperSize,\clsOptNumCols]{article}


% PACKAGES %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\RequirePackage{etoolbox}       % \patchcmd

% Text packages ----------------------------------
\RequirePackage{newtxtext}      % text font, must be before math font
\RequirePackage{newtxmath}      % font for math (loads amsmath itself)
\RequirePackage[T1]{fontenc}    % font encodings and compatibility 
\RequirePackage[shortlabels]{enumitem}  % better enumerate
\RequirePackage[svgnames]{xcolor}       % colors
\RequirePackage{lipsum}                 % placeholder text


% Figures packages -------------------------------
\RequirePackage[caption=false,font=footnotesize]{subfig}
\RequirePackage{graphicx}	          % allows figures
\RequirePackage[export]{adjustbox}  % use max width in includegraphics
\RequirePackage{booktabs}   	      % improve tables
%\RequirePackage{tabularx}		      % for paragraph-like columns in tables
%\RequirePackage{siunitx}           % align tables entries to decimal point
%\RequirePackage{multirow}  	      % use multirow in table columns


% Structure packages -----------------------------
\RequirePackage{geometry}         % change margins
\RequirePackage{fancyhdr}         % custom headers/footers
\RequirePackage{titlesec}         % custom section titles
\ifnum\isUseTightHeaders=1
	\RequirePackage{titling}        % to use \droptitle
\fi
\RequirePackage[runin]{abstract}		      % custom abstract
\RequirePackage[hidelinks]{hyperref}  % clickable cross-referencing


% Custom packages --------------------------------
\RequirePackage{\CurrentFilePath/SMarticle_colors}
\RequirePackage{\CurrentFilePath/SMarticle_math_macros}
\RequirePackage{\CurrentFilePath/SMarticle_math_box}
\RequirePackage{\CurrentFilePath/SMarticle_theorems}
\RequirePackage{\CurrentFilePath/SMarticle_algorithms}


% STRUCTURE AND SETTINGS %%%%%%%%%%%%%%%%%%%%%%%%%
% Various settings -------------------------------
\graphicspath{{figures/}}         % set images directory
\numberwithin{equation}{section}	% equations numbered according to sections
\allowdisplaybreaks               % page-break "align" equations


% Layout -----------------------------------------
\if@twocolumn
	\geometry{
		top = 1cm,       % top margin
		bottom = 1cm,  % bottom margin
		left = 1.5cm,    % left margin
		right = 1.5cm,   % right margin
		includehead,     % include space for a header
		includefoot,     % include space for a footer
	}
	\setlength{\columnsep}{5mm}  % column separation width
\else
	\geometry{
		top    = 1cm,    % top margin
		bottom = 1cm,  % bottom margin
		left   = 4cm,    % left margin
		right  = 4cm,    % right margin
		includehead,     % include space for a header
		includefoot,     % include space for a footer
	}
\fi
\newlength{\runinsep}\setlength{\runinsep}{0.8em}
\setlist{noitemsep,topsep=0.5ex}     % for itemize and enumerate


% Colors -----------------------------------------
\hypersetup{  % set hyperlinks color
  pdftitle = {\myTitle},
  colorlinks,
  linkcolor = {colorLink},
  citecolor = {colorLink},
  urlcolor  = {colorLink}
}


% Headers and Footers ----------------------------
\providecommand{\myHeaderAuthorTitle}{\myTitle} % default header content, can be redefined in main document preamble
\renewcommand{\today}{\the\day\ \ifcase\month\or January\or February\or March\or April\or May\or June\or July\or August\or September\or October\or November\or December\fi\ \the\year}
\pagestyle{fancy} % enables custom headers/footers

\renewcommand{\headrulewidth}{0.4pt}
\renewcommand{\footrulewidth}{0.4pt}
\let\oldheadrule\headrule
\let\oldfootrule\footrule
\renewcommand{\headrule}{{\color{colorAccent}\oldheadrule}}
\renewcommand{\footrule}{{\color{colorAccent}\oldfootrule}}
\fancyhf{}
\fancyhead[L]{\sffamily\footnotesize\itshape\myHeaderAuthorTitle}
\fancyfoot[C]{\sffamily\footnotesize\thepage}

\fancypagestyle{firstpage}{  % page style for first page
	\fancyhf{}
	\fancyhead[L]{\sffamily\footnotesize\myDocType}
	\fancyhead[R]{\sffamily\footnotesize\ifcase\dateMode\or\today\or\fixedDate\fi}
	\fancyfoot[C]{\sffamily\footnotesize\thepage}
}
\AddToHook{cmd/maketitle/after}{\thispagestyle{firstpage}}


% Section titling --------------------------------
\titleformat{\part}[display]{\centering\sffamily\Huge\bfseries}{\textsc{\partname}\thepart\\ \vspace*{1ex}{\Huge\color{colorAccent}------ $\cdot$ ------}}{1.2ex}{\huge}
% \titleformat{\chapter}{\sffamily\bfseries\Huge\color{colorAccent}}{\thechapter \	}{10pt}{}
\ifnum\isUseTightHeaders=1
	\titleformat*{\section}{\centering\large\sffamily\color{colorAccent}}
	\titleformat*{\subsection}{\sffamily\color{colorAccent}}
	\titlespacing\section{0pt}{3ex}{1ex}
	\titlespacing\subsection{0pt}{2.5ex}{0.5ex}
\else
	\titleformat*{\section}{\Large\sffamily\color{colorAccent}}
	\titleformat*{\subsection}{\large\sffamily\color{colorAccent}}
\fi
\titleformat*{\subsubsection}{\sffamily\itshape\color{colorAccent}}
% \titleformat*{\paragraph}{\color{colorAccent} \itshape \sffamily}
% \titlespacing{\paragraph}{0pt}{0pt}{10pt}
% \titleformat*{\subparagraph}{\itshape}
% \titlespacing{\subparagraph}{0pt}{0pt}{10pt}

\titleformat{\paragraph}[runin]
  {\normalsize\sffamily\bfseries\color{colorAccent}}{}{0pt}{}[.]
\titlespacing{\paragraph}{0pt}{0pt}{\runinsep}

\titleformat{\subparagraph}[runin]
  {\normalsize\sffamily\itshape}{}{0pt}{}[.]
\titlespacing{\subparagraph}{0pt}{0pt}{\runinsep}


% Abstract formatting ----------------------------
\setlength{\absleftindent}{0pt}
\setlength{\absrightindent}{0pt}
\setlength{\abstitleskip}{-\parindent}
\renewcommand{\abstractnamefont}{\normalfont\sffamily\bfseries\color{colorAccent}}
\renewcommand{\abstracttextfont}{\normalfont}
\abslabeldelim{.\hspace{\runinsep}}
\AddToHook{env/abstract/after}{\addvspace{5ex}}


% Citations --------------------------------------
\ifnum\bibStyleMode=0       % numbered references
	\RequirePackage[numbers]{natbib}
	\newcommand{\bibliographyStyleName}{IEEEtran}
\else                       % author-year references
	\RequirePackage[square]{natbib}
	\newcommand{\bibliographyStyleName}{IEEEtranSN}
	\renewcommand{\cite}{\citep}
\fi
\setlength{\bibsep}{0pt plus 0.3ex}  % separation between references
\AtBeginDocument{\bibliographystyle{\bibliographyStyleName}}


% FRONT MATTER %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newcommand{\styleAuthor}{\color{colorAccent}\normalsize \sffamily \itshape}
\newcommand{\styleAffiliation}{\color{colorAccent}\small \sffamily \itshape}

\title{\color{colorAccent}{\Huge \sffamily \myTitle}}%
\ifnum\isUseTightHeaders=1
	\setlength{\droptitle}{-7ex}	% remove space above title
\fi
\author{\myAuthor}
\date{}
\renewcommand{\thanks}[1]{\protected@xdef\@thanks{\@thanks\protect\SMarticle@thanks{#1}}}  % thanks note without mark
\newcommand{\SMarticle@thanks}[1]{{\renewcommand{\@makefntext}[1]{\noindent##1}\footnotetext{#1}}}

% Remove space for the (empty) date
\ifnum\isUseTightHeaders=1  % \@maketitle of titling
	\patchcmd{\@maketitle}{{\@bspredate \@date \@bspostdate} \maketitlehookd \par \vskip 1.5em}{\vskip 0.5em}{}{\ClassWarning{SMarticle}{Could not remove the space for the date}}
\else                       % \@maketitle of article
	\patchcmd{\@maketitle}{\vskip 1em{\large \@date}\end{center}\par\vskip 1.5em}{\end{center}\par\vskip 0.5em}{}{\ClassWarning{SMarticle}{Could not remove the space for the date}}
\fi