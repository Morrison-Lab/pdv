# Drawing Set Operations

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Published

Last modified: 2026-12-31 10:20:16 (PST)

# 1 Give each panel its own subfigure

When a figure has several panels, draw each panel as a Quarto subfigure of one figure, not as facets of one plot or as one image. Each subfigure then gets its own subcaption, its own alt text, and its own cross-reference, such as `@fig-x-2`, which Quarto prints as “Figure 1 (b)”. Refer to a panel by that cross-reference, not by “left” or “right”: a phone screen stacks the panels in one column, so the panel on the left on a wide screen is the one on top on a phone.

In a code chunk, give the chunk a `fig-` label, a `fig-cap` for the whole figure, a `fig-subcap` list with one entry per panel, and a `fig-alt` list with one entry per panel, and print one plot per panel. Set `layout-ncol` to the number of panels in a row.

# 2 Draw each operand before the result

A figure of an operation on sets, such as a union, an intersection or a complement, shows each set the operation takes before the set it makes. A reader who sees only the result has to work out the operands in their head, which is the step the figure is meant to show. So a figure of $A^c \cap B^c$ has a panel for $A^c$, a panel for $B^c$, and a panel for their intersection. An operand that the diagram already draws, such as the circle for $A$ itself, needs no panel of its own. A figure that shows two sides of an identity can start with the left side, then show the operands of the right side, then the right side, so the reader compares the first and last panels.

