# Sugarcane Field Reporting Progress Report
# *2014-06 thru 2014-12*

Major task categories for this time frame included automated report
generation, including the processing for a new region, Costa Rica.
This included modifications to the overall processing with the addition
of new MODIS tiles.

Incremental updates of the GIS database for processing of the 2014
Burn Summary Maps.

Preparation of a project in a content management system to make the
application available at the end of the project, and to allow others to
carry it forward.

The initialization of algorithm development of the Landsat 8 based
processing.

## Automated Report Generation

The major processing component for the automated report generation
came from the new requirement to expand the automated processing to
Costa Rica.  This involved modification of the current methodology to
include an additional MODIS Tile (h09v07) to support processing of
automated request *catsa_costa-rica*.  Data was 


### Deliverables

Seven sugarcane fields were processed for burn years 2012,
and 2013. KML deliverables were made available for all fields.

Date | Identifier | Producer | Field | Data | Notes
 --- | --- | --- | --- | --- | --- |
 8/18/2014 | sao_joao | Usina Sao Joao | Sao Joao | [data](https://drive.google.com/file/d/0B2gH34NLQLU-Q251NHdvMjBvWkk/edit?usp=sharing) | 
8/20/2014 | catsa_costa-rica | catsa |  | [data](https://drive.google.com/file/d/0B2gH34NLQLU-cFhPaUllUDZnMlU/edit?usp=sharing) | 
9/19/2014 | bunge-frutal | Bunge | Frutal | [data](https://drive.google.com/file/d/0B2gH34NLQLU-QlhYT2VaaVRCSGs/edit?usp=sharing) | 
10/3/2014 | biosev_lem | biosev | Usina Cresciumal  | [data](https://drive.google.com/?tab=mo&authuser=0#folders/0B2gH34NLQLU-MDZqalNSUkNaZlE) | 
10/3/2014 | biosev_sel | BioSev | Santa Elisa | [data](https://drive.google.com/?tab=mo&authuser=0#folders/0B2gH34NLQLU-MDZqalNSUkNaZlE) | 
10/3/2014 | biosev_umb | BioSev | Unidade MB | [data](https://drive.google.com/?tab=mo&authuser=0#folders/0B2gH34NLQLU-MDZqalNSUkNaZlE) | 
10/3/2014 | biosev_vro | Biosev | Vale do Rosario | [data](https://drive.google.com/?tab=mo&authuser=0#folders/0B2gH34NLQLU-MDZqalNSUkNaZlE) | 

* *sao_joao* - Data Sent via Email.
* *catsa_costa-rica* - This is a new region, Costa Rica and requires a new set of MODIS tiles.

## Burn Summary Maps

Complete 2014 Burn Summary maps is pending on completion of the MODIS
MCD45A1 Burn product for the completion of the 2014 Burn area
summaries.

### Deliverables

* MCD45A1 data for tiles h12v10, h12v11, h13v11, h13v10, h09v07 were
  downloaded and verified through September 2014.
  
## Evaluation Support

The original proposal identified a 4 MODIS tiles as proposed study
area.  ARB later identified the need to evaluate sugarcane fields
outside this area, in Costa Rica.  It was decided to expand the
original scope to provide support for this region, both for the
automated processing, as well as the 2014 burn area summaries.

### Deliverables

* Updates to the processing algorithm to allow for the new MODIS tiles.

## Cloud Based Processing Evaluation

We started the evaluation process of using Google Earth Engine, as a
cloud based processing methodology for burn area detection.
Evaluation of the product identified that currently the MODIS MCD45A1
product does not exist in that environment, while Landsat,
specifically Landsat 8, does.  The decision was made to move forward
by examining the feasibility of a Landsat 8 based product, comparing
it to the existing methodology.
