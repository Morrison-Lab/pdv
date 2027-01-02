# Placing Legends

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Published

Last modified: 2027-01-02 02:14:18 (PST)

# 1 Put the legend below the figure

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

# 2 Set the position in each library

- In ggplot2, add `theme(legend.position = "bottom")`. Add `legend.title.position = "top"` to the same [`theme()`](https://ggplot2.tidyverse.org/reference/theme.html) call to put the title above the entries, or `guides(color = guide_legend(nrow = 2))` to break the entries into two rows.
- In plotly, set `orientation: "h"` on the layout’s `legend`, which places the legend below the plot ([plotly reference](https://plotly.com/javascript/reference/layout/#layout-legend-orientation)).
- In Observable Plot, `legend: true` on a scale draws the legend above the plot. Instead, draw the plot without it, and put `plot.legend("color")` after the plot ([Plot legends](https://observablehq.com/plot/features/legends)).
- In matplotlib, use `fig.legend(loc="outside lower center", ncols=...)` on a figure made with `layout="constrained"` ([matplotlib legend guide](https://matplotlib.org/stable/users/explain/axes/legend_guide.html)).

# 3 Exceptions

A legend can go somewhere else in these cases:

- **Direct labels.** When a label can sit next to each line or group, such as at the end of each line, label the groups on the figure and drop the legend. Readers then do not look back and forth between the data and a key.
- **No groups to name.** A figure with one group, or whose groups its axis or its panel titles already name, needs no legend.
- **An inset legend that covers no data.** A legend inside the plotting area, in a corner with no data, takes neither width nor height. In an interactive figure, the corner must stay empty at every setting of the controls.

For any other exception, say why in a comment next to the code that places the legend.

# 4 Differences by format

- **Web pages and ebooks.** The rule applies as stated. Check the figure at the width of a phone screen.
- **Slides.** A slide is wide and short, so a legend below takes height that a slide lacks. A figure drawn only for slides may put its legend beside the plotting area. When one chunk draws the figure for both a web page and its slides, as on this site, keep the legend below.
- **Print and PDF.** A printed page has a fixed width and no phone layout, so the reason for the rule does not apply. A figure drawn only for print may put its legend beside the plotting area, when the plotting area stays wide enough. A book or article that also has a web or ebook edition usually draws each figure once for every edition, so keep the legend below.

# 5 Exercise

> **NOTE:**
>
> **Exercise 1 (Name the lines without a legend)** R’s [`ChickWeight` data](https://stat.ethz.ch/R-manual/R-devel/library/datasets/html/ChickWeight.html) follow the weights of chicks on four diets for 21 days. [Figure 2](#fig-chick-diets-legend) shows the mean weight on each diet, with a legend below the plotting area.
>
> Show R code
>
> ``` downlit
> diet_means <- ChickWeight |>
>   dplyr::summarize(mean_weight = mean(weight), .by = c(Diet, Time))
>
> # Okabe-Ito blue, vermillion, bluish green and reddish purple
> diet_colors <- c("#0072B2", "#D55E00", "#009E73", "#CC79A7")
>
> diet_plot <- diet_means |>
>   ggplot(aes(x = Time, y = mean_weight, color = Diet)) +
>   geom_line(linewidth = 0.8) +
>   expand_limits(y = 0) +
>   scale_color_manual(values = diet_colors) +
>   labs(x = "Age (days)", y = "Mean weight (g)")
>
> diet_plot + theme(legend.position = "bottom")
> ```
>
> [![Line chart of mean chick weight in grams against age in days, with one colored line for each of four diets. A legend below the plotting area names the diets.](legends_files/figure-html/fig-chick-diets-legend-1.png)](legends_files/figure-html/fig-chick-diets-legend-1.png "Figure 2: Mean chick weight by age on four diets, with a legend.")
>
> Figure 2: Mean chick weight by age on four diets, with a legend.
>
> Draw the four lines again, so that a reader can name each line without a legend.

> **NOTE:**
>
> *Solution*. [Figure 3](#fig-chick-diets-labels) puts a label at the end of each line, because the four lines end far enough apart. The horizontal axis runs a few days past the data, which leaves room for the labels.
>
> Show R code
>
> ``` downlit
> last_means <- diet_means |>
>   dplyr::filter(Time == max(Time))
>
> diet_plot +
>   geom_text(
>     data = last_means,
>     aes(label = paste("Diet", Diet)),
>     hjust = 0,
>     nudge_x = 0.4
>   ) +
>   expand_limits(x = 25) +
>   theme(legend.position = "none")
> ```
>
> [![The same line chart with no legend. The name of each diet stands at the right end of its line, in the color of the line. From the top the lines are diets 3, 4, 2 and 1.](legends_files/figure-html/fig-chick-diets-labels-1.png)](legends_files/figure-html/fig-chick-diets-labels-1.png "Figure 3: Mean chick weight by age on four diets, with a label on each line.")
>
> Figure 3: Mean chick weight by age on four diets, with a label on each line.

# Further reading

- [Redundant coding](https://clauswilke.com/dataviz/redundant-coding.html) ([Wilke 2019](#ref-wilke2019)): legend entries in the order that the data appear, and labels on the lines themselves in place of a legend.
- [Legend position](https://ggplot2-book.org/scales-colour.html#sec-legend-layout) ([Wickham et al., n.d.](#ref-wickham3e)): how to move a legend in ggplot2.

# References

Gorman, Kristen B., Tony D. Williams, and William R. Fraser. 2014. “Ecological Sexual Dimorphism and Environmental Variability Within a Community of Antarctic Penguins (Genus *Pygoscelis*).” *PLoS ONE* 9 (3): e90081. <https://doi.org/10.1371/journal.pone.0090081>.

Wickham, Hadley, Danielle Navarro, and Thomas Lin Pedersen. n.d. *Ggplot2: Elegant Graphics for Data Analysis (3e)*. Online work in progress for the third edition of the book published by Springer. <https://ggplot2-book.org/>.

Wilke, Claus O. 2019. *Fundamentals of Data Visualization*. Online edition of the book published by O’Reilly Media. <https://clauswilke.com/dataviz/>.

Back to top
