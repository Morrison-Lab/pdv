# Quick Plots with tinyplot

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Published

Last modified: 2026-12-31 10:01:42 (PST)

# 1 Extend base R graphics with tinyplot

`tinyplot` ([McDermott et al. 2026](#ref-tinyplot)) is an R package that extends R’s built-in `graphics` package. As of version 0.8.1, it depends only on packages that ship with R, so a script that uses it installs one package and nothing else. It adds what base graphics leaves to the user:

- a formula interface that splits the data into groups, with `y ~ x | group`;
- a legend drawn from the groups automatically, inside or outside the plotting area;
- facets, with `facet = ~ variable`;
- themes, set once with [`tinytheme()`](https://grantmcdermott.com/tinyplot/man/tinytheme.html), that apply to every plot after them.

The package’s website, [grantmcdermott.com/tinyplot](https://grantmcdermott.com/tinyplot/), has a tutorial and a gallery of plot types.

# 2 Draw a grouped scatterplot

[`tinyplot()`](https://grantmcdermott.com/tinyplot/man/tinyplot.html) takes a formula and a data frame. The variable after `|` colors the points and builds the legend. `legend = "bottom!"` puts the legend below the plotting area; the trailing `!` places it outside the plotting area, as the [Placing Legends](../chapters/legends.llms.md) page recommends.

> **NOTE:**
>
> **Example 1 (A grouped scatterplot in the default theme)** Each point is one penguin in R’s `penguins` data ([Gorman et al. 2014](#ref-penguins)), placed by flipper length and body mass, and colored by species with three Okabe-Ito colors ([Okabe and Ito 2008](#ref-okabe2008)).
>
> Show R code
>
> ``` downlit
> library(tinyplot)
>
> # Okabe-Ito blue, vermilion and bluish green (see the colors chapter)
> species_colors <- c("#0072B2", "#D55E00", "#009E73")
>
> tinyplot(
>   body_mass ~ flipper_len | species,
>   data = penguins,
>   palette = species_colors,
>   legend = legend("bottom!", title = "Species"),
>   xlab = "Flipper length (mm)",
>   ylab = "Body mass (g)"
> )
> ```
>
> [![Scatterplot of penguin body mass in grams against flipper length in millimeters, with open circles colored by species. The plotting area is short and wide, the y-axis numbers are rotated to read upward, and the legend sits below the axis title.](tinyplot_files/figure-html/fig-tinyplot-default-1.png)](tinyplot_files/figure-html/fig-tinyplot-default-1.png "Figure 1: Body mass against flipper length by species, in tinyplot’s default theme.")
>
> Figure 1: Body mass against flipper length by species, in tinyplot’s default theme.

# 3 Set a theme once with `tinytheme()`

The default theme keeps base R’s wide margins and its y-axis numbers rotated to read upward. [`tinytheme()`](https://grantmcdermott.com/tinyplot/man/tinytheme.html) sets a theme for every plot that follows, as `theme_set()` does in ggplot2; [`tinytheme()`](https://grantmcdermott.com/tinyplot/man/tinytheme.html) with no argument restores the default. The [`tinytheme()`](https://grantmcdermott.com/tinyplot/man/tinytheme.html) help page lists the themes and what each changes. Some themes also change the default colors: `"clean"` uses the Tableau 10 palette, and `"classic"` uses Okabe-Ito, so pass `palette` yourself when the colors matter.

> **NOTE:**
>
> **Example 2 (The grouped scatterplot in the clean theme)** The same call as in [Example 1](#exm-tinyplot-default), after `tinytheme("clean")`.
>
> Show R code
>
> ``` downlit
> tinytheme("clean")
>
> tinyplot(
>   body_mass ~ flipper_len | species,
>   data = penguins,
>   palette = species_colors,
>   legend = legend("bottom!", title = "Species"),
>   xlab = "Flipper length (mm)",
>   ylab = "Body mass (g)"
> )
>
> tinytheme()
> ```
>
> [![The same scatterplot with filled points, light dotted grid lines, horizontal y-axis numbers, and a taller plotting area. The species legend sits below the plotting area, its title above one row of entries.](tinyplot_files/figure-html/fig-tinyplot-clean-1.png)](tinyplot_files/figure-html/fig-tinyplot-clean-1.png "Figure 2: Body mass against flipper length by species, in tinyplot’s clean theme.")
>
> Figure 2: Body mass against flipper length by species, in tinyplot’s clean theme.

# 4 Choose between tinyplot and ggplot2

Use `tinyplot` where a script should not depend on ggplot2, or where it already draws with base graphics: [`tinyplot()`](https://grantmcdermott.com/tinyplot/man/tinyplot.html) draws on the current base graphics device, so base functions such as [`abline()`](https://rdrr.io/r/graphics/abline.html) and [`text()`](https://rdrr.io/r/graphics/text.html) can add to its plots. Use ggplot2 where you need its extension packages, or a plot built up from many layers. Either way, choose colors that pass the tests on the [Choosing Colors](../chapters/colors.llms.md) page.

# 5 Exercise

> **NOTE:**
>
> **Exercise 1 (Split a scatterplot by island)** [Figure 2](#fig-tinyplot-clean) puts the penguins of all three islands in one plotting area.
>
> Draw the scatterplot with [`tinyplot()`](https://grantmcdermott.com/tinyplot/man/tinyplot.html) again, with one panel for each island.

> **NOTE:**
>
> *Solution*. [Figure 3](#fig-tinyplot-islands) adds `facet = ~ island` to the call.
>
> Show R code
>
> ``` downlit
> tinytheme("clean")
>
> tinyplot(
>   body_mass ~ flipper_len | species,
>   facet = ~ island,
>   data = penguins,
>   palette = species_colors,
>   legend = legend("bottom!", title = "Species"),
>   xlab = "Flipper length (mm)",
>   ylab = "Body mass (g)"
> )
>
> tinytheme()
> ```
>
> [![Three scatterplots of penguin body mass in grams against flipper length in millimeters, one for each island, on the same axes. Biscoe has Adelie and Gentoo penguins, Dream has Adelie and Chinstrap penguins, and Torgersen has only Adelie penguins. One legend sits below the panels.](tinyplot_files/figure-html/fig-tinyplot-islands-1.png)](tinyplot_files/figure-html/fig-tinyplot-islands-1.png "Figure 3: Body mass against flipper length by species, for each island.")
>
> Figure 3: Body mass against flipper length by species, for each island.
>
> The panels show what the single plotting area hides: Adelie penguins live on all three islands, and each of the other two species lives on one.

# Further reading

- [Choosing the right visualization software](https://clauswilke.com/dataviz/choosing-visualization-software.html) ([Wilke 2019](#ref-wilke2019)): what a tool should do while you explore data, and what it should do for the figure you publish.

# References

Gorman, Kristen B., Tony D. Williams, and William R. Fraser. 2014. “Ecological Sexual Dimorphism and Environmental Variability Within a Community of Antarctic Penguins (Genus *Pygoscelis*).” *PLoS ONE* 9 (3): e90081. <https://doi.org/10.1371/journal.pone.0090081>.

McDermott, Grant, Vincent Arel-Bundock, and Achim Zeileis. 2026. *tinyplot: Lightweight Extension of the Base r Graphics System*. <https://doi.org/10.32614/CRAN.package.tinyplot>.

Okabe, Masataka, and Kei Ito. 2008. *Color Universal Design (CUD): How to Make Figures and Presentations That Are Friendly to Colorblind People*. <https://jfly.uni-koeln.de/color/>.

Wilke, Claus O. 2019. *Fundamentals of Data Visualization*. Online edition of the book published by O’Reilly Media. <https://clauswilke.com/dataviz/>.

Back to top
