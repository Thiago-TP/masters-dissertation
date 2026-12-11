$pdf_mode = 4;            # lualatex
$out_dir = 'build';
@default_files = ('presentation.tex');
# $pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
$bibtex_use = 1.5;
$max_repeat = 10; # compilation from scratch may require multiple runs to stabilize
