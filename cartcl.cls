% Provide identification.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{cartcl}[2026-12-11 Custom article document class]

% Load base class and packages.
\LoadClass{article}
\RequirePackage{titling}
\RequirePackage{fancyhdr}

% Set page layout to A4.
\RequirePackage[
    a4paper,
    margin=2cm
]{geometry}

% Configure fancyhdr.
\pagestyle{fancy}
\fancyhead[C]{\thetitle}
\fancyhead[L,R]{\leftmark}
\fancyfoot[C]{\thedate}
\fancyfoot[R]{\thepage}

% Redefine the maketitle command to also set the pagestyle to empty.
\NewCommandCopy{\@intmaketitle}{\maketitle}
\renewcommand{\maketitle}{\@intmaketitle\thispagestyle{empty}}
