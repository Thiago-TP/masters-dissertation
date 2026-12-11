# Master Dissertation

This repository contains the LaTeX source, figures, tables and build artifacts for my master's dissertation and accompanying presentation.

> [!WARNING]
> For building the project, a full TeX distribution is required (TeX Live recommended) including packages for TikZ/PGF, pgfplots and common `bib` backends.

## Project Overview

- **Purpose:** Source files and assets for the author's master's dissertation (LaTeX) and a Beamer presentation.
- **Main output:** A compiled PDF of the dissertation (usually produced as `main.pdf` from `dissertation/main.tex`) and `presentation.pdf` from the `presentation` folder.

### Repository Structure

- `dissertation/`: Primary dissertation source.
  - `main.tex`: Root LaTeX document for the dissertation.
  - `abntex2-modified.cls`, `unbtex.cls`: Local/custom class files used by the dissertation.
  - `chapters/`: Individual chapter source files (`1_introduction.tex`, `2_literature_review.tex`, ...).
  - `figures/`: TikZ figures and image assets used in the dissertation.
  - `tables/`: LaTeX table fragments and results tables included by chapters.
  - `unbtexcite/`, `unbtexcover/`: Custom bibliography and cover templates/styles.
  - `references/`: BibTeX or bibliography-related files referenced by the dissertation.

- `presentation/`: Beamer presentation source and theme files.
  - `presentation.tex`: Root Beamer file for slides.
  - `beamer*.sty`: Local Beamer theme/customization files.

- `submissions/`: The files of the final/submission versions of the dissertation and presentation.

- `.gitignore`: a file stating what to ignore (or not) in Git versioning.

- `README.md`: This file.

## Build / Compile
Both the dissertation and the presentation are built from LaTeX compilations (lualatex for the presentation and pdflatex for everything else). Build files, including the PDFs, are stored in `build/` folders at the same level of their associated `.tex` files.

To build a PDF, open a shell/terminal, navigate to the desired TeX file location figur(`dissertation/` for `main.tex`; `presentation/` for `presentation.tex`; `presentation/figure/frontmatter/` for `cover.tex` and `watermark.tex`), and run 

```latexmk```

The `latexmk` command compiles the TeX files, and are configured by the `.latexmkrc` files scattered across the repository. For example, `dissertation/.latexmkrc` tunes the `latexmk` build for the dissertation, automatically calling for pdflatex compilation, and bibliography and nomenclature management.

>[!CAUTION]
> Be careful when editing `.latexmkrc` files, as mistakes may break the compilation or, even worse, skip or fail a step silently (e.g., no running bibtex/makeindex passes).
