# Sugarcane Field Burning
## Final Report Quinn Hart 2015-03-15

This proposal developed an automated method to determine how much sugarcane harvesting was burned as compared to mechanical harvesting.  The basic idea is that sugarcane farm boundaries are input into the system, and the amount of burning over those regions are calculated.  This proposal primarily uses the MODIS burned area product (MCD45A1) as a simple method of determining the amount of burning occurring during the harvesting.

Tasks for the project included:
* Application and Development
* Automated Report Generation
* 2013 and 2014 MODIS Burn Summary Maps
* Evaluation Support
* Cloud-based Processing Evaluation

##  Application and Development
We developed core processing for the sugarcane fields, and provided data to CARB.  From those input data, we developed a workflow, which processed these data, and provided detailed reports for the sugarcane processes, and  summaries of the burning.  We provided CARB with all the MODIS pixels used in the image processing.  CARB has reviewed and approved the methodology and the reports generated in this application development. 

We have provided the source code for the project, in an open repository (https://github.com/qjhart/sugarcane). The code is executed primarily in PostGIS, and open source spatial database; and Grass, an open source GIS tool which is used to process the raster imagery.  The repository includes all the code needed to create and maintain the GRASS database, and to process the requests and create the output KML summarizations.

Further information is available for the [Application Development](Application Development)

## Automated Report Generation

We have delivered burn summary maps, allowing CARB will be able to process incoming request in-house.  However, we continued to support automated summary generation to allow CARB the ability to compare their results with UC Davis results.  More detailed information regarding can be found regarding the [Automated Report Generation](Automated Report Generation).

### Deliverables
* CARB submitted a number of new sugarcane fields in a mutually agreeable format.   UCD processed the fields and returned automatically generated reports in the form of KML files.
* The service was maintained for the duration of the project.
* The summaries included a table of estimates of acreage burned on a per-field basis.

## 2013 and 2014 MODIS Burn Summary Maps

We provided Burned Area Summary map for years 2011,2012, 2013, and 2014, for the regions originally proposed, as well as an extension to those regions based on additional field processing requests.  These maps provide the basis for CARB to develop in-house processing of sugarcane burn requests. 

### Deliverables:
* We delivered a number of maps showing all the MODIS derived burned area pixels, in a vector-based format.  Each polygon corresponds to a MODIS pixel, and includes a summary of the day(s) of year the burn occurred.   

##  Evaluation Support

UC Davis supported a number of expanded evaluation of the generated results.  In particular, to support CARB’s burned area claims, UC Davis compared MODIS derived product to similar products derived from higher resolution imagery, most notably Landsat 7 and Landsat 8.   UC Davis provided evaluation as requested.

#### Deliverables:
* UC Davis will provide extended evaluation support if required by CARB for the purposes of validating CARB’s original Burn summary evaluations.
* UC Davis will include higher resolution imagery and value added products to support or moderate CARB’s original MODIS based assessment
* UC Davis will include some textual content for these evaluations.

## Cloud-based Processing Evaluation
UC Davis will investigate additional cloud-based processing environments for alternative evaluation methods of burned area detection.  The advantage of using a cloud based solution is that it eliminates the current requirement of locally processing satellite data, which is a burden for continued efforts by CARB.  Additionally, it provides a path to updating the processing methodology for new satellite sourced data.  UC Davis will investigate Google’s Earth Engine processing environment as potential platform for new detection methodologies.
Deliverables:
UC Davis will investigate Earth Engine as a potential platform for sugar-cane burning detection.
UC Davis will include some higher resolution (eg. Landsat) imagery in it’s investigations.
UC Davis will investigate potential scripting methods to automate the evaluation. 
Notes:
UC Davis will investigate alternative platforms if any alternative viable solutions become apparent.






# Methodology Overview

Get Field List
Verify the fields are correct
Get a map of what was burned
Determine which fields were burned
Summarize the total number of fields
Compare to reported values
Adjust appropriately



## Original Proposal

## Proposal Update