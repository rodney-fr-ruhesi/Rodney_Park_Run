# Load raw data from Excel file into a data frame - new
run_data <- import("/Users/rodneyruhesi/Documents /Fitness/park_run_data/Park run data .xlsx")

# Clean and reshape the raw data into an analysis-ready format
run_data_clean <- run_data %>%

  # Standardise all column names to lowercase with underscores (e.g. "Run Number" -> "run_number")
  janitor::clean_names() %>%

  # Rename columns to clearer, more descriptive names
  rename(
    event_location = event,      # full name of the parkrun location
    event_number   = run_number, # the run number for that specific course
    position       = pos,        # finishing position in the race
    event_date     = run_date 
  ) %>% 

  # make all age_grade values percentages 
  # make event_date a date 
  mutate(age_grade = round(age_grade * 100, 1),
         event_date = as.Date(event_date)) %>% 
  
  # Reformat the time column from raw "H:MM:SS:ms" strings into a readable format.
  # For sub-hour times (e.g. parkrun): "MM:SS.ms" e.g. "25:07.00"
  # For times with hours (e.g. half marathon): "H:MM:SS.ms" e.g. "2:10:50.12"
  mutate(
    time = sapply(strsplit(time, ":"), function(t) {

      # Split the string on ":" and extract each component as an integer
      h  <- as.integer(t[1]) # hours
      m  <- as.integer(t[2]) # minutes
      s  <- as.integer(t[3]) # seconds
      ms <- as.integer(t[4]) # milliseconds

      if (h == 0) {
        # No hours — format as MM:SS.ms (e.g. "25:07.00")
        sprintf("%02d:%02d.%02d", m, s, ms)
      } else {
        # Has hours — format as H:MM:SS.ms (e.g. "2:10:50.12")
        sprintf("%d:%02d:%02d.%02d", h, m, s, ms)
      }
      })
  ) %>% 
  
  # Convert the formatted `time` string into a decimal number of minutes.
  # This makes the time easy to use in calculations and plots.
  # e.g. "28:45.00" → 28 + 45/60 → 28.75 minutes
  mutate(
    time_min = sapply(strsplit(time, "[:.]"), function(p) {
      # strsplit splits `time` on either ":" or "." (the regex "[:.]")
      # e.g. "28:45.00" → c("28", "45", "00")
      # p[1] = minutes, p[2] = seconds

      as.numeric(p[1]) +   # whole minutes
        as.numeric(p[2]) / 60  # seconds converted to a fraction of a minute
    }),
  ) 

# Counts 
avg_time <- mean(run_data_clean$time_min)
range_time <- range(run_data_clean$time_min)
max_time <- max(run_data_clean$time_min)
min_time <- min(run_data_clean$time_min)

