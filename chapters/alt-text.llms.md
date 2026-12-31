# Writing Alt Text

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Published

Last modified: 2026-12-31 09:46:37 (PST)

# 1 State the pattern in the figure

> **NOTE:**
>
> **Definition 1 (Alt text)**  
>
> The **alt text** of a figure is a short text that takes the place of the figure for a reader who cannot see it ([Wiktionary contributors 2026](#ref-wiktionary_alt_text)). A screen reader reads it aloud, and a browser shows it in place of an image that does not load.

> **NOTE:**
>
> **Example 1 (Two alt texts for one scatterplot)**  
>
> `data/faithful.csv` holds R’s [`faithful` data](https://stat.ethz.ch/R-manual/R-devel/library/datasets/html/faithful.html), a version of the data in Azzalini and Bowman ([1990](#ref-azzalini1990)). Each point of the [scatterplot](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-scatterplot) in [Figure 1](#fig-eruption-waits) and [Figure 2](#fig-eruption-waits-python) is one eruption of the Old Faithful geyser.
>
> ## R
>
> Show R code
>
> ``` downlit
> library(ggplot2)
> geyser <- readr::read_csv("data/faithful.csv", show_col_types = FALSE)
>
> geyser |>
>   ggplot(aes(x = eruptions, y = waiting)) +
>   geom_point(alpha = 0.5) +
>   expand_limits(x = 0, y = 0) +
>   labs(
>     x = "Eruption length (minutes)",
>     y = "Wait for the next one (minutes)"
>   )
> ```
>
> [![Scatterplot of the wait for the next eruption against the length of the eruption, both in minutes. The points form two groups. The 97 eruptions shorter than 3 minutes have a median wait of 54 minutes. The 175 longer ones have a median wait of 80 minutes. Within each group, the wait also tends to rise with the length.](alt-text_files/figure-html/fig-eruption-waits-1.png)](alt-text_files/figure-html/fig-eruption-waits-1.png "Figure 1: Time to the next eruption against the length of an eruption, for 272 eruptions of Old Faithful.")
>
> Figure 1: Time to the next eruption against the length of an eruption, for 272 eruptions of Old Faithful.
>
> ## Python
>
> Show R code
>
> ``` python
> import matplotlib.pyplot as plt
> import pandas as pd
>
> geyser = pd.read_csv("data/faithful.csv")
>
> fig, ax = plt.subplots(figsize=(5, 3.5), layout="constrained")
> points = ax.scatter(geyser["eruptions"], geyser["waiting"], alpha=0.5)
> label = ax.set_xlabel("Eruption length (minutes)")
> label = ax.set_ylabel("Wait for the next one (minutes)")
> limits = ax.set_xlim(left=0)
> limits = ax.set_ylim(bottom=0)
> plt.show()
> ```
>
> [![Scatterplot of the wait for the next eruption against the length of the eruption, both in minutes. The points form two groups. The 97 eruptions shorter than 3 minutes have a median wait of 54 minutes. The 175 longer ones have a median wait of 80 minutes. Within each group, the wait also tends to rise with the length.](alt-text_files/figure-html/fig-eruption-waits-python-1.png)](alt-text_files/figure-html/fig-eruption-waits-python-1.png "Figure 2: Time to the next eruption against the length of an eruption, for 272 eruptions of Old Faithful.")
>
> Figure 2: Time to the next eruption against the length of an eruption, for 272 eruptions of Old Faithful.
>
> > ❌ Image of a scatterplot of eruption length and waiting time.
> >
> > ✅ Scatterplot of the wait for the next eruption against the length of the eruption, both in minutes. The points form two groups. The 97 eruptions shorter than 3 minutes have a [median](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-sample-median) wait of 54 minutes. The 175 longer ones have a median wait of 80 minutes. Within each group, the wait also tends to rise with the length.
>
> The ❌ version names the plot and its axes. A reader who hears it does not learn that the eruptions come in two kinds, which is the main pattern in the figure. The ✅ version is the [alt text](#def-alt-text) of both figures. It gives the two groups, their sizes, and their usual waits.

Write [alt text](#def-alt-text) in three parts:

1.  the type of plot and what each axis shows,
2.  the numbers that a reader would take from the plot, such as the largest value or the center of each group,
3.  the pattern, such as a trend, a gap, or two groups.

Keep the first part short. Leave out your interpretation of the data, and put it in the text beside the figure.

These parts follow a study by Lundgard and Satyanarayan ([2022](#ref-lundgard2022)), in which 30 blind readers and 90 sighted readers ranked four kinds of descriptions of the same charts. The blind readers ranked statistics and trends as the most useful kinds. They ranked a description of the axes and marks among the least useful, and also a description that adds context or opinion. Many sighted readers preferred the added context, so a sighted author’s own taste is a poor guide here.

# 2 Give the caption and the alt text different jobs

Everyone reads the caption, and a reader who uses a screen reader hears the [alt text](#def-alt-text) as well. Do not repeat the caption in the alt text. Use the caption to say what the data are and where they came from. Use the alt text to say what the plot looks like.

If the caption already states the pattern, let the alt text give the numbers behind it.

# 3 Leave out what does not carry information

- Do not start with “Image of” or “Figure showing”, because a screen reader already says that it has reached an image.
- Name a color only when the text or the legend uses it to tell groups apart.
- Do not name the package or the functions that drew the figure.

# 4 Check the numbers against the data

[Alt text](#def-alt-text) is hard to proofread, because an author who sees the figure rarely reads it. It goes out of date when the data or the plot changes. Compute each number that the alt text states, and compare the two again after each change to the figure.

# 5 Set the alt text in each tool

- **Quarto and R Markdown code chunks:** set the `fig-alt` option of the chunk, for R and for Python. A chunk that draws several panels takes a list with [one entry for each panel](../chapters/set-diagrams.llms.md#give-each-panel-its-own-subfigure).
- **Images in Markdown:** add the attribute `fig-alt="..."` to the image. Quarto’s guide to [figures](https://quarto.org/docs/authoring/figures.html) shows an example.
- **ggplot2 outside a document:** add `labs(alt = "...")` to the plot, and read the text back with [`get_alt_text()`](https://ggplot2.tidyverse.org/reference/get_alt_text.html).
- **Observable Plot:** set the `ariaLabel` option of the plot.

# 6 Describe a complicated figure in the text

Some figures hold more than a few sentences can say. The [W3C tutorial on complex images](https://www.w3.org/WAI/tutorials/images/complex/) asks for two descriptions of such a figure: a short one in the [alt text](#def-alt-text), and a long one that gives the values and the trends. Put the long description on the page, as a paragraph or a table, where every reader can use it.

# 7 Exercise

> **NOTE:**
>
> **Exercise 1 (Alt text for five box plots)** R’s [`airquality` data](https://stat.ethz.ch/R-manual/R-devel/library/datasets/html/airquality.html) give the ozone level in New York on most days from May to September 1973. [Figure 3](#fig-ozone-by-month) shows a [box plot](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-boxplot) for each month, and [Table 1](#tbl-ozone-by-month) gives the [median](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-sample-median) and the largest value.
>
> Show R code
>
> ``` downlit
> ozone_days <- airquality |>
>   dplyr::filter(!is.na(Ozone)) |>
>   dplyr::mutate(month = factor(Month, labels = month.name[5:9]))
>
> ozone_days |>
>   ggplot(aes(x = month, y = Ozone)) +
>   geom_boxplot() +
>   expand_limits(y = 0) +
>   labs(x = "Month", y = "Ozone (parts per billion)")
> ```
>
> [![Five box plots of daily ozone, one for each month. The table after this figure gives the median and the largest value of each month.](alt-text_files/figure-html/fig-ozone-by-month-1.png)](alt-text_files/figure-html/fig-ozone-by-month-1.png "Figure 3: Daily ozone in New York, May to September 1973.")
>
> Figure 3: Daily ozone in New York, May to September 1973.
>
> Show R code
>
> ``` downlit
> ozone_summary <- ozone_days |>
>   dplyr::summarise(Median = median(Ozone), Largest = max(Ozone), .by = month) |>
>   dplyr::rename(Month = month)
>
> knitr::kable(ozone_summary)
> ```
>
> | Month     | Median | Largest |
> |:----------|-------:|--------:|
> | May       |     18 |     115 |
> | June      |     23 |      71 |
> | July      |     60 |     135 |
> | August    |     52 |     168 |
> | September |     23 |      96 |
>
> Table 1: Daily ozone by month, in parts per billion.
>
> An author puts this figure in a report without the table, and gives the figure the [alt text](#def-alt-text) “Box plots of ozone by month”.
>
> Give a better alt text for the report.

> **NOTE:**
>
> *Solution*. One possible [alt text](#def-alt-text) for the [box plots](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-boxplot) of ozone is:
>
> > Five box plots of daily ozone in parts per billion, one for each month from May to September. Ozone is highest in the middle of the summer. The [median](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-sample-median) rises from 18 in May to 60 in July, is 52 in August, and falls back to 23 in September. The highest single day, at 168, is in August.
>
> The first sentence names the plot and its axes. The rest gives the numbers and the pattern, which the author’s version leaves out. It does not say why ozone is higher in July, because that is an interpretation, and it belongs in the text beside the figure.
>
> The numbers are in the alt text because this author’s report has no table. Beside a table of the same numbers, the alt text can name the plot, state the pattern, and point to the table.

# Further reading

- [Complex images](https://www.w3.org/WAI/tutorials/images/complex/), from the W3C Web Accessibility Initiative: how to write a short and a long description of a chart, and how to connect the long one to the image.
- [Accessible visualization via natural language descriptions](https://arxiv.org/abs/2110.04406) ([Lundgard and Satyanarayan 2022](#ref-lundgard2022)): the study behind the three parts on this page, with four levels of description and an example of each.
- [Make figures accessible](https://morrison-lab.github.io/psw/chapters/teaching-illustrations.html#make-figures-accessible) in *Principles of Scientific Writing*: the rules for captions, [alt text](#def-alt-text), and shown code in teaching materials.

# References

Azzalini, Adelchi, and Adrian W. Bowman. 1990. “A Look at Some Data on the Old Faithful Geyser.” *Journal of the Royal Statistical Society Series C: Applied Statistics* 39 (3): 357–65. <https://doi.org/10.2307/2347385>.

Lundgard, Alan, and Arvind Satyanarayan. 2022. “Accessible Visualization via Natural Language Descriptions: A Four-Level Model of Semantic Content.” *IEEE Transactions on Visualization and Computer Graphics* 28 (1): 1073–83. <https://doi.org/10.1109/TVCG.2021.3114770>.

Wiktionary contributors. 2026. *Alt Text — Wiktionary, the Free Dictionary*. <https://en.wiktionary.org/wiki/alt_text>.

Back to top
