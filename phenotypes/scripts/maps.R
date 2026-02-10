# Make the map of the 8 genotypes from TB25 experimeny


#_________________________________________________________
#_________________________________________________________
# Libraries ----
#_________________________________________________________
#_________________________________________________________
library(sf)
library(ggplot2)
library(rnaturalearth)

#_________________________________________________________
#_________________________________________________________
# Path ----
#_________________________________________________________
#_________________________________________________________
dir <- "/home/vazeux/Documents/Postdoc_Noa/TB25/Materiel_biologique/"
df <- read.csv(file.path(dir, "TB25_passeport.csv"))


world <- ne_countries(scale = "medium", returnclass = "sf")
df_sf <- st_as_sf(df, coords = c("long", "lat"), crs = 4326)

#_________________________________________________________
#_________________________________________________________
# Map ssp ----
#_________________________________________________________
#_________________________________________________________
ggplot() +
  geom_sf(data = world, fill = "grey90", color = "grey70") +
  geom_sf(data = df_sf, aes(color = all_coalesced_ssp), size = 3) +
  coord_sf(xlim = c(-10, 80), ylim = c(5, 55)) +
  theme_minimal()


#_________________________________________________________
#_________________________________________________________
# Map genotypes ----
#_________________________________________________________
#_________________________________________________________
col_vect <- c(TCC_026 = "#8dd3c7ff",
              TCC_033 = "#ffffb3ff",
              TCC_042 = "#bebadaff",
              TCC_182 = "#fb8072ff",
              TCC_209 = "#80b1d3ff",
              TCC_299 = "#fdb462ff",
              TCC_395 = "#b3de69ff",
              TCC_547 = "#fccde5ff")
ggplot() +
  geom_sf(data = world, fill = "grey90", color = "grey70") +
  geom_sf(data = df_sf, aes(color = UNIBO_code), size = 3) +
  scale_color_manual(values = col_vect) +
  coord_sf(xlim = c(-10, 80), ylim = c(5, 55)) +
  theme_minimal()

