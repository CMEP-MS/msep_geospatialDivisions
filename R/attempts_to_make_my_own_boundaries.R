library(msepBoundaries)
library(mapview)
library(mapedit)
library(sf)
library(leaflet)
library(leaflet.extras)

# make a nice background map
m <- leaflet() |> 
  addProviderTiles(providers$CartoDB.Positron)

# let's pull out just the coastal subbasins
subbasins_coastal <- subbasins_full |> 
  selectFeatures(map = m)

mapview(subbasins_coastal)

# pull out the huc10s in that boundary to work with
huc10s_coastal1 <- st_intersection(subbasins_coastal,
                                  st_transform(huc10_full,
                                               crs = st_crs(subbasins_coastal)))
huc10s_coastal <- huc10s_coastal1 |> 
  selectFeatures(map = m)

mapview(huc10s_coastal,
        alpha.regions = 0.1) 

huc10s_coastal_combined <- st_combine(huc10s_coastal) |> 
  st_as_sf()


my_boundaries <- mapview(huc10s_coastal_combined,
        alpha.regions = 0.1) |> 
  editMap()




huc12s_coastal <- st_intersection(subbasins_coastal,
                                  st_transform(huc12_full,
                                               crs = st_crs(subbasins_coastal)))
hucs_coastal <- mapview(huc12s_coastal, alpha.regions = 0.05) +
  mapview(huc10s_coastal, alpha.regions = 0, color = "red")

hand_drawn <- mapview(outline_full, alpha.regions = 0.1) |> 
  editMap()

hucs_coastal +
  mapview(hand_drawn$drawn, color = "navy", lwd = 5)


# Start splitting into groups
huc12s_StLouisBayMain <- selectFeatures(huc12s_coastal,
                                        map = m,
                                        viewer = browserViewer())



huc10s_Sound <- selectFeatures(huc10s_coastal,
                               map = m)

selectFeatures(huc10s_coastal,
               provider = "CartoDB.Positron")

# test <- editAttributes(subbasins_coastal,
#                        col_add = TRUE,
#                        provider = "CartoDB.Positron")

test <- mapview(subbasins_coastal) |> 
  editMap



