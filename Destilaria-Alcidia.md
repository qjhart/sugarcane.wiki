## Destilaria Alcidia - January 23rd, 2014

The MODIS based Burned area detection algorithm is based on discovering changes in the spectral characteristics of the underlying pixels tuned to discover changes related to the addition of charcoal and ash, and the removal of vegetation.  The MODIS based dataset is used primarily for it’s ease of use in determining burned areas, as the time of the burn is included in the results. 


The MODIS based algorithm identified burning in late September and early October, as shown in Table 1.

*Table 1:* Reported Burning

 Farm | Burn Julian Days | Burn Dates | Reported Rebuilding
 --- | --- | --- | ---
 110001 | 270 | Sep 26, 2013 |
 110007 | 267,275 | Sep 23,2013 | September
 110013 | 281 | Oct 8,2013
 110025 | 267,268,272,275 | Sep 23,24,29, Oct 2 | July
 110039 | 275,280,282,289 | Oct 2, 6, 8, 15 | Oct / November
	

The investigation below looks primarily at fields 110007,110025 and 110039  The fields identified as being mis-characterized with respect to plantation rebuilding.  Field 110136 was shown to burn at an earlier date, Mar 11 2012. 


Landsat imagery, when looked at temporally, can provide similar insights at a finer scale, but a coarser temporal resolution.   The following set of images describe the changes in the fields, and their classification.  The red pixels indicate the locations of the MODIS pixels that were used as the determining locations of burning.   The images are at coarser time scales because of the most infrequent visitation of the Landsat Satellite, as well a few cloudy days in the time period of interest.  For Landsat imagery, a false color image, using band 7 (SWIR) as red, can indicate (with reddish or purplish colors) and increase in the reflectance in the SWIR as related to the NIR (band 4) and red (Band 3).  This increase is a typical signal for added charcoal and ash.  In a similar way, the Burned Area Index (BAI) is a red and NIR index which compares a surface to the spectral signature of charcoal.  In BAI imagery, high values indicate a strong correlation to charcoal.

 Date | True Color (RGB) | False Color (743) |Burned Area Index (BAI)
 --- | --- | --- | ---	  
 2013/08/12 | [[ destilaria/tc.8-12.png | width=300px ]] | [[ destilaria/fc.8-12.png | width=300px ]] | [[ destilaria/bai.8-12.png | width=300px ]]
 2013/08/28 | [[ destilaria/tc.8-28.png | width=300px ]] | [[ destilaria/fc.8-28.png | width=300px ]] | [[ destilaria/bai.8-28.png | width=300px ]]
 2013/09/13 | [[ destilaria/tc.9-13.png | width=300px ]] | [[ destilaria/fc.9-13.png | width=300px ]] | [[ destilaria/bai.9-13.png | width=300px ]]
 2013/10/31 | [[ destilaria/tc.10-31.png | width=300px ]] | [[ destilaria/fc.10-31.png | width=300px ]] | [[ destilaria/bai.10-31.png | width=300px ]]
	  
Figure showing the changes in RGB, 743, and BAI over the time of observed burning.  The rows indicate dates 2012-08-12, 2012-08-28, 2012-09-13, and 2012-10-31.  The images show an increase in the BAI, and changes in the false color image, 743, consistent with added  charcoal and ash.
	

The imagery shows a typical pattern for the the fields of interest.  High greenness in August, defoliation in late August, possibly due to harvesting, and then a later increase in BAI, in September and October.  This could be related to bare soil alone, or burning, or burning followed by clearing of the land. 


The farms 1110025 and 110007 show an interesting pattern for the Landsat overflight of Sept 19th, 2012.  This particular date captures the transition from the non-burned to burned identification.  The pattern seems to start from the North of the fields in an irregular pattern.  


  [[ destilaria/field.tc.png | width=300px ]] | [[ destilaria/field.743.png | width=300px ]]
  --- | ---
  RBG | Bands 7,4,3

  [[ destilaria/field.bai.png | width=300px ]] | [[ destilaria/field.pan.png | width=300px ]]
  --- | ---
  RBG | Bands 7,4,3

Figure showing a more detailed image for farms 110025 and 110007, for Sept 19, 2012.  The images indicate irregularly high BAI in the Northern part of the fields.  This anomaly is visible in the BAI, RGB, False color (743), and Panchromatic images.