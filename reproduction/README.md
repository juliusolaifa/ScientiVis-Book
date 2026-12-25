# Reproducing the HTML edition

From the textbook source root, use R 4.5.2, Quarto 1.11.10, ScientiVis 0.1.0 and ggplot2 4.0.2 with knitr. Use the ScientiVis 0.1.0 source tarball with the previously qualified R, Quarto and ggplot2 toolchain. Install the ScientiVis source tarball into an R library, install its ordinary R dependencies, and verify the versions in that library. The tarball is available from the [software release](https://github.com/juliusolaifa/ScientiVis/releases/tag/v0.1.0).

```sh
quarto render --to html --execute --no-cache
```

Open `_book/index.html`. Execute from a local copy with available disk space. Use a browser that supports native MathML for equations. The HTML edition does not load MathJax. The examples use standard R graphics devices. SVG is optional and depends on svglite or a working Cairo installation. The HTML target does not require a TeX installation.

The chapter code generates the dynamic book figures and the temporary publication examples. Chapter 1 also includes 11 static panels. Regenerate those into a separate directory with the archived source and the script below. Use the distributed `figures/ch1` copies for the reviewed book build. Compare new output visually at its intended size before replacement.

```sh
Rscript reproduction/regenerate-chapter1.R regenerated-chapter1
```

Recorded seeds support numerical replay. Platform, fonts, graphics devices and package versions can change artifact bytes even when the underlying scientific quantities agree. Instructor solutions are separate from the resources needed to regenerate the book.
