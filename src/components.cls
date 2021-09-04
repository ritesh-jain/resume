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



% ----- Components ----- %

% Header Components.
\newcommand{\makeHeaderInfoTag}[2]{%
    \mbox{\color{secondaryColor}~#1\color{primaryColorDark}#2}
    \hspace{2em}
}
\newcommand{\makeHeaderLinkTag}[3]{%
    \mbox{\color{secondaryColor}~#1\href{#3#2}{\color{primaryColorDark}#2}}
    \hspace{2em}
}
