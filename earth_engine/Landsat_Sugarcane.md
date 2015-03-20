# Sugarcane Field Burning

The goal of this project is to determine whether certain sugarcane
fields have been burned in either 2013 or 2014, and compare a
Landsat-8 based version to a version based on a MODIS burn product.

## Participants

* Quinn Hart <qjhart@ucdavis.edu>
* Gail Lampinen <gslampinen@ucdavis.edu>

## Background

As part of the Low Carbon Fuel Standard (LCFS) which aims to reduce
emissions from transporation fuels, California gives carbon credits
for ethanol produced in Brazil, but the size of these credits is based
on whether the sugarcane fields have been mechanically harvested or
burned.

Currently, the project uses a monthly MODIS based burn product to
determine whether or not fields have been burned.  Here we look at
some simple methods to use LandSAT 8 to preform a similar task.

# Project Overview

In the goal for the project is that AHB will send a set of fields from
which the sugarcane was harvested.  Along with the shapes, they
receive a self-reporting document which declares whether the fields we
manually or mechanically harvested.  We will then compare our burn
estimations using a simple Burned Area Reflectance Classification
(BARC).

## Sugarcane Field Burning

The following images show some example farms and burning.

Overview | Fields | MODIS Burns
--- | --- | ---
![overview](images/costa_rica.png) | ![fields](images/costa_rica_farms.png) | ![modis](images/costa_rica_modis.png)

## Burned Area Reflectance Classification (BARC).

Detecting burns within vegetation areas takes advantage of the large
spectral differences between green vegetation and burned vegetation,
especially in the near and short infrared regions.

![Spectral Response to Fire](images/barc_spectral_response.png
 Spectral Response to Fire)

The biggest anticipated problem is that the harvesting itself creates
a large change in BARC, and there are basically two methods of
harvesting which significantly alter the size of this BARC index.  In addition, the 
BARC is quite sensitive to cloud shadow, and we probably need a better algorithm 
for that as well.

## Comparing to the MODIS burned area product.

The current protocol uses the MODIS [MCD45A1][mcd45a1]. This is a
similar methodology, although it takes more consideration in predicted
changes in the albedo, and doesn't use a single normalized ratio.

## Proof of concept

This Google EE Workspace  gives a good proof of concept on the procedure.

* [Brazil](https://earthengine.google.org/#workspace/j6HsQzAUdd-)
* [Cloudy Brazil](https://earthengine.google.org/#workspace/HAeqK-2kWpI)
* [Costa Rica](https://earthengine.google.org/#workspace/3-S9Ps46vTK)


We can see a fairly strong signal for the burned areas, to the zoomed
area.  However, comparisons to other areas are not nearly so clear.
Most troubling, we see big changes in NBI not only in the clouds but
in the shadows as well.  This is more tricky to solve.  We can also
see that the burn scars are pretty ephemeral, and do not last
very long on the landscape.

# Proposed Application

![Workflow](https://docs.google.com/drawings/d/1LRgGPGZNwkNMlI0MsyWj0LHqSSmok-J7ef0iInevu04/pub?w=960&h=720)

The idea is fairly straight-forward.  For every month, determine the
normalized burn index (NBI) for each pixel in the sugarcane fields.
If the NBR has increased dramatically, then identify that as a
potential burned pixel.  This is somewhat confused by the fact that
the NBI is affected by cloud cover, and our overpasses are
substantially less then the overpasses from MODIS.  In addition,
fields that are mechanically harvested also show and increase in NBI,
though presumably, not as high as a burned pixel.

* [Field Example](https://ee-api.appspot.com/6bcbc485cb788ca626bd7f1c4c4090b9)
* [Landsat](https://ee-api.appspot.com/dd75e8ec2e66a1e70fee19277fed22c7)
* [TimeFrame](https://ee-api.appspot.com/122756215697f6b4d71de727d40d03f1)
* [Brazil](https://ee-api.appspot.com/a502a1a98e6bce47e1bab997331f8d7b)
* [Costa Rica](https://ee-api.appspot.com/a502a1a98e6bce47e1bab997331f8d7b)
* [Field Statistics](https://ee-api.appspot.com/2429df07cfa4e685fac1d63cfafa90c5)


## References: 

[barc]: http://wiki.landscapetoolbox.org/doku.php/remote_sensing_methods:burned_area_reflectance_classification_barc
[mcd45a1]: (https://lpdaac.usgs.gov/products/modis_products_table/mcd45a1)

```
{sql}
\COPY (with d as (select distinct modis_id,year,east,north,unnest(string_to_array(doys,',')) as day from burned where modis_id='h09v07' and year in (2013,2014)), s as ( select modis_id,year,east,north,string_agg(day,',' order by day) as doys from d group by modis_id,year,east,north) select modis_id,year,doys,st_asKML(boundary) as kml from s join burned_boundary using (east,north)) to ~/h09v07_burned.csv with csv header
```

