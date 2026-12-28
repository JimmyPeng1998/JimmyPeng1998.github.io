# Compiling the CV

Open `cv-Renfeng.tex` as the main document. The CV uses **XeLaTeX + Biber**,
not BibTeX. Do not add `\bibliographystyle`: formatting is managed by biblatex.

In TeXstudio, select XeLaTeX as the default compiler and Biber as the default
bibliography tool (Options / Configure TeXstudio / Build). The main file also
includes project-specific compiler and bibliography directives.

From this directory, compile automatically with:

```sh
sh build.sh
```

This also handles the macOS Biber universal-launcher `lipo` error by extracting
a temporary native executable from the installed Biber. It does not modify the
TeX installation. With a working Biber installation, `latexmk cv-Renfeng.tex`
also works directly.

Or run the tools explicitly in this order:

```sh
xelatex cv-Renfeng.tex
biber cv-Renfeng
xelatex cv-Renfeng.tex
xelatex cv-Renfeng.tex
```

If an earlier BibTeX run produced `File 'cv-Renfeng.bbl' not created by
biblatex`, remove only the generated `cv-Renfeng.bbl`, `cv-Renfeng.aux`,
`cv-Renfeng.bcf`, and `cv-Renfeng.fdb_latexmk` files, then compile again.
Warnings about empty bibliographies on the first pass disappear after Biber
and the subsequent XeLaTeX passes.

The result is `cv-Renfeng.pdf`. After reviewing it, copy it to
`../Renfeng_CV.pdf` to update the website's public download.
