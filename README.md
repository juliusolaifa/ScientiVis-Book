# Scientific Visualization with ScientiVis

<img src="assets/identity/textbook-cover.png" align="right" width="205" alt="Navy and teal textbook cover with an uncertainty-interval motif">

**Principles, Practice, and Reproducible Graphics in R**  
**Julius Olaifa**

A practical textbook for students, instructors, researchers, and practitioners who use R to communicate scientific results. It follows the workflow from graphical design and statistical results through scientific verification and publication export. Basic R and introductory statistics are helpful.

**Free online HTML edition.** [Read the textbook](https://juliusolaifa.github.io/ScientiVis-Book/). See [copyright and example-code licensing](COPYRIGHT.md).

## Chapters

1. [Foundations of Scientific Visualization](chapters/01-foundations.qmd)
2. [Getting Started with ScientiVis](chapters/02-getting-started.qmd)
3. [Visual Identity](chapters/03-visual-identity.qmd)
4. [Statistical and Scientific Graphics](chapters/04-statistical-graphics.qmd)
5. [Scientific Integrity](chapters/05-scientific-integrity.qmd)
6. [Publication Graphics](chapters/06-publication-graphics.qmd)

The book contains **105 numbered figures**, **155 figure panels**, **63 exercises**, and **six integrated assignments**. Executable examples cover all **53 public interfaces** in the frozen ScientiVis build.

## Render locally

Install the [ScientiVis source tarball](https://github.com/juliusolaifa/ScientiVis/releases/tag/v0.1.0), version `0.1.0`, in your R library. The qualified environment used R 4.5.2, Quarto 1.11.10, ggplot2 4.0.2, and knitr. Use the [reproduction instructions](reproduction/README.md) for dependencies, device requirements, and Chapter 1 figure regeneration.

From the textbook repository root, run:

```sh
quarto render --to html --execute --no-cache
```

Open `_book/index.html` locally. The published format is HTML.

ScientiVis is independently authored by Julius Olaifa and has no university affiliation, sponsorship or endorsement.
