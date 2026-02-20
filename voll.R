library(tidyverse)
library(gt)

voll <- read_csv2("data/voll.csv")

voll <- voll |> 
  select(3:4) |> 
  rename(
    tid = 1, 
    temp = 2
  ) |> 
  mutate(
    tid = my(tid)
  )

voll_wide <-
  voll |>
  arrange(tid) |>
  mutate(year = year(tid)) |>
  group_by(year) |>
  mutate(temp_id = row_number()) |>
  ungroup() |>
  select(year, temp_id, temp) |>
  pivot_wider(
    id_cols = year,
    names_from = temp_id,
    values_from = temp,
    names_prefix = "temp_" 
  )

voll_wide |> tail()

voll_wide <- voll_wide  |>  
  slice(-nrow(voll_wide))



