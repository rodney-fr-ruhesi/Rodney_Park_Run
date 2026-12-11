An R project for analysing my personal parkrun results. It imports the run history from an Excel workbook, cleans and standardises the data, calculates summary statistics, and plots finish times over time.

**Project structure**

Rodney_Park_Run/
├── Scripts/
│   ├── 00_master.R             # Runs the whole pipeline in order
│   ├── 01_load_packages.R      # Installs and loads required packages
│   ├── 02_functions.R          # Custom helper functions (placeholder)
│   ├── 03_load_data.R          # Imports and cleans the raw data
│   └── 04_visualisations.R     # Produces the finish-time plot
└── README.md

**Pipeline**

Run Scripts/00_master.R to execute the full analysis. It sources the scripts in order:

Load packages (01_load_packages.R): uses pacman to install and load the packages needed for data management, tables, and dashboards.
Load functions (02_functions.R): reserved for custom helper functions.
Load data (03_load_data.R):

1) Imports the raw parkrun results from an Excel file.
2) Standardises column names with janitor::clean_names() and renames them to clearer labels (event location, event number, finishing position, event date).
3) Converts age grade to a percentage and event date to a date.
4) Converts finish times from H:MM:SS.ms or MM:SS.ms strings into decimal minutes (time_min), e.g. 28:45.00 becomes 28.75.
5) Calculates the mean, range, maximum, and minimum finish times.
6) Visualisations (04_visualisations.R): plots finish times by date, with individual runs as points and a 5-run rolling average as a line.

**Requirements**
R and RStudio
The packages installed by 01_load_packages.R, mainly tidyverse, janitor, rio, zoo, and pacman