> **NOTE:**
>
> **Example 1 (De Morgan’s law for a union, one operand per panel)** The first panel of [Figure 1](#fig-de-morgan-panels) shades the complement of the union of two sets. The next two shade the complement of each set, and the last shades the intersection of those complements, which is the same region as the first.
>
> Show R code
>
> ``` downlit
> circles <- data.frame(
>   set = c("A", "B"), x = c(2.3, 3.7), y = c(2, 2), r = c(1.3, 1.3)
> )
> grid <- expand.grid(
>   x = seq(0.01, 5.99, length.out = 300),
>   y = seq(0.01, 3.99, length.out = 200)
> )
> in_circle <- function(set) {
>   circle <- circles[circles$set == set, ]
>   (grid$x - circle$x)^2 + (grid$y - circle$y)^2 <= circle$r^2
> }
> in_a <- in_circle("A")
> in_b <- in_circle("B")
> angles <- seq(0, 2 * pi, length.out = 200)
> outlines <- do.call(rbind, lapply(seq_len(nrow(circles)), function(i) {
>   data.frame(
>     set = circles$set[i],
>     x = circles$x[i] + circles$r[i] * cos(angles),
>     y = circles$y[i] + circles$r[i] * sin(angles)
>   )
> }))
>
> # lint jobs run without ggplot2 installed, so the calls name the package
> # (library() makes lintr warn that it cannot load it), and object_usage_linter
> # cannot tell that x, y and set are aes() columns
> # nolint start: object_usage_linter.
> draw_shaded <- function(shaded) {
>   ggplot2::ggplot() +
>     ggplot2::geom_raster(
>       data = grid[shaded, ], ggplot2::aes(x = x, y = y),
>       fill = "#56B4E9", alpha = 0.6
>     ) +
>     ggplot2::annotate(
>       "rect", xmin = 0, xmax = 6, ymin = 0, ymax = 4,
>       fill = NA, color = "black"
>     ) +
>     ggplot2::geom_path(
>       data = outlines, ggplot2::aes(x = x, y = y, group = set)
>     ) +
>     ggplot2::annotate(
>       "text", x = circles$x, y = circles$y + circles$r + 0.3,
>       label = circles$set, fontface = "italic", size = 6
>     ) +
>     ggplot2::coord_equal(xlim = c(0, 6), ylim = c(0, 4), expand = FALSE) +
>     ggplot2::theme_void()
> }
> # nolint end
>
> draw_shaded(!(in_a | in_b))
> draw_shaded(!in_a)
> draw_shaded(!in_b)
> draw_shaded(!in_a & !in_b)
> ```
>
> [![A Venn diagram: a rectangle holding overlapping circles A and B. Only the part of the rectangle outside both circles is shaded.](set-diagrams_files/figure-html/fig-de-morgan-panels-1.png)](set-diagrams_files/figure-html/fig-de-morgan-panels-1.png "Figure 1 (a): (A \cup B)^c")
>
> \(a\) $(A \cup B)^c$
>
> [![The same Venn diagram with everything outside circle A shaded.](set-diagrams_files/figure-html/fig-de-morgan-panels-2.png)](set-diagrams_files/figure-html/fig-de-morgan-panels-2.png "Figure 1 (b): A^c")
>
> \(b\) $A^c$
>
> [![The same Venn diagram with everything outside circle B shaded.](set-diagrams_files/figure-html/fig-de-morgan-panels-3.png)](set-diagrams_files/figure-html/fig-de-morgan-panels-3.png "Figure 1 (c): B^c")
>
> \(c\) $B^c$
>
> [![The same Venn diagram with only the part outside both circles shaded.](set-diagrams_files/figure-html/fig-de-morgan-panels-4.png)](set-diagrams_files/figure-html/fig-de-morgan-panels-4.png "Figure 1 (d): A^c \cap B^c")
>
> \(d\) $A^c \cap B^c$
>
> Figure 1: $(A \cup B)^c$ and $A^c \cap B^c$ shaded, with the two complements in between.
>
> [Figure 1 (b)](#fig-de-morgan-panels-2) and [Figure 1 (c)](#fig-de-morgan-panels-3) show the operands of the intersection in [Figure 1 (d)](#fig-de-morgan-panels-4), so a reader can check each point of the last panel against both of them.

# 3 Show overlap in separate panels, or hatch it

Two sets that overlap are easiest to read in separate panels, one set shaded in each, as in [Figure 1](#fig-de-morgan-panels). Each panel then has one shaded region, and the overlap is where the same points are shaded in both.

When one panel must show two shaded sets, hatch each set with lines in its own direction, such as lines rising to the right for one set and lines falling to the right for the other. Where the sets overlap, the two directions cross, so the overlap reads as both sets at once. Hatching also survives printing in grayscale and needs no color to tell the sets apart. In ggplot2, the [ggpattern](https://github.com/trevorld/ggpattern) package draws hatched regions. [Figure 1](#fig-de-morgan-panels) needs no hatching, because each of its panels shades one set.

Avoid these two ways of showing overlap:

- **Translucent fills that blend.** Two translucent colors blend into a third color in the overlap, which a reader can mistake for a third set, and which does not show which two colors it came from.
- **Interleaved stripes of two colors.** Stripes alternate between the sets’ colors, so each set covers only half of the overlap, and thin stripes can blur into false patterns when the figure is scaled.

# 4 Differences by format

- **Web pages and ebooks.** The rules apply as stated. On a phone, Quarto stacks the subfigures, so each panel keeps its full width.
- **Slides.** Draw the panels in one row when they fit on the slide, and lower the figure height before you drop an operand panel.
- **Print and PDF.** The rules apply as stated. Hatching keeps the sets apart in a grayscale printout, where two shaded colors can look the same.

# 5 Exercise

> **NOTE:**
>
> **Exercise 1 (Add the missing operand to a figure)** [Figure 2](#fig-difference-result) shades $A \cap B^c$, the points of $A$ that are not in $B$.
>
> Show R code
>
> ``` downlit
> draw_shaded(in_a & !in_b)
> ```
>
> [![A Venn diagram: a rectangle holding overlapping circles A and B. Only the part of circle A outside circle B is shaded.](set-diagrams_files/figure-html/fig-difference-result-1.png)](set-diagrams_files/figure-html/fig-difference-result-1.png "Figure 2: The intersection of A and the complement of B.")
>
> Figure 2: The intersection of $A$ and the complement of $B$.
>
> Draw a figure that shows each operand of $A \cap B^c$ before the result.

> **NOTE:**
>
> *Solution*. [Figure 3](#fig-difference-operand) shows the operand $B^c$ and then the result. The other operand, $A$, needs no panel, because the diagram already draws it as a circle.
>
> Show R code
>
> ``` downlit
> draw_shaded(!in_b)
> draw_shaded(in_a & !in_b)
> ```
>
> [![A Venn diagram: a rectangle holding overlapping circles A and B. Everything outside circle B is shaded.](set-diagrams_files/figure-html/fig-difference-operand-1.png)](set-diagrams_files/figure-html/fig-difference-operand-1.png "Figure 3 (a): B^c")
>
> \(a\) $B^c$
>
> [![The same Venn diagram with only the part of circle A outside circle B shaded.](set-diagrams_files/figure-html/fig-difference-operand-2.png)](set-diagrams_files/figure-html/fig-difference-operand-2.png "Figure 3 (b): A \cap B^c")
>
> \(b\) $A \cap B^c$
>
> Figure 3: The complement of $B$, then its intersection with $A$.
>
> The shaded region in [Figure 3 (b)](#fig-difference-operand-2) is the part of the shaded region in [Figure 3 (a)](#fig-difference-operand-1) that lies inside circle $A$.

# Further reading

- [Multi-panel figures](https://clauswilke.com/dataviz/multi-panel-figures.html) ([Wilke 2019](#ref-wilke2019)): how to order, label, and align the panels of one figure.

# References

Wilke, Claus O. 2019. *Fundamentals of Data Visualization*. Online edition of the book published by O’Reilly Media. <https://clauswilke.com/dataviz/>.

Back to top
