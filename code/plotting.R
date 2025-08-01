plot_hypotheses <- function(x, hyp) {
  hyp_infos <- as_tibble(hyp, rownames = "Hypothesis") %>%
    rename(equation = value) |>
    mutate(direction = case_when(
      str_detect(equation, "<") ~ "<",
      str_detect(equation, ">") ~ ">",
      TRUE ~ NA_character_
    ))
  
  hyp_samples <- x$samples |> as_tibble()
  names(hyp_samples) <- hyp_infos$Hypothesis
  hyp_samples <- hyp_samples %>%
    pivot_longer(cols = everything(),
                 names_to = "Hypothesis",
                 values_to = "Estimate") %>%
    arrange(Hypothesis, Estimate)
  
  # Calculate the maximum density for each hypothesis
  max_densities <- hyp_samples %>%
    group_by(Hypothesis) %>%
    summarise(max_density = max(density(Estimate)$y))
  
  # Join max_densities to hyp_infos
  hyp_infos <- hyp_infos %>% 
    left_join(max_densities, by = "Hypothesis") |> 
    mutate(
      y_position = as.numeric(fct_rev(factor(Hypothesis))),
      rect_height = 0.9  # This will be used to scale the rectangles
    )
  
  p <- hyp_samples |>
    ggplot(aes(x = Estimate, y = fct_rev(Hypothesis))) +
    labs(y = "Hypotheses", x = "Model parameter/contrast variable") +
    stat_halfeye(
      fill = "skyblue",
      slab_alpha = .75,
      point_interval = "median_qi",
      .width = c(0.66, 0.95)
    ) +
    geom_rect(
      data = hyp_infos,
      inherit.aes = FALSE,
      aes(
        xmin = 0,
        xmax = ifelse(direction == "<", -Inf, Inf),
        ymin = y_position,
        ymax = y_position + rect_height,
        y = NULL
      ),
      fill = "darkblue",
      color = NA,
      alpha = .2
    ) +
    geom_vline(xintercept = 0, linetype = "dotted")
  
  return(p)
}
