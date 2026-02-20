library(tidyverse)
library(gt)

# Data fra: https://www.metoffice.gov.uk/hadobs/hadcet/data/download.html
# Merk at kilden sier dataene er lagra i "BADC-CSV" format - noe som ikke stemmer.

# Last inn data
centeng <- read_table("data/meantemp_monthly_totals.txt", skip = 4)

centeng |> tail()

# Fjern data fra 2026, fordi det er missing (-99)
centeng <- centeng |> 
  slice(-nrow(centeng))

# Fjern kolonna "annual" - for nå.
centeng_mo <- centeng |> 
  select(-Annual)

# Enkel tabell uten noe mer
centeng_mo |> 
  gt()

# Lag tabell og fargelegg hver celle ut fra hvor varmt eller kaldt det er
centeng_mo |> 
  gt() |> 
  data_color(
    columns = -any_of("Year"),
    fn = scales::col_numeric(
      colorspace::diverge_hcl(n = 13, palette = "Blue-Red 3"), 
      domain = range(
        select(centeng, -1)))
  )

# Samme kode, men nå har vi med årlig snitt
centeng |> 
  gt() |> 
  data_color(
    columns = -any_of("Year"),
    fn = scales::col_numeric(
      colorspace::diverge_hcl(n = 13, palette = "Blue-Red 3"), 
      domain = range(
        select(centeng, -1)))
  )
