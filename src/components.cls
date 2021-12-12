% This file provides reusable components and related helper functions.
% It also handles all the boilerplate code and dependency imports to keep the main file clean.



% ----- Boilerplate Code ----- %

\NeedsTeXFormat{LaTeX2e}[2020-10-01]
\ProvidesClass{components}[2021/05/17 Components, Class for my custom components.]
\ProcessOptions\relax



% ----- Imports and Dependencies ----- %

\LoadClass{article}
\RequirePackage[margin=2cm]{geometry}
\RequirePackage[fixed]{fontawesome5}
\RequirePackage[newcommands]{ragged2e}
\RequirePackage{hyperref}
\hypersetup{hidelinks}
\RequirePackage{xcolor}
\RequirePackage{tikz}
\RequirePackage[skins]{tcolorbox}
\usepackage{paracol}
\RequirePackage{dashrule}



% ----- Components ----- %

% Common Components

\newcommand{\sectionTitle}[2][]{%
    \bigskip
    \bigskip
    \ifstrequal{#1}{}{}{\marginpar{\vspace*{\dimexpr1pt-\baselineskip}\raggedright\input{#1}}}%
    {\color{secondaryColor}\cvsectionfont\MakeUppercase{#2}}\\[-1ex]
    {\color{secondaryColor}\rule{\linewidth}{2pt}\par}\medskip
}

\newcommand{\listItemTitle}[1]{
    {\large\color{secondaryColor}#1}
}

\newcommand{\listItemSubtitle}[1]{%
    \large{\color{secondaryColor}|  #1}
}

\newcommand{\listItemDate}[1]{%
    \hfill\small\makebox[0px][r]{\color{secondaryColor}\faCalendar\color{secondaryColor}~#1}\\
}

\newcommand{\tagButton}[1]{
    \vspace{0.15ex}
    \tikz[baseline]\node[anchor=base,draw=secondaryColor,rounded corners,inner xsep=1ex,inner ysep=0.75ex,text height=1.5ex,text depth=.25ex]{#1};
}

\newcommand{\divider}{
    \textcolor{secondaryColorLight}{\hdashrule{\linewidth}{0.6pt}{0.5ex}}\medskip
}

\newcommand{\createTagsSection}[2]{%
    \sectionTitle{#1}

    \directlua{
        for key,value in ipairs(#2) do
            tex.print("\\tagButton{"..value.."}")
        end
    }
}

% Header Components.

\newcommand{\makeHeaderInfoTag}[2]{%
    \mbox{\color{secondaryColor}~#1\color{primaryColorDark}#2}
    \hspace{2em}
}

\newcommand{\makeHeaderLinkTag}[3]{%
    \mbox{\color{secondaryColor}~#1\href{#3#2}{\color{primaryColorDark}#2}}
    \hspace{2em}
}

% Education Components.

\newcommand{\educationGrade}[1]{
    \small\makebox[0.5\linewidth][l]{\color{secondaryColor}\faGraduationCap\color{secondaryColor}~#1}\\
}

% Experience Components.

\newcommand{\experienceInfo}[1]{%
    \small\makebox[0px][l]{\color{secondaryColor}\faBriefcase\color{secondaryColor}~#1}
}

\newcommand{\experiencePlace}[1]{%
    \hfill\small\makebox[0px][r]{\color{secondaryColor}\faMapMarker\color{secondaryColor}~#1}
}

\newcommand{\experienceDetails}[1]{%
    \hfill\small\makebox[0px][r]{\color{secondaryColor}\faMapMarker\color{secondaryColor}~#1}
}
