# Interactive Figures

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Published

Last modified: 2026-12-31 14:04:20 (PST)

## 1 Keep the axes fixed under a slider

A figure with sliders redraws its curve or surface each time the reader moves one. Keep the ranges of its axes fixed by default, so that moving a slider moves the curve or surface relative to the axes. A figure whose axes rescale to fit each redraw can look almost the same at every setting: the curve moves, and the axes move with it.

> **NOTE:**
>
> **Example 1 (A line with fixed and rescaling axes)** The slider sets the slope of a line through the origin, drawn for inputs from 0 to 1. The left panel fixes its vertical axis at `[-5, 5]`, and the right panel lets Observable Plot choose the vertical axis from the line.
>
> Show JavaScript code
>
> ``` js
> viewof fxSlope = Inputs.range([-5, 5], {value: 1, step: 0.1, label: "slope m"})
> ```
>
> Show JavaScript code
>
> ``` js
> fxLine = [{x: 0, y: 0}, {x: 1, y: fxSlope}]
> fxPanel = (title, y) => html`<div><b>${title}</b>${Plot.plot({
>   width: 300, height: 240, grid: true,
>   x: {domain: [0, 1], label: "x"}, y: {...y, label: "y"},
>   marks: [Plot.line(fxLine, {x: "x", y: "y", stroke: "#0072B2", strokeWidth: 3})]
> })}</div>`
> html`<div style="display:flex;flex-wrap:wrap;gap:2em">
>   ${fxPanel("Fixed axes", {domain: [-5, 5]})}
>   ${fxPanel("Rescaling axes", {})}</div>`
> ```
>
> As the slope changes, the line on the left tilts. For any slope but 0, the line on the right runs corner to corner across the panel, and only the tick labels change.

## 2 Choose the fixed ranges

Choose ranges that show the figure’s starting setting clearly, with room for the curve or surface to move. Ranges that cover every slider setting can flatten the starting view, when a few extreme settings reach far beyond it. Then let the plot cut off the extreme settings at the edge of the axes, and say so in a comment in the code.

Fix every axis whose range the sliders can change, and fix the color scale of a surface colored by height, so that one color marks the same height at every setting. In plotly, set `range` and `autorange: false` on each axis, and `cmin` and `cmax` on the surface. In Observable Plot, set the `domain` of each scale.

A figure can offer a control that rescales the axes, but the fixed ranges are the default.

## 3 Put the controls between the rows

When the panels of an interactive figure fill more than one row, put its sliders and other controls between the rows, not above the first row or below the last. A figure with several rows can be taller than the reader’s screen. With the controls above the figure, a reader who has scrolled down to the last row must scroll back up for each change, and loses sight of the row they were watching. With the controls in the middle, the reader can reach them from either row and watch that row change. With three or more rows, put the controls between the two rows nearest the middle of the figure. A figure with one row keeps its controls above it.

In Observable JavaScript, put the cell that makes the controls between the cells that draw the rows. Cells run in the order in which their values are needed, not in page order, so a row drawn above the controls can still read their values.

> **NOTE:**
>
> **Example 2 (A slider between a line and its error curve)** The slider sets the slope $m$ of a line through the origin, which the reader fits by eye to three points. The top row draws the line and the points. The bottom row draws the sum of squared errors of the line against $m$, with a dot at the slider’s slope. The slider sits between the two rows.
>
> Show JavaScript code
>
> ``` js
> crPoints = [{x: 0.2, y: 0.5}, {x: 0.5, y: 1.1}, {x: 0.9, y: 1.6}]
> crLine = [{x: 0, y: 0}, {x: 1, y: crSlope}]
> Plot.plot({
>   width: 400, height: 220, grid: true,
>   x: {domain: [0, 1], label: "x"}, y: {domain: [0, 3], label: "y"},
>   marks: [
>     Plot.line(crLine, {x: "x", y: "y", stroke: "#0072B2", strokeWidth: 3}),
>     Plot.dot(crPoints, {x: "x", y: "y", fill: "#D55E00", r: 5})
>   ]
> })
> ```
>
> Show JavaScript code
>
> ``` js
> viewof crSlope = Inputs.range([0, 3], {value: 1, step: 0.05, label: "slope m"})
> ```
>
> Show JavaScript code
>
> ``` js
> crSse = (m) => d3.sum(crPoints, (p) => (p.y - m * p.x) ** 2)
> crCurve = d3.range(0, 3.001, 0.05).map((m) => ({m, sse: crSse(m)}))
> Plot.plot({
>   width: 400, height: 220, grid: true,
>   x: {domain: [0, 3], label: "slope m"},
>   y: {domain: [0, d3.max(crCurve, (d) => d.sse)], label: "sum of squared errors"},
>   marks: [
>     Plot.line(crCurve, {x: "m", y: "sse", stroke: "#0072B2", strokeWidth: 2}),
>     Plot.dot([{m: crSlope, sse: crSse(crSlope)}], {x: "m", y: "sse", fill: "#D55E00", r: 6})
>   ]
> })
> ```
>
> As the slope changes, the line turns in the top row and the dot slides along the error curve in the bottom row.

