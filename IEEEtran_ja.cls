% Japanese-language manuscripts using the accompanying IEEEtran.cls and upLaTeX.
\NeedsTeXFormat{pLaTeX2e}
\ProvidesClass{IEEEtran_ja}[2026/11/30 v0.1 Japanese IEEEtran draft]
\RequirePackage{ifptex}
\RequireStrictupLaTeX

% IEEEtran uses Latin italics and small caps in headings and captions.
% upLaTeX selects both horizontal (JY2) and vertical (JT2) Japanese fonts.
\def\IEEEja@fontshapes#1{%
  \DeclareFontShape{#1}{mc}{m}{it}{<->ssub*mc/m/n}{}%
  \DeclareFontShape{#1}{mc}{m}{sc}{<->ssub*mc/m/n}{}%
  \DeclareFontShape{#1}{mc}{b}{it}{<->ssub*gt/m/n}{}%
  \DeclareFontShape{#1}{mc}{bx}{it}{<->ssub*gt/m/n}{}%
  \DeclareFontShape{#1}{gt}{m}{it}{<->ssub*gt/m/n}{}}
\IEEEja@fontshapes{JY2}
\IEEEja@fontshapes{JT2}

\LoadClassWithOptions{IEEEtran}
\RequirePackage[haranoaji]{pxchfon}

\renewcommand{\abstractname}{概要}
\renewcommand{\IEEEkeywordsname}{キーワード}
\renewcommand{\figurename}{図}
\renewcommand{\tablename}{表}
\renewcommand{\refname}{参考文献}
\renewcommand{\appendixname}{付録}
\renewcommand{\contentsname}{目次}
\renewcommand{\listfigurename}{図目次}
\renewcommand{\listtablename}{表目次}
\renewcommand{\IEEEproofname}{証明}
\setlength{\parindent}{1zw}
\endinput
