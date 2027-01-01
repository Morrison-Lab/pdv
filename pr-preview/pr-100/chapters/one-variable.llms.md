# Plotting One Variable

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Published

Last modified: 2026-12-31 22:06:52 (PST)

# 1 Match the plot to the variable

- **[Categorical variable](https://morrison-lab.github.io/sds/data.html#def-categorical-var):** draw a [bar chart](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-bar-chart).
- **[Continuous variable](https://morrison-lab.github.io/sds/data.html#def-continuous-var):** draw a [histogram](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-histogram) or a [density plot](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-density-plot).
- **Continuous variable in several groups:** draw one histogram or density plot for each group, or a [box plot](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-boxplot) for each group when there are too many groups for separate plots.

Each plot of a continuous variable leaves something out. A setting that you choose decides what it leaves out. Try more than one setting before you trust the shape you see.

# 2 Compare several bin widths

A [histogram](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-histogram) hides whatever happens inside one [bin](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-bin). The default number of bins does not depend on the shape of the data: it is [30 in ggplot2](https://ggplot2.tidyverse.org/reference/geom_histogram.html) and [10 in matplotlib](https://matplotlib.org/stable/api/_as_gen/matplotlib.axes.Axes.hist.html). Set the bin width yourself, and draw the histogram with a narrow bin and with a wide one.

> **NOTE:**
>
> **Example 1 (Eruptions of a geyser in wide and narrow bins)**  
>
> `data/faithful.csv` gives the length, in minutes, of 272 eruptions of the Old Faithful geyser. It holds R’s [`faithful` data](https://stat.ethz.ch/R-manual/R-devel/library/datasets/html/faithful.html), a version of the data in Azzalini and Bowman ([1990](#ref-azzalini1990)). [Figure 1](#fig-eruption-bins) and [Figure 2](#fig-eruption-bins-python) show the lengths in [bins](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-bin) of two widths: 2 minutes and 0.25 minutes. We chose 2 minutes because it is a round number. We chose 0.25 minutes because it is much shorter than most eruptions.
>
> ## R
>
> Show R code
>
> ``` downlit
> library(ggplot2)
> eruptions <- readr::read_csv("data/faithful.csv", show_col_types = FALSE)
>
> eruption_plot <- eruptions |>
>   ggplot(aes(x = eruptions)) +
>   expand_limits(x = 0) +
>   labs(x = "Eruption length (minutes)", y = "Number of eruptions")
>
> eruption_plot +
>   geom_histogram(
>     binwidth = 2, boundary = 0, closed = "left", color = "white"
>   )
>
> eruption_plot +
>   geom_histogram(
>     binwidth = 0.25, boundary = 0, closed = "left", color = "white"
>   )
> ```
>
> [![Histogram of eruption length with three bars that rise from left to right, so the longest eruptions look like the usual ones.](one-variable_files/figure-html/fig-eruption-bins-1.png)](one-variable_files/figure-html/fig-eruption-bins-1.png "Figure 1 (a): Bins 2 minutes wide")
>
> \(a\) Bins 2 minutes wide
>
> [![Histogram of the same lengths with narrow bars. One group of bars peaks near 2 minutes, a taller group peaks near 4.5 minutes, and almost no eruptions last about 3 minutes.](one-variable_files/figure-html/fig-eruption-bins-2.png)](one-variable_files/figure-html/fig-eruption-bins-2.png "Figure 1 (b): Bins 0.25 minutes wide")
>
> \(b\) Bins 0.25 minutes wide
>
> Figure 1: Lengths of 272 eruptions of Old Faithful.
>
> ## Python
>
> Show R code
>
> ``` python
> import matplotlib.pyplot as plt
> import numpy as np
> import pandas as pd
>
> eruptions = pd.read_csv("data/faithful.csv")["eruptions"]
>
> fig, axes = plt.subplots(ncols=2, figsize=(7, 3.5), layout="constrained")
> for ax, width in zip(axes, [2, 0.25], strict=True):
>     edges = np.arange(0, 6 + width, width)
>     bars = ax.hist(eruptions, bins=edges, edgecolor="white")
>     label = ax.set_xlabel("Eruption length (minutes)")
>     label = ax.set_ylabel("Number of eruptions")
> plt.show()
> ```
>
> [![Two histograms of eruption length side by side. The left one has three bars that rise from left to right. The right one has two groups of narrow bars, one near 2 minutes and a taller one near 4.5 minutes, with almost no eruptions near 3 minutes.](one-variable_files/figure-html/fig-eruption-bins-python-1.png)](one-variable_files/figure-html/fig-eruption-bins-python-1.png "Figure 2: Lengths of 272 eruptions of Old Faithful, in bins 2 minutes wide (left) and 0.25 minutes wide (right).")
>
> Figure 2: Lengths of 272 eruptions of Old Faithful, in bins 2 minutes wide (left) and 0.25 minutes wide (right).
>
> - In the wide bins ([Figure 1 (a)](#fig-eruption-bins-1), and the left panel of [Figure 2](#fig-eruption-bins-python)), the bars rise from left to right, as if longer eruptions were always more common.
> - In the narrow bins ([Figure 1 (b)](#fig-eruption-bins-2), and the right panel of [Figure 2](#fig-eruption-bins-python)), the eruptions form two groups, short ones near 2 minutes and long ones near 4.5 minutes.
>
> The wide bin from 2 to 4 minutes covers the gap between the groups.

# 3 Match the bin width to the rounding

Measurements are often rounded, for example to a whole number or to an even one. Make the width of a [bin](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-bin) a multiple of the step between rounded values. Otherwise some bins hold more of the possible values than others do, and their bars are taller for that reason alone.

> **NOTE:**
>
> **Example 2 (Blood pressures recorded as even numbers)**  
>
> `data/wcgs.csv` gives the systolic blood pressure (`sbp`) of 3154 men, in millimeters of mercury (mmHg), from the Western Collaborative Group Study ([Rosenman et al. 1975](#ref-rosenman1975coronary)). All but 8 of the pressures are even numbers. [Figure 3](#fig-pressure-bins) and [Figure 4](#fig-pressure-bins-python) show them in [bins](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-bin) 5 mmHg wide and in bins 10 mmHg wide. Only the second width is a multiple of the step of 2 mmHg. We chose these two widths because both are round numbers.
>
> ## R
>
> Show R code
>
> ``` downlit
> wcgs <- readr::read_csv("data/wcgs.csv", show_col_types = FALSE)
>
> pressure_plot <- wcgs |>
>   ggplot(aes(x = sbp)) +
>   expand_limits(x = 0) +
>   labs(x = "Systolic blood pressure (mmHg)", y = "Number of men")
>
> pressure_plot +
>   geom_histogram(binwidth = 5, boundary = 0, closed = "left")
>
> pressure_plot +
>   geom_histogram(binwidth = 10, boundary = 0, closed = "left")
> ```
>
> [![Histogram of systolic blood pressure whose bars alternate between tall and short, like the teeth of a saw.](one-variable_files/figure-html/fig-pressure-bins-3.png)](one-variable_files/figure-html/fig-pressure-bins-3.png "Figure 3 (a): Bins 5 mmHg wide")
>
> \(a\) Bins 5 mmHg wide
>
> [![Histogram of the same pressures with bars that rise to one peak between 120 and 130 and then fall steadily, with a long right tail.](one-variable_files/figure-html/fig-pressure-bins-4.png)](one-variable_files/figure-html/fig-pressure-bins-4.png "Figure 3 (b): Bins 10 mmHg wide")
>
> \(b\) Bins 10 mmHg wide
>
> Figure 3: Systolic blood pressures of 3154 men.
>
> ## Python
>
> Show R code
>
> ``` python
> # `np`, `pd` and `plt` come from the first example
> pressures = pd.read_csv("data/wcgs.csv")["sbp"]
>
> fig, axes = plt.subplots(ncols=2, figsize=(7, 3.5), layout="constrained")
> for ax, width in zip(axes, [5, 10], strict=True):
>     edges = np.arange(0, 240 + width, width)
>     bars = ax.hist(pressures, bins=edges)
>     label = ax.set_xlabel("Systolic blood pressure (mmHg)")
>     label = ax.set_ylabel("Number of men")
> plt.show()
> ```
>
> [![Two histograms of systolic blood pressure side by side. In the left one the bars alternate between tall and short. In the right one they rise to one peak between 120 and 130 and then fall steadily.](one-variable_files/figure-html/fig-pressure-bins-python-1.png)](one-variable_files/figure-html/fig-pressure-bins-python-1.png "Figure 4: Systolic blood pressures of 3154 men, in bins 5 mmHg wide (left) and 10 mmHg wide (right).")
>
> Figure 4: Systolic blood pressures of 3154 men, in bins 5 mmHg wide (left) and 10 mmHg wide (right).
>
> A bin 5 mmHg wide holds three even numbers (120, 122, 124) or two (126, 128). So the bars of [Figure 3 (a)](#fig-pressure-bins-1) and of the left panel of [Figure 4](#fig-pressure-bins-python) alternate between tall and short, though the men’s blood pressures do not. A bin 10 mmHg wide always holds five even numbers, and the alternation is gone from [Figure 3 (b)](#fig-pressure-bins-2) and from the right panel of [Figure 4](#fig-pressure-bins-python).

# 4 Check a box plot against a histogram

A [box plot](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-boxplot) shows the [median](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-sample-median) and the [quartiles](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-quartiles) of a variable, not where its values gather. Two variables with different shapes can have the same box plot. Draw a [histogram](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-histogram) first, and use box plots to compare groups once you know that each group has a single peak.

> **NOTE:**
>
> **Example 3 (A box plot that covers a gap)**  
>
> The [histograms](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-histogram) in [an earlier example](#exm-eruption-bins) show two groups among 272 eruptions of the Old Faithful geyser, whose lengths are in `data/faithful.csv`. A [box plot](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-boxplot) of these lengths hides the two groups.
>
> ## R
>
> Show R code
>
> ``` downlit
> # `eruptions` was read in the first example
> eruptions |>
>   ggplot(aes(x = eruptions, y = "")) +
>   geom_boxplot() +
>   expand_limits(x = 0) +
>   labs(x = "Eruption length (minutes)", y = NULL) +
>   theme(axis.ticks.y = element_blank())
> ```
>
> [![Horizontal box plot of eruption length. The box runs from about 2.2 to 4.5 minutes with the median at 4 minutes, and the whiskers reach 1.6 and 5.1 minutes. Nothing in the plot shows two groups.](one-variable_files/figure-html/fig-eruption-box-3.png)](one-variable_files/figure-html/fig-eruption-box-3.png "Figure 5: Box plot of the lengths of 272 eruptions of Old Faithful.")
>
> Figure 5: Box plot of the lengths of 272 eruptions of Old Faithful.
>
> ## Python
>
> Show R code
>
> ``` python
> # `eruptions` and `plt` come from the first example
> fig, ax = plt.subplots(figsize=(5, 2), layout="constrained")
> box = ax.boxplot(eruptions, orientation="horizontal", widths=0.5)
> limits = ax.set_xlim(left=0)
> ticks = ax.set_yticks([])
> label = ax.set_xlabel("Eruption length (minutes)")
> plt.show()
> ```
>
> [![Horizontal box plot of eruption length. The box runs from about 2.2 to 4.5 minutes with the median at 4 minutes, and the whiskers reach 1.6 and 5.1 minutes. Nothing in the plot shows two groups.](one-variable_files/figure-html/fig-eruption-box-python-1.png)](one-variable_files/figure-html/fig-eruption-box-python-1.png "Figure 6: Box plot of the lengths of 272 eruptions of Old Faithful, drawn in Python.")
>
> Figure 6: Box plot of the lengths of 272 eruptions of Old Faithful, drawn in Python.
>
> The box in [Figure 5](#fig-eruption-box) and [Figure 6](#fig-eruption-box-python) runs from about 2.2 to 4.5 minutes, as if eruptions of 3 minutes were typical. Only 12 of the 272 eruptions last between 2.5 and 3.5 minutes.

# 5 Vary the bandwidth of a density plot

The [bandwidth](#def-bandwidth) of a [density plot](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-density-plot) has the same effect as the width of a [bin](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-bin) in a [histogram](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-histogram). A narrow bandwidth shows noise, and a wide one hides the shape.

> **NOTE:**
>
> **Definition 1 (Bandwidth)**  
>
> The curve of a [density plot](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-density-plot) is the average of many [Gaussian](https://morrison-lab.github.io/pds/random-variables.html#def-normal) densities, one centered at each observation. The **bandwidth** of the plot is the [standard deviation](https://morrison-lab.github.io/pds/variance-covariance.html#def-sd) of each of those Gaussian densities.

> **NOTE:**
>
> **Example 4 (Eruption lengths under three bandwidths)** [An earlier example](#exm-eruption-bins) read the lengths of 272 eruptions of the Old Faithful geyser from `data/faithful.csv`. [Figure 7](#fig-eruption-bandwidth) and [Figure 8](#fig-eruption-bandwidth-python) estimate the density of these lengths three times, with a different [bandwidth](#def-bandwidth) each time.
>
> ## R
>
> Show R code
>
> ``` downlit
> # `eruptions` was read in the first example
> bandwidths <- c(0.05, 0.3, 1)
> lengths <- seq(0, 8, by = 0.01)
> observed <- eruptions$eruptions
> curves <- tidyr::expand_grid(bandwidth = bandwidths, length = lengths) |>
>   dplyr::rowwise() |>
>   dplyr::mutate(density = mean(dnorm(length, observed, bandwidth)))
>
> curves |>
>   ggplot(aes(x = length, y = density)) +
>   geom_line() +
>   facet_wrap(vars(bandwidth), labeller = label_both) +
>   labs(x = "Eruption length (minutes)", y = "Density (per minute)")
> ```
>
> [![Three density curves of eruption length, one panel for each bandwidth. With bandwidth 0.05 the curve has many narrow spikes. With 0.3 it has two smooth peaks, near 2 and 4.4 minutes. With 1 it has one broad peak near 4 minutes.](one-variable_files/figure-html/fig-eruption-bandwidth-3.png)](one-variable_files/figure-html/fig-eruption-bandwidth-3.png "Figure 7: Density of eruption length under three bandwidths, in minutes.")
>
> Figure 7: Density of eruption length under three bandwidths, in minutes.
>
> ## Python
>
> Show R code
>
> ``` python
> # `eruptions`, `np` and `plt` come from the first example
> from scipy.stats import norm
>
> lengths = np.arange(0, 8, 0.01)
> fig, axes = plt.subplots(
>     ncols=3, sharey=True, figsize=(7, 3), layout="constrained"
> )
> for ax, bandwidth in zip(axes, [0.05, 0.3, 1], strict=True):
>     parts = norm.pdf(lengths[:, None], loc=eruptions, scale=bandwidth)
>     curve = parts.mean(axis=1)
>     line = ax.plot(lengths, curve, color="black")
>     title = ax.set_title(f"bandwidth: {bandwidth}")
>     label = ax.set_xlabel("Eruption length (minutes)")
> label = axes[0].set_ylabel("Density (per minute)")
> plt.show()
> ```
>
> [![Three density curves of eruption length, one panel for each bandwidth. With bandwidth 0.05 the curve has many narrow spikes. With 0.3 it has two smooth peaks, near 2 and 4.4 minutes. With 1 it has one broad peak near 4 minutes.](one-variable_files/figure-html/fig-eruption-bandwidth-python-1.png)](one-variable_files/figure-html/fig-eruption-bandwidth-python-1.png "Figure 8: Density of eruption length under three bandwidths, in minutes, drawn in Python.")
>
> Figure 8: Density of eruption length under three bandwidths, in minutes, drawn in Python.
>
> - With a bandwidth of 0.05 minutes, the curve has many small peaks.
> - With a bandwidth of 0.3 minutes, it shows the two groups.
> - With a bandwidth of 1 minute, the two groups merge into one peak. The curve also gives some density to eruptions of less than 1 minute, though none of the 272 was that short.
>
> The code averages the [Gaussian](https://morrison-lab.github.io/pds/random-variables.html#def-normal) densities itself. In R, `geom_density(bw = 0.3)` draws the middle curve in one step, but only from the shortest eruption to the longest.

# 6 Exercise

> **NOTE:**
>
> **Exercise 1 (Earthquake magnitudes in bins 0.25 wide)** R’s [`quakes` data](https://stat.ethz.ch/R-manual/R-devel/library/datasets/html/quakes.html) give the magnitudes of 1000 earthquakes near Fiji, recorded to one decimal place. [Figure 9](#fig-quake-bins) shows them in [bins](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-bin) 0.25 wide.
>
> Show R code
>
> ``` downlit
> quake_plot <- quakes |>
>   ggplot(aes(x = mag)) +
>   labs(x = "Magnitude", y = "Number of earthquakes")
>
> quake_plot +
>   geom_histogram(
>     binwidth = 0.25, boundary = 4, closed = "left", color = "white"
>   )
> ```
>
> [![Histogram of earthquake magnitude from 4 to 6.5. The first two bars are about equal, the third is much taller, and the next two are equal and much shorter.](one-variable_files/figure-html/fig-quake-bins-3.png)](one-variable_files/figure-html/fig-quake-bins-3.png "Figure 9: Magnitudes of 1000 earthquakes near Fiji, in bins 0.25 wide.")
>
> Figure 9: Magnitudes of 1000 earthquakes near Fiji, in bins 0.25 wide.
>
> Draw the [histogram](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-histogram) again, so that each bin holds the same number of the possible values.

> **NOTE:**
>
> *Solution*. R’s `quakes` data give each earthquake’s magnitude to one decimal place. Two neighboring magnitudes are therefore 0.1 apart, so a [bin](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-bin) 0.25 wide holds three of them (4.0, 4.1, 4.2) or two (4.3, 4.4). We chose a width of 0.2 for [Figure 10](#fig-quake-bins-even), because it is twice the step: each bin then holds two recorded magnitudes. The first bin starts halfway between two possible values, so no recorded magnitude falls on the edge of a bin.
>
> Show R code
>
> ``` downlit
> quake_plot +
>   geom_histogram(binwidth = 0.2, boundary = 3.95, color = "white")
> ```
>
> [![Histogram of the same magnitudes. The bars rise to one peak between about 4.4 and 4.8, and then fall steadily toward magnitude 6.5.](one-variable_files/figure-html/fig-quake-bins-even-1.png)](one-variable_files/figure-html/fig-quake-bins-even-1.png "Figure 10: Magnitudes of 1000 earthquakes near Fiji, in bins 0.2 wide.")
>
> Figure 10: Magnitudes of 1000 earthquakes near Fiji, in bins 0.2 wide.

# Further reading

- [Histograms and density plots](https://clauswilke.com/dataviz/histograms-density-plots.html) ([Wilke 2019](#ref-wilke2019)): the ages of the *Titanic*’s passengers, drawn with four [bin](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-bin) widths and four settings of a density plot.
- [Empirical cumulative distribution functions and q-q plots](https://clauswilke.com/dataviz/ecdf-qq.html) ([Wilke 2019](#ref-wilke2019)): two plots that need neither a bin width nor a [bandwidth](#def-bandwidth).
- [Visualizing many distributions at once](https://clauswilke.com/dataviz/boxplots-violins.html) ([Wilke 2019](#ref-wilke2019)): [box plots](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-boxplot), violin plots, and ridgeline plots for many groups.
- [Displaying distributions](https://ggplot2-book.org/statistical-summaries.html#sec-distributions) ([Wickham et al., n.d.](#ref-wickham3e)): the ggplot2 functions that draw a distribution.

# References

Azzalini, Adelchi, and Adrian W. Bowman. 1990. “A Look at Some Data on the Old Faithful Geyser.” *Journal of the Royal Statistical Society Series C: Applied Statistics* 39 (3): 357–65. <https://doi.org/10.2307/2347385>.

Rosenman, Ray H, Richard J Brand, C David Jenkins, Meyer Friedman, Reuben Straus, and Moses Wurm. 1975. “Coronary Heart Disease in the Western Collaborative Group Study: Final Follow-up Experience of 8 1/2 Years.” *JAMA* 233 (8): 872–77. <https://doi.org/10.1001/jama.1975.03260080034016>.

Wickham, Hadley, Danielle Navarro, and Thomas Lin Pedersen. n.d. *Ggplot2: Elegant Graphics for Data Analysis (3e)*. Online work in progress for the third edition of the book published by Springer. <https://ggplot2-book.org/>.

Wilke, Claus O. 2019. *Fundamentals of Data Visualization*. Online edition of the book published by O’Reilly Media. <https://clauswilke.com/dataviz/>.

Back to top
