# Plotting a Binary Outcome

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Published

Last modified: 2026-12-30 16:34:28 (PST)

## 0.1 Why a scatterplot fails

An outcome that takes only the values 0 and 1 puts every point of a scatterplot on one of two horizontal stripes. Dots on the same stripe overlap wherever the feature takes similar values, so the plot hides how many observations there are. Two plots avoid this: a rug and a pair of histograms.

The examples use the Western Collaborative Group Study, which followed 3154 middle-aged men for coronary heart disease ([Rosenman et al. 1975](#ref-rosenman1975coronary)). In `data/wcgs.csv`, the outcome `chd` is 1 for a man with an incident case and 0 for a man without one. The feature is his body mass index, `bmi`. Each plot also shows the line fitted to `chd` by least squares on `bmi`.

## R

``` downlit
wcgs <- readr::read_csv("data/wcgs.csv", show_col_types = FALSE)
fit_bmi <- lm(chd ~ bmi, data = wcgs)
```

## Python

``` python
import numpy as np
import pandas as pd

wcgs = pd.read_csv("data/wcgs.csv")
slope, intercept = np.polyfit(wcgs["bmi"], wcgs["chd"], 1)
fitted_bmi = intercept + slope * wcgs["bmi"]
```

## 0.2 A rug

> **NOTE:**
>
> **Example 1 (A rug of the WCGS outcome)** A rug draws one tick per observation along an axis. Draw the men with `chd` $= 0$ along the bottom edge and the men with `chd` $= 1$ along the top edge. Transparent ticks darken where many observations share nearly the same `bmi`.
>
> ## R
>
> ``` downlit
> library(ggplot2)
> ggplot(wcgs, aes(bmi, chd)) +
>   geom_rug(data = subset(wcgs, chd == 0), sides = "b", alpha = 0.3) +
>   geom_rug(data = subset(wcgs, chd == 1), sides = "t", alpha = 0.3) +
>   geom_hline(yintercept = c(0, 1), linetype = "dashed") +
>   geom_line(aes(y = fitted(fit_bmi))) +
>   labs(x = "Body mass index (bmi)", y = "Fitted chd")
> ```
>
> [![A straight line rising gently from near 0 at low body mass index to about 0.18 at the highest, drawn over dense tick marks along the bottom edge for men without coronary heart disease and sparse tick marks along the top edge for men with it. The line dips just below 0 at the far left.](binary-outcomes_files/figure-html/unnamed-chunk-4-1.png)](binary-outcomes_files/figure-html/unnamed-chunk-4-1.png "Fitted line of chd on bmi in the WCGS data, with a rug of the men with chd = 1 along the top and chd = 0 along the bottom.")
>
> Fitted line of `chd` on `bmi` in the WCGS data, with a rug of the men with `chd` = 1 along the top and `chd` = 0 along the bottom.
>
> ## Python
>
> ``` python
> import matplotlib.pyplot as plt
>
> fig, ax = plt.subplots(layout="constrained")
> for chd, side in [(0, 0.0), (1, 1.0)]:
>     bmi_chd = wcgs.loc[wcgs["chd"] == chd, "bmi"]
>     ax.plot(bmi_chd, [side] * len(bmi_chd), "|", color="gray", alpha=0.3)
> ax.axhline(0, linestyle="--", color="black")
> ax.axhline(1, linestyle="--", color="black")
> ax.plot(wcgs["bmi"], fitted_bmi)
> ax.set_xlabel("Body mass index (bmi)")
> ax.set_ylabel("Fitted chd")
> plt.show()
> ```
>
> [![A straight line rising gently from near 0 at low body mass index to about 0.18 at the highest, drawn over dense tick marks along the bottom edge for men without coronary heart disease and sparse tick marks along the top edge for men with it. The line dips just below 0 at the far left.](binary-outcomes_files/figure-html/unnamed-chunk-5-1.png)](binary-outcomes_files/figure-html/unnamed-chunk-5-1.png "Fitted line of chd on bmi in the WCGS data, with a rug of the men with chd = 1 along the top and chd = 0 along the bottom.")
>
> Fitted line of `chd` on `bmi` in the WCGS data, with a rug of the men with `chd` = 1 along the top and `chd` = 0 along the bottom.

## 0.3 Two histograms

> **NOTE:**
>
> **Example 2 (Two histograms of the WCGS feature)** A histogram of `bmi` for the men with `chd` $= 0$ stands on the line $y = 0$. A histogram for the men with `chd` $= 1$ hangs down from the line $y = 1$. Each histogram is scaled so its tallest bar is $0.3$ high, because there are far fewer cases than non-cases and the raw counts would hide the smaller group. The heights then show each group’s shape, not how many men it holds.
>
> ## R
>
> ``` downlit
> breaks <- seq(floor(min(wcgs$bmi)), ceiling(max(wcgs$bmi)), by = 1)
> bars <- function(data, chd_value) {
>   counts <- hist(data$bmi[data$chd == chd_value], breaks = breaks,
>                  plot = FALSE)$counts
>   tibble::tibble(xmin = head(breaks, -1), xmax = tail(breaks, -1),
>                  height = 0.3 * counts / max(counts))
> }
> bars0 <- bars(wcgs, 0)
> bars1 <- bars(wcgs, 1)
> ggplot(wcgs, aes(bmi, chd)) +
>   geom_rect(data = bars0,
>             aes(xmin = xmin, xmax = xmax, ymin = 0, ymax = height),
>             inherit.aes = FALSE, alpha = 0.4) +
>   geom_rect(data = bars1,
>             aes(xmin = xmin, xmax = xmax, ymin = 1 - height, ymax = 1),
>             inherit.aes = FALSE, alpha = 0.4) +
>   geom_line(aes(y = fitted(fit_bmi))) +
>   labs(x = "Body mass index (bmi)", y = "Fitted chd")
> ```
>
> [![The same rising straight line, with a histogram standing on y equals 0 and a histogram hanging down from y equals 1, both peaking near a body mass index of 25 and both scaled to the same maximum height of 0.3. The line dips just below 0 at the far left.](binary-outcomes_files/figure-html/unnamed-chunk-6-3.png)](binary-outcomes_files/figure-html/unnamed-chunk-6-3.png "The same line, with a histogram of bmi for the men with chd = 0 standing on the line y = 0 and one for the men with chd = 1 hanging from the line y = 1. Each histogram is scaled so its tallest bar is 0.3 high.")
>
> The same line, with a histogram of `bmi` for the men with `chd` = 0 standing on the line y = 0 and one for the men with `chd` = 1 hanging from the line y = 1. Each histogram is scaled so its tallest bar is 0.3 high.
>
> ## Python
>
> ``` python
> bmi_range = wcgs["bmi"].agg(["min", "max"])
> lowest = np.floor(bmi_range["min"])
> highest = np.ceil(bmi_range["max"])
> breaks = np.arange(lowest, highest + 1)
>
> fig, ax = plt.subplots(layout="constrained")
> for chd, base, sign in [(0, 0.0, 1), (1, 1.0, -1)]:
>     bmi_chd = wcgs.loc[wcgs["chd"] == chd, "bmi"]
>     counts, edges = np.histogram(bmi_chd, bins=breaks)
>     heights = sign * 0.3 * counts / counts.max()
>     bars = ax.bar(breaks[:-1], heights, width=1,
>                   bottom=base, align="edge", alpha=0.4)
> ax.plot(wcgs["bmi"], fitted_bmi)
> ax.set_xlabel("Body mass index (bmi)")
> ax.set_ylabel("Fitted chd")
> plt.show()
> ```
>
> [![The same rising straight line, with a histogram standing on y equals 0 and a histogram hanging down from y equals 1, both peaking near a body mass index of 25 and both scaled to the same maximum height of 0.3. The line dips just below 0 at the far left.](binary-outcomes_files/figure-html/unnamed-chunk-7-1.png)](binary-outcomes_files/figure-html/unnamed-chunk-7-1.png "The same line, with a histogram of bmi for the men with chd = 0 standing on the line y = 0 and one for the men with chd = 1 hanging from the line y = 1. Each histogram is scaled so its tallest bar is 0.3 high.")
>
> The same line, with a histogram of `bmi` for the men with `chd` = 0 standing on the line y = 0 and one for the men with `chd` = 1 hanging from the line y = 1. Each histogram is scaled so its tallest bar is 0.3 high.

## 0.4 Exercise

> **NOTE:**
>
> **Exercise 1 (Show how the proportion of cases changes with age)** [Figure 1](#fig-chd-age-stripes) is a scatterplot of `chd` against age for the same men. Every dot is on one of two lines, and the dots at one age cover each other.
>
> Show R code
>
> ``` downlit
> ggplot(wcgs, aes(x = age, y = chd)) +
>   geom_point() +
>   scale_y_continuous(breaks = c(0, 1)) + # the only values of chd
>   labs(x = "Age (years)", y = "chd")
> ```
>
> [![Scatterplot with two horizontal rows of evenly spaced dots, one row at 0 and one at 1, each running from age 39 to age 59. The two rows look the same.](binary-outcomes_files/figure-html/fig-chd-age-stripes-3.png)](binary-outcomes_files/figure-html/fig-chd-age-stripes-3.png "Figure 1: Coronary heart disease (chd) against age in the WCGS data.")
>
> Figure 1: Coronary heart disease (`chd`) against age in the WCGS data.
>
> Draw the data again, so that a reader can see how the proportion of men with `chd` $= 1$ changes with age.

> **NOTE:**
>
> *Solution*. Each plot draws one dot at each age, at the proportion of men of that age with `chd` $= 1$. The area of a dot shows how many men it stands for.
>
> ## R
>
> Show R code
>
> ``` downlit
> by_age <- wcgs |>
>   dplyr::summarize(proportion = mean(chd), men = dplyr::n(), .by = age)
>
> ggplot(by_age, aes(x = age, y = proportion, size = men)) +
>   geom_point(alpha = 0.6) +
>   scale_size_area() +
>   expand_limits(y = 0) +
>   labs(x = "Age (years)", y = "Proportion with chd = 1", size = "Men")
> ```
>
> [![Scatterplot with one dot at each age from 39 to 59. The proportion of cases stays near 0.05 up to age 47, and is mostly between 0.1 and 0.16 after that. The dots get smaller with age, and the smallest, at age 59, is the highest, near 0.23.](binary-outcomes_files/figure-html/unnamed-chunk-8-1.png)](binary-outcomes_files/figure-html/unnamed-chunk-8-1.png "Proportion of men with coronary heart disease at each age in the WCGS data.")
>
> Proportion of men with coronary heart disease at each age in the WCGS data.
>
> ## Python
>
> Show R code
>
> ``` python
> by_age = wcgs.groupby("age")["chd"].agg(["mean", "size"])
>
> fig, ax = plt.subplots(figsize=(5, 3.5), layout="constrained")
> dots = ax.scatter(
>     by_age.index, by_age["mean"], s=by_age["size"], alpha=0.6
> )
> limits = ax.set_ylim(bottom=0)
> ax.set_xlabel("Age (years)")
> ax.set_ylabel("Proportion with chd = 1")
> handles, labels = dots.legend_elements("sizes", num=4)
> ax.legend(handles, labels, title="Men")
> plt.show()
> ```
>
> [![The same dots drawn in Python: a proportion near 0.05 up to age 47, and mostly between 0.1 and 0.16 after that, with smaller dots at older ages.](binary-outcomes_files/figure-html/unnamed-chunk-9-1.png)](binary-outcomes_files/figure-html/unnamed-chunk-9-1.png "Proportion of men with coronary heart disease at each age in the WCGS data.")
>
> Proportion of men with coronary heart disease at each age in the WCGS data.
>
> The proportion rises with age. It is 5% for the men aged 39 to 44, and 14% for the men aged 55 to 59. The highest dot is one of the smallest, so it says less about its age than a large dot does.

## Further reading

- [Handling overlapping points](https://clauswilke.com/dataviz/overlapping-points.html) ([Wilke 2019](#ref-wilke2019)): partly transparent points, jittered points, and two-dimensional [histograms](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-histogram), for data where many points share a position.
- [Histograms and density plots](https://clauswilke.com/dataviz/histograms-density-plots.html) ([Wilke 2019](#ref-wilke2019)): why two histograms are hard to read when one is stacked on the other or drawn over it.

# References

Rosenman, Ray H, Richard J Brand, C David Jenkins, Meyer Friedman, Reuben Straus, and Moses Wurm. 1975. “Coronary Heart Disease in the Western Collaborative Group Study: Final Follow-up Experience of 8 1/2 Years.” *JAMA* 233 (8): 872–77. <https://doi.org/10.1001/jama.1975.03260080034016>.

Wilke, Claus O. 2019. *Fundamentals of Data Visualization*. Online edition of the book published by O’Reilly Media. <https://clauswilke.com/dataviz/>.

Back to top
