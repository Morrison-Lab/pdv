# Principles of Data Visualization

Code

Published

Last modified: 2026-12-31 22:29:50 (PST)

# Welcome

*Principles of Data Visualization* covers how to visualize data, for any document a reader sees on a page or a screen: lecture notes and slides, journal articles and reports, and books. Many articles, reports and books now have a web or ebook version as well as a print or PDF one, and readers may open that version on a phone. Each page states a rule once, then says under it where the advice differs by format, such as for slides or for print: a printed page has a fixed width and no phone layout. Each page works through one plot, with R and Python code side by side. The code runs when the site is built, so every figure comes from the data shown.

## 0.1 Pages

- [Plotting One Variable](chapters/one-variable.llms.md): how a plot’s settings change the shape that a reader sees.
- [Plotting a Binary Outcome](chapters/binary-outcomes.llms.md): a rug and two histograms for a 0/1 outcome and a continuous feature.
- [Choosing Colors](chapters/colors.llms.md): how far apart a palette’s closest two colors are under simulated color vision deficiency.
- [Interactive Figures](chapters/interactive-figures.llms.md): fix the axes, so that a slider moves the curve and not the scale.
- [Contour Plots and Surfaces](chapters/surfaces.llms.md): draw the surface beside its contour plot, so that a reader sees which side of a line is higher.
- [Writing Alt Text](chapters/alt-text.llms.md): give the numbers and the pattern to a reader who cannot see the figure.
- [Placing Legends](chapters/legends.llms.md): put a figure’s legend below it, so the figure keeps its width on a phone.
- [Setting Axis Limits](chapters/axes.llms.md): include 0 for every [ratio variable](https://morrison-lab.github.io/sds/data.html#def-ratio-var), and let an unbounded curve leave the panel.
- [Drawing Set Operations](chapters/set-diagrams.llms.md): draw each operand before the result, one panel each.
- [Choosing a ggplot2 Theme](chapters/themes.llms.md): pick one theme and set it once.
- [Quick Plots with tinyplot](chapters/tinyplot.llms.md): grouped plots, legends, and facets in base R graphics.

## 0.2 Formats

Each page is available in these formats:

- an HTML web page;
- RevealJS slides, at the same address with `-slides` added to the page name;
- a PDF handout and a Word document.

## References

Back to top
