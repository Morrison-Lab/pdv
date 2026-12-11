# Placing Legends

Code

Published

Last modified: 2026-12-11 12:04:44 (PST)

## 0.1 Put the legend below the figure

Put a figure’s legend below its plotting area by default, not beside it. Many readers open a web page on a phone, whose screen is narrow and tall. Lecture notes are often read on a phone, and so is the web version of a journal article or report. A figure shrinks to fit the width of the screen, so a legend beside the plotting area takes width from the plotting area, and everything in the figure gets smaller. A legend below the plotting area takes height instead, and readers on a phone already scroll down the page. On a wide screen, a legend below the plotting area costs little.

Lay out the entries of a legend below the figure in a row. When they do not fit in one row, put the legend’s title above the entries, or break the entries into more rows. Check the narrowest version of the figure for entries cut off at its edge.

> **NOTE:**
>
> **Example 1 (The same scatterplot with its legend beside and below it)** Each panel plots the body mass of the penguins in R’s `penguins` data ([Gorman et al. 2014](#ref-penguins)) against their flipper length, colored by species. The two panels are drawn at the same size, about the width of a phone screen.
>
> Show R code
>
> ``` downlit
> library(ggplot2)
>
> # Okabe-Ito blue, vermillion and bluish green (see the colors chapter)
> species_colors <- c("#0072B2", "#D55E00", "#009E73")
>
> penguin_plot <- penguins |>
>   ggplot(aes(x = flipper_len, y = body_mass, color = species)) +
>   geom_point(size = 1) +
>   scale_color_manual(values = species_colors) +
>   labs(x = "Flipper length (mm)", y = "Body mass (g)", color = "Species")
>
> penguin_plot
>
> penguin_plot +
>   theme(legend.position = "bottom", legend.title.position = "top")
> ```
>
> [![Scatterplot of body mass in grams against flipper length in millimeters for three penguin species, with the species legend at the right. The legend takes about a third of the figure's width, so the plotting area is narrow.](legends_files/figure-html/fig-legend-placement-1.png)](legends_files/figure-html/fig-legend-placement-1.png "Figure 1 (a): Legend beside the plotting area")
>
> \(a\) Legend beside the plotting area
>
> [![The same scatterplot with the species legend below it, its title above one row of entries. The plotting area spans the full width of the figure.](legends_files/figure-html/fig-legend-placement-2.png)](legends_files/figure-html/fig-legend-placement-2.png "Figure 1 (b): Legend below the plotting area")
>
> \(b\) Legend below the plotting area
>
> Figure 1: Body mass against flipper length, by species.
>
> In [Figure 1 (a)](#fig-legend-placement-1), the legend takes a wide strip at the right, and the points crowd into the space left over. In [Figure 1 (b)](#fig-legend-placement-2), the points spread across the full width, and the legend adds a short strip at the bottom.

## 0.2 Set the position in each library

- In ggplot2, add `theme(legend.position = "bottom")`. Add `legend.title.position = "top"` to the same [`theme()`](https://ggplot2.tidyverse.org/reference/theme.html) call to put the title above the entries, or `guides(color = guide_legend(nrow = 2))` to break the entries into two rows.
- In plotly, set `orientation: "h"` on the layout’s `legend`, which places the legend below the plot ([plotly reference](https://plotly.com/javascript/reference/layout/#layout-legend-orientation)).
- In Observable Plot, `legend: true` on a scale draws the legend above the plot. Instead, draw the plot without it, and put `plot.legend("color")` after the plot ([Plot legends](https://observablehq.com/plot/features/legends)).
- In matplotlib, use `fig.legend(loc="outside lower center", ncols=...)` on a figure made with `layout="constrained"` ([matplotlib legend guide](https://matplotlib.org/stable/users/explain/axes/legend_guide.html)).

## 0.3 Exceptions

A legend can go somewhere else in these cases:

- **Direct labels.** When a label can sit next to each line or group, such as at the end of each line, label the groups on the figure and drop the legend. Readers then do not look back and forth between the data and a key.
- **No groups to name.** A figure with one group, or whose groups its axis or its panel titles already name, needs no legend.
- **An inset legend that covers no data.** A legend inside the plotting area, in a corner with no data, takes neither width nor height. In an interactive figure, the corner must stay empty at every setting of the controls.

For any other exception, say why in a comment next to the code that places the legend.

## 0.4 Differences by format

- **Web pages and ebooks.** The rule applies as stated. Check the figure at the width of a phone screen.
- **Slides.** A slide is wide and short, so a legend below takes height that a slide lacks. A figure drawn only for slides may put its legend beside the plotting area. When one chunk draws the figure for both a web page and its slides, as on this site, keep the legend below.
- **Print and PDF.** A printed page has a fixed width and no phone layout, so the reason for the rule does not apply. A figure drawn only for print may put its legend beside the plotting area, when the plotting area stays wide enough. A book or article that also has a web or ebook edition usually draws each figure once for every edition, so keep the legend below.

# References

Gorman, Kristen B., Tony D. Williams, and William R. Fraser. 2014. “Ecological Sexual Dimorphism and Environmental Variability Within a Community of Antarctic Penguins (Genus *Pygoscelis*).” *PLoS ONE* 9 (3): e90081. <https://doi.org/10.1371/journal.pone.0090081>.

Back to top
