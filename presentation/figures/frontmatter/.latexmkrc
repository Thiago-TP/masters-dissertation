$pdf_mode = 1;            # pdflatex
$out_dir = 'build';
@default_files = ('cover.tex', 'watermark.tex');
$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
