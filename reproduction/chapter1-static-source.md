# Original figure-generating source for the reused panels

```{r}
#| label: fig-observed-vehicles
#| fig-cap: "Observed relationship between vehicle weight and fuel economy in the mtcars dataset."
#| fig-width: 7
#| fig-height: 4.5

library(ggplot2)
library(scientivis)

ggplot(mtcars, aes(x = wt, y = mpg)) +
  geom_point(
    colour = "#C65A16",
    size = 2.8
  ) +
  labs(
    x = "Vehicle weight (1,000 lb)",
    y = "Fuel economy (miles per US gallon)"
  ) +
  theme_scientivis("compact")
```

```{r}
#| label: fig-estimated-vehicles
#| fig-cap: "Estimated mean fuel economy and pointwise 95% confidence intervals under a simple linear regression model."
#| fig-width: 7
#| fig-height: 4.5

ggplot(vehicle_predictions, aes(x = wt, y = fit)) +
  geom_ribbon(
    aes(ymin = lwr, ymax = upr),
    fill = "#C65A16",
    alpha = 0.18
  ) +
  geom_line(
    colour = "#C65A16",
    linewidth = 1
  ) +
  labs(
    x = "Vehicle weight (1,000 lb)",
    y = "Estimated mean fuel economy (mpg)"
  ) +
  theme_scientivis("compact")
```

```{r}
#| label: fig-fixed-aesthetic
#| fig-cap: "Petal length and petal width represented using a fixed point color."
#| fig-width: 7
#| fig-height: 4.5

library(ggplot2)
library(scientivis)

ggplot(
  iris,
  aes(x = Petal.Length, y = Petal.Width)
) +
  geom_point(
    colour = "#C65A16",
    size = 2.5,
    alpha = 0.75
  ) +
  labs(
    x = "Petal length (cm)",
    y = "Petal width (cm)"
  ) +
  theme_scientivis("compact")
```

```{r}
#| label: fig-mapped-aesthetic
#| fig-cap: "Petal length and petal width with color and shape encoding flower species."
#| fig-width: 7
#| fig-height: 4.5

ggplot(
  iris,
  aes(
    x = Petal.Length,
    y = Petal.Width,
    colour = Species,
    shape = Species
  )
) +
  geom_point(
    size = 2.5,
    alpha = 0.85
  ) +
  scale_colour_manual(
    values = c(
      setosa = "#C65A16",
      versicolor = "#287D8E",
      virginica = "#59478A"
    )
  ) +
  labs(
    x = "Petal length (cm)",
    y = "Petal width (cm)",
    colour = "Species",
    shape = "Species"
  ) +
  theme_scientivis("compact")
```

```{r}
#| echo: false

measurements <- data.frame(
  group = c("A", "B", "C"),
  value = c(98, 100, 102)
)

knitr::kable(measurements)
```

```{r}
#| label: fig-zero-baseline
#| fig-cap: "Illustrative measurements represented by bars with a zero baseline."
#| fig-width: 6.5
#| fig-height: 4

measurement_plot <- ggplot(
  measurements,
  aes(x = group, y = value)
) +
  geom_col(
    fill = "#C65A16",
    width = 0.6
  ) +
  labs(
    x = "Group",
    y = "Measurement"
  ) +
  theme_scientivis("compact")

measurement_plot +
  scale_y_continuous(
    limits = c(0, 110),
    expand = expansion(mult = c(0, 0.02))
  )
```

```{r}
#| label: fig-truncated-baseline
#| fig-cap: "The same bars displayed with a truncated vertical axis. The restricted range exaggerates apparent differences in bar length."
#| fig-width: 6.5
#| fig-height: 4

measurement_plot +
  coord_cartesian(
    ylim = c(96, 104),
    expand = FALSE
  )
```

```{r}
#| label: fig-point-comparison
#| fig-cap: "A point-based representation emphasizing differences among the measurements without relying on bar lengths."
#| fig-width: 6.5
#| fig-height: 4

ggplot(
  measurements,
  aes(x = group, y = value)
) +
  geom_point(
    colour = "#C65A16",
    size = 3.5
  ) +
  scale_y_continuous(
    limits = c(96, 104),
    breaks = seq(96, 104, by = 2)
  ) +
  labs(
    x = "Group",
    y = "Measurement"
  ) +
  theme_scientivis("compact")
```

```{r}
#| label: fig-integrity-original
#| fig-cap: "Estimated regression slope and nominal 95% confidence interval represented using a horizontal interval."
#| fig-width: 6.5
#| fig-height: 3.5

integrity_plot_1 <- ggplot(
  integrity_result,
  aes(x = estimate, y = parameter)
) +
  geom_segment(
    aes(
      x = lower,
      xend = upper,
      yend = parameter
    ),
    colour = "#C65A16",
    linewidth = 1
  ) +
  geom_point(
    colour = "#C65A16",
    size = 4
  ) +
  coord_cartesian(
    xlim = c(-8, 0.5)
  ) +
  geom_vline(
    xintercept = 0,
    linetype = "dashed",
    colour = "grey50"
  ) +
  labs(
    x = "Estimated change in mpg per 1,000 lb",
    y = NULL
  ) +
  theme_scientivis("compact") +
  theme(
    axis.text.y = element_blank(),
    axis.ticks.y = element_blank()
  )

integrity_plot_1
```

```{r}
#| label: fig-integrity-alternative
#| fig-cap: "The same estimated regression slope and confidence interval represented using a vertical interval."
#| fig-width: 5
#| fig-height: 4.5

integrity_plot_2 <- ggplot(
  integrity_result,
  aes(x = parameter, y = estimate)
) +
  geom_errorbar(
    aes(ymin = lower, ymax = upper),
    colour = "#287D8E",
    linewidth = 1,
    width = 0.15
  ) +
  geom_point(
    colour = "#287D8E",
    shape = 18,
    size = 5
  ) +
  geom_hline(
    yintercept = 0,
    linetype = "dashed",
    colour = "grey50"
  ) +
  coord_cartesian(
    ylim = c(-8, 0.5)
  ) +
  labs(
    x = NULL,
    y = "Estimated change in mpg per 1,000 lb"
  ) +
  theme_scientivis("compact")

integrity_plot_2
```

```{r}
#| label: fig-framework-ggplot
#| fig-cap: "A scatterplot constructed using the ordinary ggplot2 workflow."
#| fig-width: 7
#| fig-height: 4.5

library(ggplot2)
library(scientivis)

framework_plot <- ggplot(
  faithful,
  aes(x = eruptions, y = waiting)
) +
  geom_point(
    colour = "#C65A16",
    size = 2.5,
    alpha = 0.75
  ) +
  labs(
    title = "Old Faithful geyser",
    x = "Eruption duration (minutes)",
    y = "Waiting time (minutes)"
  )

framework_plot
```

```{r}
#| label: fig-framework-scientivis
#| fig-cap: "The same scatterplot with an Compact ScientiVis theme."
#| fig-width: 7
#| fig-height: 4.5

framework_plot +
  theme_scientivis("compact")
```

