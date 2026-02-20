# Fortsetter fra voll.R

voll_wide  |>  
  # Datasettet sendes til gt() for å lage en tabell
  gt() |> 
  # definerer hvordan hver celle skal farges
  data_color(
    # kolonnene som skal farges er alle bortsett fra år.
    columns = -any_of("year"),
    # definerer funksjonen som farger cellene
    fn = scales::col_numeric(
      # bruker fargepaletten "Blue-Red 3", med 13 ulike farger på skalaen
      colorspace::diverge_hcl(n = 13, palette = "Blue-Red 3"), 
      # rekkevidden for fargeskalaen skal være ...
      domain = range(
        # ... alt i voll_Wide, bortsett fra første kolonne som er år.
        select(voll_wide, -1)))
  )
