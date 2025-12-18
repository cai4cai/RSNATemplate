# Always create PDFs and set default engine to LuaLaTeX.
$pdf_mode = 4;

END {
  system('echo "Running make4ht"; make4ht --lua -e mybuild.mk4 -uf html5+tidy -c rsna_tex4ht.cfg main');
  # pandoc doesn't work very well here. Best to open the html in MS Word directly
  # system('command -v pandoc > /dev/null 2>&1 && { echo "Running pandoc"; pandoc -s main.html -o main.docx; } || { echo "pandoc not found";}');
}