## 4 Show linked views as subfigures of one figure

When two or more panels show the same setting from different views, such as a contour map and the surface above it, draw them as subfigures of one figure, with one set of controls between them, as the [Put the controls between the rows](#put-the-controls-between-the-rows) section says. Two separate figures make the reader scroll between them to see what a slider does to each view, and give each view a caption that repeats the other’s. One figure lets the reader watch both views change together, under one caption that explains both.

In Quarto, give the figure’s div an id, and give each panel’s div its own `#fig-` id and a short caption, which Quarto labels (a), (b) and so on. Put the controls in a plain div between the panels’ divs. A panel that another page links to by id keeps that id as a subfigure.

## 5 Let the reader turn a 3D figure by dragging

A 3D figure on a flat screen hides part of its shape from any one viewpoint. Let the reader turn it by clicking and dragging on the figure itself, not with a slider for the view angle. Dragging turns the figure the way the reader’s hand moves, and leaves the sliders for the quantities the figure is about.

When a slider redraws a 3D figure, keep the view the reader has turned it to. A redraw that resets the view undoes the reader’s turn at every step of the slider.

In plotly, a `surface` or `scatter3d` trace turns by dragging by default. Set `scrollZoom: false` in the config, so that scrolling the page past the figure does not zoom it. Redraw with `Plotly.react`, set a constant `uirevision` in the layout, and pass the camera that the reader has turned the figure to as `scene.camera`. plotly restores the layout’s camera when it resizes a figure, so read the camera from the drawn figure on each redraw, rather than fixing it once in the layout.

> **NOTE:**
>
> **Example 3 (A saddle that keeps its view under a slider)** A slider sets the curvature $a$ of a saddle, $z = a (x^2 - y^2)$. Drag the surface to turn it, then move the slider: the surface bends, and the view and the axes stay where they were.
>
> Show JavaScript code
>
> ``` js
> viewof dtA = Inputs.range([-1, 1], {value: 0.5, step: 0.05, label: "curvature a"})
> ```
>
> Show JavaScript code
>
> ``` js
> dtDiv = html`<div style="width:400px;height:340px"></div>`
> ```
>
> Show JavaScript code
>
> ``` js
> dtPlotly = require("plotly.js-dist-min@2.35.2")
> dtRedraw = {
>   const xs = d3.range(-2, 2.001, 0.1);
>   const z = xs.map((y) => xs.map((x) => dtA * (x * x - y * y)));
>   // Read the camera the reader has turned the figure to; plotly internals, so re-check when bumping plotly.
>   const camera = dtDiv._fullLayout?.scene?._scene?.getCamera?.() ?? {eye: {x: 1.6, y: -1.6, z: 0.9}};
>   // Fixed axes and color range: |z| is at most 4 at every slider setting.
>   dtPlotly.react(dtDiv, [
>     {type: "surface", x: xs, y: xs, z: z, colorscale: "Viridis", cmin: -4, cmax: 4, showscale: false}
>   ], {
>     uirevision: "keep", margin: {l: 0, r: 0, t: 0, b: 0},
>     scene: {
>       xaxis: {range: [-2, 2], autorange: false},
>       yaxis: {range: [-2, 2], autorange: false},
>       zaxis: {range: [-4, 4], autorange: false},
>       aspectmode: "cube", camera: camera
>     }
>   }, {displaylogo: false, scrollZoom: false});
> }
> ```
>
> At $a = 0$ the saddle flattens to a plane, and at a negative $a$ it turns over, seen from the same viewpoint.

## 6 Let the reader hide layers and groups

Where a library allows it, give the reader a control that shows or hides each layer of an interactive figure, such as the data points or a fitted curve or surface, and each group, such as one class or one dataset. A layer that covers another can hide what the reader wants to see: a dense cloud of points can hide a fitted surface, and a surface can hide the points behind it. Hiding a group lets the reader compare the remaining groups without clutter. Show every layer and group by default.

In plotly, give each trace a `name` and set `showlegend: true` in the layout: clicking a legend entry hides or shows its trace, and double-clicking one shows that trace alone. Give the traces of one group the same `legendgroup`, so that one click hides the whole group. In Observable Plot, which draws a static image, add an `Inputs.checkbox` for the layers and another for the groups, and draw only the checked ones.

> **NOTE:**
>
> **Example 4 (Checkboxes for the points, the lines, and the groups)** The figure draws two groups of points, each with its least-squares line. The first checkbox shows or hides the points and the lines, and the second shows or hides each group.
>
> Show JavaScript code
>
> ``` js
> viewof tgLayers = Inputs.checkbox(["points", "fitted lines"], {value: ["points", "fitted lines"], label: "layers"})
> ```
>
> Show JavaScript code
>
> ``` js
> viewof tgGroups = Inputs.checkbox(["A", "B"], {value: ["A", "B"], label: "groups"})
> ```
>
> Show JavaScript code
>
> ``` js
> tgPoints = [
>   {g: "A", x: 1, y: 1.2}, {g: "A", x: 2, y: 1.9}, {g: "A", x: 3, y: 3.2},
>   {g: "A", x: 4, y: 3.8}, {g: "A", x: 5, y: 5.1},
>   {g: "B", x: 1, y: 3.1}, {g: "B", x: 2, y: 3.0}, {g: "B", x: 3, y: 3.6},
>   {g: "B", x: 4, y: 3.5}, {g: "B", x: 5, y: 4.2}
> ]
> // The least-squares line of one group, drawn from x = 0.5 to x = 5.5.
> tgLine = (g) => {
>   const pts = tgPoints.filter((p) => p.g === g);
>   const mx = d3.mean(pts, (p) => p.x);
>   const my = d3.mean(pts, (p) => p.y);
>   const slope = d3.sum(pts, (p) => (p.x - mx) * (p.y - my)) / d3.sum(pts, (p) => (p.x - mx) ** 2);
>   return [0.5, 5.5].map((x) => ({g, x, y: my + slope * (x - mx)}));
> }
> tgShown = tgPoints.filter((p) => tgGroups.includes(p.g))
> tgLines = tgGroups.flatMap(tgLine)
> Plot.plot({
>   width: 400, height: 260, grid: true,
>   x: {domain: [0, 6], label: "x"}, y: {domain: [0, 6], label: "y"},
>   color: {domain: ["A", "B"], range: ["#0072B2", "#D55E00"], legend: true},
>   marks: [
>     tgLayers.includes("points") ? Plot.dot(tgShown, {x: "x", y: "y", fill: "g", r: 5}) : null,
>     tgLayers.includes("fitted lines") ? Plot.line(tgLines, {x: "x", y: "y", z: "g", stroke: "g", strokeWidth: 2}) : null
>   ]
> })
> ```
>
> With both groups shown, the steeper line of group A crosses the line of group B. Hiding the points leaves the two lines, and hiding group B leaves group A alone on the same axes.

## 7 Exercise

> **NOTE:**
>
> **Exercise 1 (Fix the axes of a density with a slider)** A figure draws the density of a [Gaussian distribution](https://morrison-lab.github.io/pds/random-variables.html#def-normal) with mean 0. A slider sets the standard deviation from 0.2 to 3, and starts at 1. The code draws the curve from 4 standard deviations below the mean to 4 above it, and sets no range for either axis. [Figure 1](#fig-density-rescaled) shows the figure at two settings of the slider.
>
> Show R code
>
> ``` downlit
> library(ggplot2)
>
> density_curves <- tidyr::expand_grid(
>   sd = c(0.5, 2),
>   z = seq(-4, 4, by = 0.05)
> ) |>
>   dplyr::mutate(
>     x = sd * z,
>     density = dnorm(x, sd = sd),
>     setting = paste("Standard deviation", sd)
>   )
>
> density_plot <- ggplot(density_curves, aes(x = x, y = density)) +
>   geom_line(color = "#0072B2", linewidth = 1) +
>   labs(x = "Value, x", y = "Density")
>
> density_plot + facet_wrap(vars(setting), scales = "free")
> ```
>
> [![Two panels, for a standard deviation of 0.5 and of 2. The two bell curves have the same shape and fill their panels in the same way. Only the tick labels differ.](interactive-figures_files/figure-html/fig-density-rescaled-1.png)](interactive-figures_files/figure-html/fig-density-rescaled-1.png "Figure 1: The figure at two settings of its slider.")
>
> Figure 1: The figure at two settings of its slider.
>
> Choose a fixed range for each axis.

> **NOTE:**
>
> *Solution*. Fix the horizontal axis at `[-6, 6]` and the vertical axis at `[0, 1]`.
>
> - At the starting setting the curve is 0.4 high, and almost all of it is between $-3$ and 3. Both ranges leave room for it to widen and to grow.
> - At a standard deviation of 0.2 the curve is 2 high. A vertical axis that reached 2 would squeeze the starting curve into the bottom fifth of the plot, so the axis cuts off the narrowest curves.
> - At a standard deviation of 3 the code draws the curve from $-12$ to 12. A horizontal axis that held all of it would squeeze the starting curve into the middle quarter of the plot, so the axis cuts off the tails of the widest curves.
>
> [Figure 2](#fig-density-fixed) shows the same two settings on the fixed axes.
>
> Show R code
>
> ``` downlit
> # The narrowest curves, below a standard deviation of 0.4, leave the top
> density_plot +
>   facet_wrap(vars(setting)) +
>   coord_cartesian(xlim = c(-6, 6), ylim = c(0, 1))
> ```
>
> [![Two panels with the same axes. The curve for a standard deviation of 0.5 is tall and narrow, and the curve for 2 is low and wide.](interactive-figures_files/figure-html/fig-density-fixed-1.png)](interactive-figures_files/figure-html/fig-density-fixed-1.png "Figure 2: The same two settings of the slider, on fixed axes.")
>
> Figure 2: The same two settings of the slider, on fixed axes.
>
> A live version of [Figure 2](#fig-density-fixed) lets the reader move the slider:
>
> Show JavaScript code
>
> ``` js
> viewof dnSd = Inputs.range([0.2, 3], {value: 1, step: 0.1, label: "standard deviation"})
> ```
>
> Show JavaScript code
>
> ``` js
> dnCurve = d3.range(-6, 6.001, 0.02).map((x) => ({
>   x, density: Math.exp(-0.5 * (x / dnSd) ** 2) / (dnSd * Math.sqrt(2 * Math.PI))
> }))
> Plot.plot({
>   width: 500, height: 280, grid: true,
>   x: {domain: [-6, 6], label: "Value, x"}, y: {domain: [0, 1], label: "Density"},
>   marks: [Plot.line(dnCurve, {x: "x", y: "density", stroke: "#0072B2", strokeWidth: 3, clip: true})]
> })
> ```

## Further reading

- [Multi-panel figures](https://clauswilke.com/dataviz/multi-panel-figures.html) ([Wilke 2019](#ref-wilke2019)): why the panels of a figure should share their axis ranges, as the settings of a slider should.
- [Don’t go 3D](https://clauswilke.com/dataviz/no-3d.html) ([Wilke 2019](#ref-wilke2019)): why a 3D plot that the reader can rotate avoids a problem of a printed one.

## References

Wilke, Claus O. 2019. *Fundamentals of Data Visualization*. Online edition of the book published by O’Reilly Media. <https://clauswilke.com/dataviz/>.

Back to top
