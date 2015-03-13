
##Adedcoagro Monta Alegre - 2014-09-02

For some farm regions, the MODIS (MCD45A1) Based Burned area
detection, underpredicts the reported burning for the Aldecoagro Monte
Alegre farms, for 2013.  We investigate a Landsat approach, and look
to the process of automating a Landsat based approach for this.  For
this example, we look at all the Landsat 8 imagerty for the region
(Landsat 8 commenced in Apr, but probably captures most of the burning
for this region).  As a quick test, we will compare the Normalized
Burn Ratio for two dates, before and after the harvesting season.  We
calculate the Delta NBR between the dates, and Threshold these into
the classes as defined above.


 Landsat 8-day TOA Composite | Cloudy | Use
 --- | --- | ---
 Apr 23, 2013 - May 1, 2013 | No | Start
 May 9, 2013 - May 17, 2013 | No |
 May 25, 2013 - Jun 2, 2013 | Very | 
 Jun 10, 2013 - Jun 18, 2013 | No | 
 Jun 26, 2013 - Jul 4, 2013 | Very | 
 Jul 12, 2013 - Jul 20, 2013 | No | 
 Jul 28, 2013 - Aug 5, 2013 | No | 
 Aug 13, 2013 - Aug 21, 2013 | Very | 
 Aug 29, 2013 - Sep 6, 2013 | No | 
 Sep 14, 2013 - Sep 22, 2013 | Yes | 
 Sep 30, 2013 - Oct 8, 2013 | Yes | 
 Oct 16, 2013 - Oct 24, 2013 | Partly | 
 Nov 1, 2013 - Nov 9, 2013 | Yes | 
 Nov 17, 2013 - Nov 25, 2013 | No | End
 Dec 3, 2013 - Dec 11, 2013 | Partly (Scattered) | 
 Dec 19, 2013 - Dec 27, 2013 | Yes | 
 Jan 1, 2014 - Jan 9, 2014 | Partly (Scattered) | 

The following images show the comparison of the before and after
burned regions for part of the Monta ALegre farms.  This area was
chosen as it has the highest variation in the DeltaNBR, and shows
fields that are both being harvested and fields that are growing back
in 2013.


 Overview and Delta NBR | 2013-04-23 | 2013-11-17
 --- | --- | ---
 ![Overview](overview.png) | ![True Color](true04.png) | ![True Color](true11.png)
 ![Burned](burned.png) | 1[NBI](nbi04.png) | ![NBI](nbi11.png)

 Overview and Delta NBR | 2013-04-23 | 2013-11-17
 --- | --- | ---
 [[ overview.png | width=100px ]] | [[ true04.png | width=100px ]] | [[ true11.png | width=100px ]]
 [[ burned.png | width=100px ]] | [[ nbi04.png | width=100px ]] | [[ nbi11.png | width=100px ]]

A comparison with the MODIS MCD45A Burned area product does not show a
strong correlation with areas with High Delta NBR.  This is
unexpected, as the MCD45A product also uses a comparison of NIR and
SWIR bands as it’s method of discerning burned areas.  The region
above doens’t contain and MODIS burned pixels, the example below
compares the MCD45A MODIS burned pixels with the Delta NBR for close
region.  Only a small subset of the High Delta NBR areas are included,
and the MCD45A product also identifies areas for which the delta NBR
is low, (Eg in the lower left of the image.)

 [[ fusion.png | width=100px ]] | [[ burn_mosaic.png | width=100px ]] | [[ burn_mosaic_fields.png | width=100px ]]

## Example from one Field

The before burning data is Jun18th, and the Post date is July 4th.
Although we see a difference in the brightness of the fields post
harvest, the normalized versions do not show much difference.  This
seems to indicate that we are not seeing the difference between a
harvested and burned field.  If we jump to September 6th, we see the
color of the fields become similar.  I think what are seeing in this
case is maybe a defoiliant (or lack of water) in Jun prior to Harvest.


 Date | True Color (432) | False Color (752) | NBR
 --- | --- | --- | ---
 06-18 | [[ true-06-18.png | width=100px ]] | [[ fc-06-18.png | width=100px ]] | [[nbr-06-18.png | width=100px ]] 
 07-04 | [[ true-07-04.png | width=100px ]] | [[ fc-07-04.png | width=100px ]] | [[nbr-07-04.png | width=100px ]] 
 09-06 | [[ true-09-06.png | width=100px ]] | [[ fc-09-06.png | width=100px ]] | [[nbr-09-06.png | width=100px ]] 
