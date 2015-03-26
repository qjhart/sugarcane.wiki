# Methodology Overview

The methodology for developing the sugarcane field burn maps is quite simple, and based almost exclusively on an existing MODIS product, the MODIS Burned area product (MCD45A1), along with the locations of the sugarcane fields as provided to the application.  These data are compared, to determine the overlapping regions, and therefore give an indication of when and where field burning has occurred.

The primary work for this project has been to build an automated system to do this processing on a case by case basis for new sets for fields as supplied to the application.  Most of the processing is performed in a PostGIS database.

## MODIS MCD45A1 Product

The [MODIS Burned area product (MCD45A1)](https://lpdaac.usgs.gov/products/modis_products_table/mcd45a1) is a monthly Level-3 gridded 500-meter product, that describes the day that a particular pixel was burned throughout the year. Fires are determined by detecting rapid changes in bands most affected by burning vegetation.  Pixels are compared over the course of about 2 weeks, so areas under clouds can eventually be detected.   Changes are compared to a certain threshold level, but this value is not reported and there is not an estimate on the extent of the burning in the pixel.  

In addition to the burn date, the product includes supporting information regarding the detection and the underlying land cover for the pixel.

Produced from both the Terra and Aqua MODIS-derived daily surface reflectance inputs, It provides varied quality assessment information and a single summary quality assessment score for each pixel.

The algorithm incorporates a bidirectional reflectance distribution function (BRDF) model-based change detection for seasonal variations in the sun angle, and a statistical method for determining the probability of a changed or burned pixel.  Each monthly MCD45A1 product uses three months of daily reflectance data.

## Processing

Figure *M.1* shows an overview of the processing used to automate the sugarcane field burning.

![Processing](https://docs.google.com/drawings/d/1PtmpvGwx_pQbLexxzQ2jsMwgoRkbcoaE0JJwZplFA7g/pub?w=960&h=720)

The two inputs are the MCD45A1 products (on the right), and the field locations (upper left).  The output are the maps of burned area locations, (bottom left).

MCD454A1 collection is a periodic event, where data for a number of MODIS tiles are checked, and if they are available, are downloaded from an FTP site.  The current requests spanned 5 different tiles.  These tiles are imported into a [Grass Database](http://grass.osgeo.org/) The grass database provides a good interactive platform for the data for testing and evaluation purposes.

A new request comes to the system as a list of fields and their locations.  Although the original plan was for CARB to standardize a format for that input, the data as provided by the growers was often technically challenging enough that UC Davis assumed the role of standardizing the incoming field data. This included accommodations to the format, the type of geometry used, the identifier, and the coordinate system of the incoming data.  UC Davis would verify the incoming data, and modify as appropriate.  The automated system supports incoming data as either ESRI shapefiles or KML files. 

From those inputs, a buffer is added to each field of about half the width of a MODIS pixel, and then overlapping pixels are found by finding all pixels with a centroid in that buffered field location.

The MCD45A1 rasters are then interrogated for their values at each of these locations.  This is done for every month in the timeframe of interest.  Inside the database, these monthly data are aggregated together.  The fields corresponding to any of the burned pixels are identified.  These data are then summarized and reported in both a tabular and map format. 

The tabular format shows for each field, how many pixels overlap that field, and how many of them where burned, and then the particular days of burning for any pixel within the field.  The map format is a KML file that includes the following layers:

* The input fields
* The buffered fields
* All overlapping MODIS pixels
* The burned pixels
* The burned fields

The burned fields data is basically equivalent to the summary table provided.

## Yearly Field Burn Maps

The automated process works well, but does need to be run with every new set of fields.  An alternative method that was added in the project extension was to provide yearly summary burn maps for large regions of Brazil.  This would allow CARB to directly respond to new field evaluations without the requirement to go through the automated process.  The processing is very similar to the above, however, burned pixels for the entire region are reported.  

In addition, a few modifications where made to the reported burned pixels.  First, the pixel data was combined with administrative boundaries for Both Brazil and Costa Rica.  Each burned pixel includes an indication of the country and state of origin.   Also, for each region, overall statistics of the burns were calculated to determine the normal time of sugarcane burning.  In addition to the actual doy for the burns, the offset from this average time is also reported.  This can help determine burns not consistent with sugarcane harvesting.



