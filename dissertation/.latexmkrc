$pdf_mode = 1;            # pdflatex
$out_dir = 'build';
@default_files = ('main.tex');
$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
$bibtex_use = 1.5;
$makeindex = 'makeindex %O -o %D %S';
$max_repeat = 10; # compilation from scratch may require multiple runs to stabilize

# List of abbreviations (nomencl): build main.nls from main.nlo.
add_cus_dep('nlo', 'nls', 0, 'nlo2nls');
sub nlo2nls {
    return system("makeindex -q -s nomencl.ist -o \"$_[0].nls\" \"$_[0].nlo\"");
}
push @generated_exts, 'nlo', 'nls';
