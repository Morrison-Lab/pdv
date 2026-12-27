# Setting Axis Limits

Code

Published

Last modified: 2026-12-27 11:13:24 (PST)

# 1 Include 0 for every ratio variable

Include 0 on every axis that shows a [ratio variable](https://morrison-lab.github.io/sds/data.html#def-ratio-var), such as a length, a price, a count, or a rate. The rule holds for bars, points, and lines.

Plotting libraries fit each axis to the range of the data, so an axis that starts at 0 is a choice that you write in the code. Readers compare positions along the axis, and the ratio of two positions matches the ratio of the two values only on an axis that starts at 0.

In the chapters “Visualizing amounts” and “The principle of proportional ink”, Wilke makes 0 a requirement for bars, because a bar’s length must be proportional to its value, and suggests dots for data where an axis from 0 is impractical ([Wilke 2019](#ref-wilke2019)). This site asks for more: dots and lines include 0 too. [*Principles of Scientific Writing* shows the same rule on a bar chart](https://morrison-lab.github.io/psw/chapters/slides-posters-figures.html#exm-misleading-scales).

> **NOTE:**
>
> **Example 1 (The same scatterplot with fitted axes and with axes from 0)**  
>
> Each panel of [Figure 1](#fig-axis-from-zero) plots miles per gallon against horsepower for the 32 cars in R’s [`mtcars` data](https://stat.ethz.ch/R-manual/R-devel/library/datasets/html/mtcars.html). Both variables are [ratio variables](https://morrison-lab.github.io/sds/data.html#def-ratio-var): 0 horsepower is no power, and 0 miles per gallon is no distance.
>
> Show R code
>
> ``` downlit
> library(ggplot2)
>
> car_plot <- mtcars |>
>   ggplot(aes(x = hp, y = mpg)) +
>   geom_point() +
>   labs(x = "Horsepower", y = "Miles per gallon")
>
> car_plot
>
> car_plot + expand_limits(x = 0, y = 0)
> ```
>
> [![Scatterplot of miles per gallon against horsepower with axes that start near 10 miles per gallon and 50 horsepower. The two cars with the lowest mileage sit at the bottom edge of the panel, as if they had almost none.](axes_files/figure-html/fig-axis-from-zero-1.png)](axes_files/figure-html/fig-axis-from-zero-1.png "Figure 1 (a): Axes fitted to the data")
>
> \(a\) Axes fitted to the data
>
> [![The same scatterplot with both axes starting at 0. The two cars with the lowest mileage sit about a third of the way up to the car with the highest.](axes_files/figure-html/fig-axis-from-zero-2.png)](axes_files/figure-html/fig-axis-from-zero-2.png "Figure 1 (b): Axes from 0")
>
> \(b\) Axes from 0
>
> Figure 1: Miles per gallon against horsepower for 32 cars.
>
> The lowest mileage is 10.4 miles per gallon, and the highest is 33.9, so the thirstiest cars go about a third as far on a gallon as the most efficient one. In [Figure 1 (a)](#fig-axis-from-zero-1), the thirstiest cars sit at the bottom edge, where they look close to 0. In [Figure 1 (b)](#fig-axis-from-zero-2), they sit a third of the way up to the highest point.

# 2 Set the limits in each library

- In ggplot2, add `expand_limits(x = 0, y = 0)` ([ggplot2 reference](https://ggplot2.tidyverse.org/reference/expand_limits.html)).
- In matplotlib, call `ax.set_xlim(left=0)` and `ax.set_ylim(bottom=0)` after plotting the data ([matplotlib reference](https://matplotlib.org/stable/api/_as_gen/matplotlib.axes.Axes.set_xlim.html)).
- In plotly, set `rangemode: "tozero"` on the layout’s `xaxis` and `yaxis` ([plotly reference](https://plotly.com/javascript/reference/layout/xaxis/#layout-xaxis-rangemode)).

Name only the axes that show a [ratio variable](https://morrison-lab.github.io/sds/data.html#def-ratio-var).

# 3 Exceptions

- **[Interval variables](https://morrison-lab.github.io/sds/data.html#def-interval-var).** An interval variable, such as a temperature in degrees Celsius or a calendar year, has no true zero, so its axis can start where the data start.
- **Logarithmic axes.** A logarithmic axis cannot show 0.
- **Small differences.** When the point of a figure is a small difference between two large values, plot the difference itself on an axis that includes 0.

# 4 Let an unbounded curve leave the panel

A function that grows without bound looks bounded when its curve stops inside the panel. Draw the curve past the axis limits, so it crosses the edge of the panel. Mark a vertical or horizontal asymptote with a dashed line, and say in the caption that the curve grows without bound.

Leave arrowheads off the curve. An arrowhead in a figure of data usually shows a direction or a flow, so a reader cannot tell whether it means that the curve continues.

> **NOTE:**
>
> **Example 2 (The negative logarithm of a probability)**  
>
> The [log loss](https://morrison-lab.github.io/lds/chapters/logistic-regression-fitting.html#def-log-loss) of an event is the negative logarithm of the probability that a model gave it. It grows without bound as the probability falls to 0. [Figure 2](#fig-unbounded-curve) draws it twice.
>
> Show R code
>
> ``` downlit
> loss_plot <- ggplot() +
>   labs(x = "Predicted probability of the event", y = "Log loss")
>
> loss_plot +
>   geom_function(fun = \(p) -log(p), xlim = c(0.01, 1)) +
>   expand_limits(x = 0, y = 0)
>
> loss_plot +
>   geom_vline(xintercept = 0, linetype = "dashed") +
>   geom_function(fun = \(p) -log(p), xlim = c(0.001, 1), n = 1001) +
>   coord_cartesian(xlim = c(0, 1), ylim = c(0, 4), expand = c(top = FALSE))
> ```
>
> [![A curve that falls from about 4.6 at a probability of 0.01 to 0 at a probability of 1. The curve ends inside the panel at its upper left, so 4.6 looks like the largest loss.](axes_files/figure-html/fig-unbounded-curve-1.png)](axes_files/figure-html/fig-unbounded-curve-1.png "Figure 2 (a): The curve stops inside the panel")
>
> \(a\) The curve stops inside the panel
>
> [![The same curve on an axis that ends at 4. The curve crosses the top edge of the panel beside a dashed vertical line at a probability of 0.](axes_files/figure-html/fig-unbounded-curve-2.png)](axes_files/figure-html/fig-unbounded-curve-2.png "Figure 2 (b): The curve leaves the panel beside its asymptote")
>
> \(b\) The curve leaves the panel beside its asymptote
>
> Figure 2: Log loss of an event against its predicted probability. The loss grows without bound as the probability falls to 0.
>
> Both panels draw the same function. In [Figure 2 (a)](#fig-unbounded-curve-1), the curve starts at a probability of 0.01, and its end at 4.6 comes only from that choice. In [Figure 2 (b)](#fig-unbounded-curve-2), the curve crosses the top edge, which shows that it goes on.

In ggplot2, set the limits with [`coord_cartesian()`](https://ggplot2.tidyverse.org/reference/coord_cartesian.html), which cuts the drawing at the edge of the panel. Limits set on the scale, as [`ylim()`](https://ggplot2.tidyverse.org/reference/lims.html) does, drop the values outside them, and the curve then stops at the last value it kept ([ggplot2 reference](https://ggplot2.tidyverse.org/reference/coord_cartesian.html)). In matplotlib, `ax.set_ylim()` cuts the drawing at the edge.

# 5 Differences by format

Both rules hold in every format. A slide or a phone screen leaves less room, so points on an axis from 0 can crowd together there. Make the figure larger, or give it a slide of its own, rather than cutting the axis.

# References

Wilke, Claus O. 2019. *Fundamentals of Data Visualization*. Online edition of the book published by O’Reilly Media. <https://clauswilke.com/dataviz/>.

Back to top
