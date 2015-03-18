# Jalles Machado

UCD was asked to investigate the extent of particular sugarcane fields
for Jalles Machado, as the MODIS evaluation potentially suggested
burning outside of the designated fields.

Evaluation of the area apparently shows an uncontrolled fire to the
north of the fields of interest.  The fire is estimated at 10-15 sq
km, through an area that is more hilly, with some native vegetation.
That fire occurred at approximately the same time as some of the fields
identified as burned also burned.

## Introduction

The following request was given to UCD.

> With regards to the Jalles Machado evaluation, and the burn pixels
> detected during August 2014 (see screenshot below), is it possible to
> obtain historic imagery for the same pixels (pre-2013)?  John Courtis
> is interested in the history, because it appears that the Company may
> be engaged in land clearing for cultivation / expansion.  Else, it
> could be sugarcane straw / litter burn at the edge of the fields.  In
> any case, the Company claims that it was an accidental event with the
> fire spreading to their Cristalina farms for which a police complaint
> was filed by a motorist travelling near the farms.  We want to make
> sure there is no history to their claim.

## Landsat8 Investigation

Landsat 8 imagery was used to investigate the area before and after
the detected burn. *Figure 2.* Shows the fields of interest with a
false color Landsat image right before the burn.

 [[ evaluation/jalles/overview.png | width=400px ]] | [[ evaluation/jalles/over.png | width=400px ]]
 --- | ---
 *Figure 1.* MODIS burns | *Figure 2.* Location of Fields

*Figures 3. and 4.* Show the same image, without the superimposed
 fields, for the time before and after the fire.  This false color
 image uses (SWIR) for red, (NIR) for green, and (RED) for blue.  In
 this configuration, vegetation appears green, soil brown, and burned
 area dark and purplish.  Examination of these images already give a
 good indication of the fire that occurred and it's extent.

 [[ evaluation/jalles/pre.png  | width=400px ]] | [[ evaluation/jalles/post.png  | width=400px ]]
 --- | ---
 *Figure 3.* Prefire false Color image | *Figure 4.* Postfire false Color image

*Figures 5. and 6.* Show the normalized burn index (NBI) for the same
 region and the same times.  NBI is a normalized relationship between
 the SWIR and the NIR Landsat bands.  This relationship shows areas
 that are likely to have been burned.  Typically, the index is
 composed to show fire scars as dark.

 [[ evaluation/jalles/pre_nbi.png | width=400px ]] | [[ evaluation/jalles/post_nbi.png | width=400px ]]
 --- | ---
 *Figure 5.* Prefire NBI | *Figure 6.* Postfire NBI

Finally, *Figures 7. and 8.* show the difference between these NBI
values.  The darker area for the fire is not an indication of a more
severe burn necessarily, as the area started out greener, with a
higher NBI.

 [[ evaluation/jalles/w_barc.png | width=400px ]] | [[ evaluation/jalles/w_barc_fields.png | width=400px ]]
 --- | ---
 *Figure 7.* NBI Difference | *Figure 8.* NBI Difference with fields



