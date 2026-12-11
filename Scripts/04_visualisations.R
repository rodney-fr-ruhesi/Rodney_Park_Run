# Plots - new

finish_times_plot <- 
  ggplot(data = run_data_clean |> 
           mutate(rolling_avg = zoo::rollmean(time_min, k = 5, fill = NA)),
         mapping = aes(x = event_date, y = time_min)) +
  geom_line() +
  geom_point() +
  geom_line(aes(y = rolling_avg), color = "steelblue", linewidth = 1) +
  scale_y_continuous(
    breaks = seq(20, 30, by = 1)) +
  scale_x_date(
    date_labels = "%b-%Y",
    date_breaks = "1 month") +
  labs(
    x     = "Date",
    y     = "Minutes",
    title = "Parkrun Finish Times Over Time",
    caption = "Rodney's 5km Park Run time over the years\nBlue line = 5-run rolling average") +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
 
finish_times_plot


