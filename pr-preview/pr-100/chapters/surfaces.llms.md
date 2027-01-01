# Contour Plots and Surfaces

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Published

Last modified: 2026-12-31 22:21:06 (PST)

# 1 Put the surface beside its contour plot

A [function](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function) of two variables is a surface: the two variables give a position, and the function gives a height there.

- A contour plot draws the surface from above, as [contour lines](https://morrison-lab.github.io/mds/algebra-exponentials.html#def-contour-line). A reader can read a height off each line, but must work out the shape between the lines.
- A surface plot draws the surface in three dimensions. A reader sees peaks and pits at once, but cannot read exact heights off it.

Each view gives what the other lacks. Put a surface plot beside every contour plot, as two panels of one figure. The rule runs one way: a surface plot can stand alone when no reader needs exact heights. [*Principles of Scientific Writing* states this rule](https://morrison-lab.github.io/psw/chapters/figures-and-tables.html#sec-3d-graphs).

> **NOTE:**
>
> **Example 1 (A volcano from above and from the side)**  
>
> R’s [`volcano` data](https://stat.ethz.ch/R-manual/R-devel/library/datasets/html/volcano.html) give the height of Maunga Whau, a volcano in Auckland, at each point of a 10-meter grid. `data/volcano.csv` holds the same numbers for Python.
>
> In the left panels of [Figure 1](#fig-volcano) and [Figure 2](#fig-volcano-python), look at the small round line, about 300 meters north and 350 meters west. It is at 160 meters, like the larger line around it. Is the ground inside the small line higher or lower than 160 meters? The contour plot does not say.
>
> ## R
>
> Show R code
>
> ``` downlit
> library(ggplot2)
> north <- 10 * seq_len(nrow(volcano))
> west <- 10 * seq_len(ncol(volcano))
> # expand.grid varies its first column fastest, as R stores a matrix
> ground <- expand.grid(north = north, west = west)
> ground$height <- as.vector(volcano)
>
> contour_plot <- ggplot(ground, aes(x = north, y = west, z = height)) +
>   # every 20 meters: few enough lines to follow each one by eye
>   geom_contour(aes(color = after_stat(level)), binwidth = 20) +
>   scale_color_viridis_c(limits = range(volcano)) +
>   coord_equal() +
>   labs(
>     x = "Distance north (m)",
>     y = "Distance west (m)",
>     color = "Height (m)"
>   ) +
>   theme(legend.position = "bottom")
> ```
>
> Show R code
>
> ``` downlit
> contour_plot
>
> plotly::plot_ly(
>   x = north, y = west, z = t(volcano),
>   colorscale = "Viridis", showscale = FALSE
> ) |>
>   plotly::add_surface() |>
>   plotly::layout(scene = list(
>     xaxis = list(title = list(text = "North (m)"), nticks = 5),
>     yaxis = list(title = list(text = "West (m)"), nticks = 4),
>     # one tick: at this size, the labels of two would overlap
>     zaxis = list(title = list(text = "Height (m)"), tickvals = list(150)),
>     aspectmode = "data",
>     camera = list(eye = list(x = 4.9, y = -6.1, z = 5.0))
>   ), margin = list(l = 0, r = 0, t = 0, b = 0))
> ```
>
> [![Contour lines every 20 meters from 100 to 180. The lines nest around the middle. Inside the ring at 160 meters is a second, smaller closed line at 160 meters.](surfaces_files/figure-html/unnamed-chunk-3-1.png)](surfaces_files/figure-html/unnamed-chunk-3-1.png "Figure 1: The height of Maunga Whau, from above on the left, as a surface on the right.")
>
> Figure 1: The height of Maunga Whau, from above on the left, as a surface on the right.
>
> ## Python
>
> Show Python code
>
> ``` python
> import html
>
> import numpy as np
> import plotly.graph_objects as go
> from plotly.subplots import make_subplots
>
> height = np.loadtxt("data/volcano.csv", delimiter=",")
> north = 10 * np.arange(1, height.shape[0] + 1)
> west = 10 * np.arange(1, height.shape[1] + 1)
> low, high = height.min(), height.max()
> colors = {"colorscale": "Viridis", "showscale": False}
> # every 20 meters: few enough lines to follow each one by eye
> levels = {
>     "coloring": "lines",
>     "start": 100,
>     "end": 180,
>     "size": 20,
>     "showlabels": True,
> }
> flat = go.Contour(
>     x=north,
>     y=west,
>     z=height.T,
>     zmin=low,
>     zmax=high,
>     contours=levels,
>     **colors,
> )
> solid = go.Surface(x=north, y=west, z=height.T, **colors)
>
> fig = make_subplots(
>     cols=2,
>     specs=[[{"type": "xy"}, {"type": "scene"}]],
>     # the surface needs more room, for its axis titles
>     column_widths=[0.45, 0.55],
>     horizontal_spacing=0.05,
> )
> fig = fig.add_trace(flat, row=1, col=1)
> fig = fig.add_trace(solid, row=1, col=2)
> fig = fig.update_xaxes(title="Distance north (m)")
> fig = fig.update_yaxes(
>     title="Distance west (m)", scaleanchor="x", constrain="domain"
> )
> fig = fig.update_scenes(
>     xaxis_title="North (m)",
>     yaxis_title="West (m)",
>     zaxis_title="Height (m)",
>     xaxis_nticks=5,
>     yaxis_nticks=4,
>     # one tick: at this size, the labels of two would overlap
>     zaxis_tickvals=[150],
>     aspectmode="data",
>     camera_eye={"x": 5.7, "y": -7.1, "z": 5.8},
> )
> fig = fig.update_layout(
>     # a hidden tab has no width for plotly to fill, so set one
>     width=620,
>     template="simple_white",
>     margin={"l": 0, "r": 0, "t": 0, "b": 0},
> )
> alt = (
>     "Two panels. Left: contour lines every 20 meters from 100 to 180, with a "
>     "small closed line at 160 meters inside the larger one. Right: the "
>     "surface, a hill that rises to a rim around a pit, the crater."
> )
> label = html.escape(alt)
> page = fig.to_html(
>     full_html=False,
>     include_plotlyjs="cdn",
>     default_height="400px",
> )
> # one print, so that the chunk's output stays one HTML block
> print(
>     "```{=html}\n"
>     f'<div role="img" style="overflow-x: auto" aria-label="{label}">\n'
>     f"{page}\n</div>\n"
>     "```"
> )
> ```
>
> Figure 2: The height of Maunga Whau, from above on the left, as a surface on the right.
>
> The surface answers at once: the ground inside the small line drops, because the line runs around a crater.

# 2 Set up the surface plot

- **Colors:** give a height the same color in both panels.
- **Axes:** label all three.
- **Box:** when the three axes share a unit, as in [Example 1](#exm-volcano), scale them equally, so that the slopes look as steep as they are. Otherwise make the three sides of the box the same length. In plotly, set `aspectmode` to `"data"` or to `"cube"`.
- **View:** choose an angle that does not hide the feature you discuss. On a web page, [let the reader turn the surface](../chapters/interactive-figures.llms.md#let-the-reader-turn-a-3d-figure-by-dragging).

# 3 Draw a surface on log scales

The horizontal positions of a surface can be evenly spaced on a log scale, such as 0.01, 0.1, and 1, with uneven gaps between the values themselves. Plot the base-10 logs of those positions on a linear axis, and label the ticks with the original values.

In plotly, a log axis makes such a surface slow to redraw. The delay matters most in a figure that redraws at each move of a slider. plotly adds points between the positions you give it, so that the drawn points fit the gaps between those positions ([source code](https://github.com/plotly/plotly.js/blob/v4.4.0/src/traces/surface/convert.js)). It measures the gaps before it takes logs, and there the gaps are very uneven, so it adds many more points.

We drew a surface from 31 by 31 positions, from 0.001 to about 32 each way:

- With `type: "log"` on both horizontal axes, plotly.js 4.4.0 drew 714 by 714 points.
- With the logs on linear axes, it drew 125 by 125 points.

This code draws the surface whose height is the product of its two horizontal positions. The positions on each axis are 0.01, 0.1, and 1. It gives plotly the base-10 logs of the positions as `x`, `y`, and `tickvals`, and the positions themselves as `ticktext`. The axes of a surface belong to the layout’s `scene`:

## R

``` downlit
positions <- c(0.01, 0.1, 1)
heights <- outer(positions, positions)
logs <- log10(positions)
log_axis <- list(
  type = "linear",
  tickvals = logs,
  ticktext = c("0.01", "0.1", "1")
)
plotly::plot_ly(x = logs, y = logs, z = heights) |>
  plotly::add_surface() |>
  plotly::layout(
    scene = list(xaxis = log_axis, yaxis = log_axis)
  )
```

## Python

``` python
import numpy as np
import plotly.graph_objects as go

positions = np.array([0.01, 0.1, 1])
heights = np.outer(positions, positions)
logs = np.log10(positions)
log_axis = {
    "type": "linear",
    "tickvals": logs,
    "ticktext": ["0.01", "0.1", "1"],
}
surface = go.Surface(x=logs, y=logs, z=heights)
figure = go.Figure(surface)
figure.update_layout(
    scene={"xaxis": log_axis, "yaxis": log_axis}
)
```

# 4 Show one contour line as a slice

A plot of one contour line hides even more than a full contour plot: it does not say which side of the line is higher. A classifier’s [decision boundary](https://morrison-lab.github.io/lds/chapters/classification-problems.html#def-decision-boundary) is such a line. Beside it, draw the surface, with a horizontal plane at the line’s height. The plane cuts the surface along the contour line.

> **NOTE:**
>
> **Exercise 1 (The ground above 160 meters)** [Figure 3](#fig-volcano-line) draws one contour line of the volcano in [Example 1](#exm-volcano), the line at 160 meters. It has two pieces.
>
> Show R code
>
> ``` downlit
> line_plot <- ggplot(ground, aes(x = north, y = west, z = height)) +
>   geom_contour(
>     breaks = 160, # check-unexplained-choices: allow
>     color = "black"
>   ) +
>   coord_equal() +
>   labs(x = "Distance north (m)", y = "Distance west (m)")
>
> line_plot
> ```
>
> [![Two closed curves, a small one inside a large one, with no sign of which side of each curve is higher.](surfaces_files/figure-html/fig-volcano-line-1.png)](surfaces_files/figure-html/fig-volcano-line-1.png "Figure 3: The points of Maunga Whau at a height of 160 meters.")
>
> Figure 3: The points of Maunga Whau at a height of 160 meters.
>
> Draw a surface plot that shows which ground is higher than 160 meters.

> **NOTE:**
>
> *Solution*. [Figure 4](#fig-volcano-slice) colors the ground above 160 meters orange.
>
> Show R code
>
> ``` downlit
> plane <- matrix(160, nrow = length(west), ncol = length(north))
>
> plotly::plot_ly(x = north, y = west, showscale = FALSE) |>
>   # two colors that meet at 160 meters
>   plotly::add_surface(
>     z = t(volcano),
>     cmin = 159.9,
>     cmax = 160.1,
>     colorscale = list(list(0, "gray"), list(1, "#D55E00"))
>   ) |>
>   plotly::add_surface(
>     z = plane,
>     opacity = 0.4,
>     colorscale = list(list(0, "#0072B2"), list(1, "#0072B2"))
>   ) |>
>   plotly::layout(scene = list(
>     xaxis = list(title = list(text = "Distance north (m)")),
>     yaxis = list(title = list(text = "Distance west (m)")),
>     zaxis = list(title = list(text = "Height (m)")),
>     aspectmode = "data",
>     camera = list(eye = list(x = 1.6, y = -2.1, z = 1.8))
>   ), margin = list(l = 0, r = 0, t = 0, b = 0))
> ```
>
> Figure 4: Maunga Whau, with the ground above 160 meters in orange and a blue plane at 160 meters. The plane cuts the surface along the two curves of [Figure 3](#fig-volcano-line).
>
> The higher ground is the ring between the two pieces of the line. The ring is the rim of the crater.
>
> - The large piece runs along the outer slope of the volcano.
> - The small piece runs along the inner slope, down to the crater floor.

# Further reading

- [Don’t go 3D](https://clauswilke.com/dataviz/no-3d.html) ([Wilke 2019](#ref-wilke2019)): the case against most 3D plots, and the uses that remain, such as the relief of an island.
- [Surfaces](https://ggplot2-book.org/statistical-summaries.html#sec-surface) ([Wickham et al., n.d.](#ref-wickham3e)): contours, colored tiles, and bubble plots in ggplot2, which draws no 3D surfaces.

# References

Wickham, Hadley, Danielle Navarro, and Thomas Lin Pedersen. n.d. *Ggplot2: Elegant Graphics for Data Analysis (3e)*. Online work in progress for the third edition of the book published by Springer. <https://ggplot2-book.org/>.

Wilke, Claus O. 2019. *Fundamentals of Data Visualization*. Online edition of the book published by O’Reilly Media. <https://clauswilke.com/dataviz/>.

Back to top
