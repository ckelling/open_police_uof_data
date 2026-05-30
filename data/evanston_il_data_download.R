###
### Downloading Evanston, Illinois Data
###

library(jsonlite)
library(dplyr)
library(lubridate)
library(here)

###
### General incident-level information
###
url <- "https://services3.arcgis.com/RVAJnWJd9M0xRdYG/ArcGIS/rest/services/EPD_Use_of_Force/FeatureServer/0/query?where=1=1&outFields=*&returnGeometry=true&outSR=4326&f=json"

#convert to dataframe
data <- fromJSON(url)
df <- as.data.frame(data$features)

#combine features and coordinates
all_df <- cbind(df$attributes, df$geometry)

#analyze date to save file
dates <- as_datetime(all_df$incidentdate/1000)
range(dates)

#save incident file
write.csv(all_df, here("12_17_25_updated_data/evanston_il_2018_23.csv"))

#spatial projection information
meta_url <- "https://services3.arcgis.com/RVAJnWJd9M0xRdYG/ArcGIS/rest/services/EPD_Use_of_Force/FeatureServer/0?f=json"
meta <- fromJSON(meta_url)
meta$spatialReference
# $wkid
# [1] 102671
# 
# $latestWkid
# [1] 3435


###
### Additional information about incidents
###
url1 <- paste0(
  "https://services3.arcgis.com/RVAJnWJd9M0xRdYG/ArcGIS/rest/services/",
  "EPD_UseOfForce_Incidents_Officers_join/FeatureServer/0/query?",
  "where=1=1&outFields=*&returnGeometry=false&f=json"
)

#convert to dataframe
officers_data <- fromJSON(url1)
officers_df <- as.data.frame(officers_data$features$attributes)

#save officer file
write.csv(officers_df, here("12_17_25_updated_data/evanston_il_2018_23_officer.csv"))


url2 <- paste0(
  "https://services3.arcgis.com/RVAJnWJd9M0xRdYG/ArcGIS/rest/services/",
  "EPD_UseOfForce_Incidents_Subjects_join/FeatureServer/0/query?",
  "where=1=1&outFields=*&returnGeometry=false&f=json"
)

#convert to dataframe
subjects_data <- fromJSON(url2)
subjects_df <- as.data.frame(subjects_data$features$attributes)

#save subject file
write.csv(subjects_df, here("12_17_25_updated_data/evanston_il_2018_23_subject.csv"))

