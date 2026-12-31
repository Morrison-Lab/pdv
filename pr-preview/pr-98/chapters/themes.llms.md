# Choosing a ggplot2 Theme

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Published

Last modified: 2026-12-31 14:11:27 (PST)

# 1 Separate the theme from the data

A ggplot2 theme sets every part of a figure that does not show data: the background, the grid lines, the axis lines and ticks, the fonts and their sizes, and where the legend goes ([Wickham 2016](#ref-wickham2016ggplot2)). Changing the theme changes none of the data, the scales or the geoms.

ggplot2 ships with several complete themes, each a function whose name starts with `theme_`. [`theme_grey()`](https://ggplot2.tidyverse.org/reference/ggtheme.html) is the default. [`theme_bw()`](https://ggplot2.tidyverse.org/reference/ggtheme.html), [`theme_linedraw()`](https://ggplot2.tidyverse.org/reference/ggtheme.html), [`theme_light()`](https://ggplot2.tidyverse.org/reference/ggtheme.html), [`theme_dark()`](https://ggplot2.tidyverse.org/reference/ggtheme.html), [`theme_minimal()`](https://ggplot2.tidyverse.org/reference/ggtheme.html), [`theme_classic()`](https://ggplot2.tidyverse.org/reference/ggtheme.html) and [`theme_void()`](https://ggplot2.tidyverse.org/reference/ggtheme.html) are the others ([ggplot2 reference: complete themes](https://ggplot2.tidyverse.org/reference/ggtheme.html)).

> **NOTE:**
>
> **Example 1 (The same scatterplot in four complete themes)** Each panel plots the body mass of the penguins in R’s `penguins` data ([Gorman et al. 2014](#ref-penguins)) against their flipper length, with a different complete theme.
>
> Show R code
>
> ``` downlit
> library(ggplot2)
>
> base_plot <- ggplot(penguins, aes(x = flipper_len, y = body_mass)) +
>   geom_point(na.rm = TRUE) +
>   labs(x = "Flipper length (mm)", y = "Body mass (g)")
>
> base_plot + theme_grey()
> base_plot + theme_bw()
> base_plot + theme_minimal()
> base_plot + theme_classic()
> ```
>
> [![Scatterplot of penguin body mass in grams against flipper length in millimeters, on a grey background with white grid lines.](themes_files/figure-html/fig-complete-themes-1.png)](themes_files/figure-html/fig-complete-themes-1.png "Figure 1 (a): theme_grey(), the default")
>
> \(a\) [`theme_grey()`](https://ggplot2.tidyverse.org/reference/ggtheme.html), the default
>
> [![The same scatterplot on a white background with grey grid lines and a dark border around the plotting area.](themes_files/figure-html/fig-complete-themes-2.png)](themes_files/figure-html/fig-complete-themes-2.png "Figure 1 (b): theme_bw()")
>
> \(b\) [`theme_bw()`](https://ggplot2.tidyverse.org/reference/ggtheme.html)
>
> [![The same scatterplot on a white background with light grey grid lines, and no border or axis lines.](themes_files/figure-html/fig-complete-themes-3.png)](themes_files/figure-html/fig-complete-themes-3.png "Figure 1 (c): theme_minimal()")
>
> \(c\) [`theme_minimal()`](https://ggplot2.tidyverse.org/reference/ggtheme.html)
>
> [![The same scatterplot on a white background with no grid lines, and black axis lines along the bottom and left.](themes_files/figure-html/fig-complete-themes-4.png)](themes_files/figure-html/fig-complete-themes-4.png "Figure 1 (d): theme_classic()")
>
> \(d\) [`theme_classic()`](https://ggplot2.tidyverse.org/reference/ggtheme.html)
>
> Figure 1: Body mass against flipper length, in four complete themes.

# 2 Pick one theme and set it once

Use one theme for every figure in a document, so that figures differ only in what they show. Set it once, near the top of the document, with [`theme_set()`](https://ggplot2.tidyverse.org/reference/get_theme.html), rather than adding a theme to each plot:

``` downlit
ggplot2::theme_set(ggplot2::theme_bw())
```

Every plot drawn after that call uses the theme, and a plot can still override it.

# 3 Size the text for where the figure goes

Each complete theme takes a `base_size` argument, the font size in points that its text sizes are scaled from. The default is 11. Pick `base_size` for where the figure will be shown, since the same figure is read at different sizes:

- **Web pages and documents.** The default suits a figure drawn at about the width of the text.
- **Slides.** Readers sit far from the screen, so raise `base_size`, for example `theme_bw(base_size = 18)`, and check the smallest text from the back of the room.
- **Print.** A figure shrunk to fit a column shrinks its text too, so check the text size at the printed size, not on the screen.

# 4 Adjust parts of a theme with `theme()`

[`theme()`](https://ggplot2.tidyverse.org/reference/theme.html) changes single elements of the current theme and leaves the rest alone. Add it after the complete theme, or the complete theme replaces its changes.

> **NOTE:**
>
> **Example 2 (Moving the legend below a themed plot)** Each point is one penguin, placed by flipper length and body mass and colored by species. The code uses [`theme_bw()`](https://ggplot2.tidyverse.org/reference/ggtheme.html) and then moves the legend below the plotting area, with its title above its entries, as the [Placing Legends](../chapters/legends.llms.md) page recommends.
>
> Show R code
>
> ``` downlit
> # Okabe-Ito blue, vermilion and bluish green (see the colors chapter)
> species_colors <- c("#0072B2", "#D55E00", "#009E73")
>
> ggplot(penguins, aes(x = flipper_len, y = body_mass, color = species)) +
>   geom_point(na.rm = TRUE) +
>   scale_color_manual(values = species_colors) +
>   labs(x = "Flipper length (mm)", y = "Body mass (g)", color = "Species") +
>   theme_bw() +
>   theme(legend.position = "bottom", legend.title.position = "top")
> ```
>
> [![Scatterplot of penguin body mass in grams against flipper length in millimeters, colored by species, on a white background with grey grid lines. The species legend sits below the plotting area, its title above one row of entries.](themes_files/figure-html/fig-theme-adjust-1.png)](themes_files/figure-html/fig-theme-adjust-1.png "Figure 2: Body mass against flipper length by species, in theme_bw() with the legend below.")
>
> Figure 2: Body mass against flipper length by species, in [`theme_bw()`](https://ggplot2.tidyverse.org/reference/ggtheme.html) with the legend below.

# 5 Themes from other packages

Packages extend ggplot2 with more themes. The `ggthemes` package ([Arnold 2026](#ref-ggthemes)) adds themes and color scales that copy the look of plots in *The Economist*, *The Wall Street Journal*, Stata and Excel, among others. The gallery [All Your Figure Are Belong To Us](https://yutannihilation.github.io/allYourFigureAreBelongToUs/) collects the example figures from the help pages of many ggplot2 extension packages, `ggthemes` among them. Before you adopt a theme from a package, check that its colors pass the tests on the [Choosing Colors](../chapters/colors.llms.md) page.

# 6 Learn from a house style: `bbplot`

The BBC News data team publishes its ggplot2 house style as the R package [`bbplot`](https://github.com/bbc/bbplot) ([Stylianou et al. 2019](#ref-bbplot)), which is on GitHub, not CRAN. It has two functions:

- `bbc_style()` is one [`theme()`](https://ggplot2.tidyverse.org/reference/theme.html) call wrapped in a function, so adding it to any plot applies the whole style.
- `finalise_plot()` adds a source line and a logo below the plot, and saves it as a PNG, 640 by 450 pixels unless you set another size.

Two of its choices carry over to notes, slides and reports:

- **Keep a style in one function.** A function that returns your [`theme()`](https://ggplot2.tidyverse.org/reference/theme.html) settings, set once with [`theme_set()`](https://ggplot2.tidyverse.org/reference/get_theme.html), keeps every figure in a project alike, and a change to the style is one edit.
- **Draw few grid lines.** `bbc_style()` drops the minor grid lines and the vertical major ones, and keeps light horizontal lines to read values against.

Two choices fit a news graphic but not a figure in notes or a paper:

- **It removes the axis titles and the legend title.** A news graphic states what it shows in its headline and subtitle. A figure in notes or a paper is read with only its caption, so keep the titles that name each variable.
- **It fixes the font and the text sizes.** Helvetica at 18 to 28 points suits a 640-pixel web graphic; `base_size` sizes the text for where your figure goes instead (see [Size the text for where the figure goes](#size-the-text-for-where-the-figure-goes)).

# 7 Exercise

> **NOTE:**
>
> **Exercise 1 (Find why a legend ignores [`theme()`](https://ggplot2.tidyverse.org/reference/theme.html))** The code for [Figure 3](#fig-theme-order) asks for a legend below the plotting area, but the figure has its legend at the right.
>
> Show R code
>
> ``` downlit
> species_plot <- base_plot +
>   aes(color = species) +
>   scale_color_manual(values = species_colors) +
>   labs(color = "Species")
>
> species_plot +
>   theme(legend.position = "bottom") +
>   theme_bw()
> ```
>
> [![Scatterplot of penguin body mass in grams against flipper length in millimeters, colored by species, on a white background with grey grid lines. The species legend sits to the right of the plotting area.](themes_files/figure-html/fig-theme-order-1.png)](themes_files/figure-html/fig-theme-order-1.png "Figure 3: Body mass against flipper length by species, with the legend at the right.")
>
> Figure 3: Body mass against flipper length by species, with the legend at the right.
>
> Explain why the legend is not below the plotting area.

> **NOTE:**
>
> *Solution*. ggplot2 applies the two themes in the order the code adds them. [`theme_bw()`](https://ggplot2.tidyverse.org/reference/ggtheme.html) is a complete theme, which sets every element, the legend’s position included. It comes second, so it replaces the position that [`theme()`](https://ggplot2.tidyverse.org/reference/theme.html) set. [Figure 4](#fig-theme-order-fixed) adds the complete theme first.
>
> Show R code
>
> ``` downlit
> species_plot +
>   theme_bw() +
>   theme(legend.position = "bottom")
> ```
>
> [![The same scatterplot with the species legend below the plotting area.](themes_files/figure-html/fig-theme-order-fixed-1.png)](themes_files/figure-html/fig-theme-order-fixed-1.png "Figure 4: Body mass against flipper length by species, with the legend below.")
>
> Figure 4: Body mass against flipper length by species, with the legend below.

# Further reading

- [Balance the data and the context](https://clauswilke.com/dataviz/balance-data-context.html) ([Wilke 2019](#ref-wilke2019)): how much grid, frame, and background a figure needs.
- [Dynamic and customized data graphics](https://mdsr-book.github.io/mdsr2e/ch-vizIII.html) ([Baumer et al. 2021](#ref-baumer2021mdsr)): a chapter on interactive graphics, Shiny apps, and how to customize a ggplot2 theme. The authors also have a [draft of the third edition](https://mdsr-book.github.io/mdsr3e/) online.
- [Themes](https://ggplot2-book.org/themes.html) ([Wickham et al., n.d.](#ref-wickham3e)): each part of a ggplot2 figure that a theme sets.

# References

Arnold, Jeffrey B. 2026. *Ggthemes: Extra Themes, Scales and Geoms for ’Ggplot2’*. <https://doi.org/10.32614/CRAN.package.ggthemes>.

Baumer, Benjamin S., Daniel T. Kaplan, and Nicholas J. Horton. 2021. *Modern Data Science with R*. 2nd ed. Chapman; Hall/CRC. <https://doi.org/10.1201/9780429200717>.

Gorman, Kristen B., Tony D. Williams, and William R. Fraser. 2014. “Ecological Sexual Dimorphism and Environmental Variability Within a Community of Antarctic Penguins (Genus *Pygoscelis*).” *PLoS ONE* 9 (3): e90081. <https://doi.org/10.1371/journal.pone.0090081>.

Stylianou, Nassos, Clara Guibourg, Will Dahlgreen, Robert Cuffe, Tom Calver, and Ransome Mpini. 2019. *Bbplot: Making Ggplot Graphics in BBC News Style*. <https://github.com/bbc/bbplot>.

Wickham, Hadley. 2016. *Ggplot2: Elegant Graphics for Data Analysis*. Springer-Verlag New York. <https://doi.org/10.1007/978-3-319-24277-4>.

Wickham, Hadley, Danielle Navarro, and Thomas Lin Pedersen. n.d. *Ggplot2: Elegant Graphics for Data Analysis (3e)*. Online work in progress for the third edition of the book published by Springer. <https://ggplot2-book.org/>.

Wilke, Claus O. 2019. *Fundamentals of Data Visualization*. Online edition of the book published by O’Reilly Media. <https://clauswilke.com/dataviz/>.

Back to top
