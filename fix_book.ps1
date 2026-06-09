# fix_book.ps1 — Safe replacement script, no Bash escaping issues

$path = 'book.tex'
$f = [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8)

# ── 1. Remove lettrine preamble block ─────────────────────────────────────────
$f = $f.Replace("% ── Drop Caps (Initialbuchstaben) ─────────────────────────────────────────────`r`n\usepackage{lettrine}`r`n\renewcommand{\LettrineFontHook}{\color{bookblue}\bfseries}`r`n\setcounter{DefaultLines}{3}`r`n\setlength{\DefaultFindent}{5pt}`r`n", "")
$f = $f.Replace("% ── Drop Caps (Initialbuchstaben) ─────────────────────────────────────────────`n\usepackage{lettrine}`n\renewcommand{\LettrineFontHook}{\color{bookblue}\bfseries}`n\setcounter{DefaultLines}{3}`n\setlength{\DefaultFindent}{5pt}`n", "")

# ── 2. Remove lettrine instances in body ──────────────────────────────────────
$f = $f.Replace('\lettrine{I}{ch}', 'Ich')
$f = $f.Replace('\lettrine{D}{er}', 'Der')
$f = $f.Replace('\lettrine{I}{n}', 'In')
$f = $f.Replace('\lettrine{H}{arvard-Forscher}', 'Harvard-Forscher')
$f = $f.Replace('\lettrine{V}{ielleicht}', 'Vielleicht')
$f = $f.Replace('\lettrine{S}{tell}', 'Stell')
$f = $f.Replace('\lettrine{W}{enn}', 'Wenn')

# ── 3. Remove section stars ───────────────────────────────────────────────────
$f = $f.Replace('\section*{', '\section{')
$f = $f.Replace('\subsection*{', '\subsection{')
$f = $f.Replace('\subsubsection*{', '\subsubsection{')

# ── 4. Fix citations: (\cite{KEY}) → \parencite{KEY}  (safe regex, keys are alphanum+_) ──
$f = [regex]::Replace($f, '\(\\cite\{([A-Za-z0-9_]+)\}\)', '\parencite{$1}')

# ── 5. Remaining \cite{ → \parencite{  (simple string replace) ────────────────
$f = $f.Replace('\cite{', '\parencite{')

# ── 6. Add \printbibliography before \end{document} ───────────────────────────
$f = $f.Replace('\end{document}', '\printbibliography' + [System.Environment]::NewLine + '\end{document}')

[System.IO.File]::WriteAllText($path, $f, [System.Text.Encoding]::UTF8)
Write-Host "Done. Replacements applied."
