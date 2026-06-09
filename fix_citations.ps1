$path = 'book.tex'
$f = [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8)

# Step 1: (\cite{...}) -> \parencite{...}  (handles single and multi-key, removes surrounding parens)
$f = [regex]::Replace($f, '\(\\cite\{([^}]+)\}\)', '\parencite{$1}')

# Step 2: remaining \cite{ -> \parencite{
$f = $f.Replace('\cite{', '\parencite{')

# Step 3: Add \printbibliography before \end{document}
$f = $f.Replace('\end{document}', '\printbibliography' + [System.Environment]::NewLine + '\end{document}')

[System.IO.File]::WriteAllText($path, $f, [System.Text.Encoding]::UTF8)
Write-Host "Done. Citations fixed."
