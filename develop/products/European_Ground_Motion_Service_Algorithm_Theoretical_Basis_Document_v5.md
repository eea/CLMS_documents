# European Ground Motion Service (EGMS) – Algorithm Theoretical Basis Document (ATBD)

2026-10-08

- [<span class="toc-section-number">1</span> Executive
  summary](#executive-summary)
- [<span class="toc-section-number">2</span> Background of the
  document](#background-of-the-document)
  - [<span class="toc-section-number">2.1</span> Scope and
    objectives](#scope-and-objectives)
  - [<span class="toc-section-number">2.2</span> Content and
    structure](#content-and-structure)
- [<span class="toc-section-number">3</span> Methodology](#methodology)
  - [<span class="toc-section-number">3.0.1</span> Amplitude and
    phase](#amplitude-and-phase)
  - [<span class="toc-section-number">3.0.2</span> Synthetic Aperture
    Radar](#synthetic-aperture-radar)
  - [<span class="toc-section-number">3.0.3</span> Revisiting
    time](#revisiting-time)
  - [<span class="toc-section-number">3.0.4</span>
    Polarisation](#polarisation)
  - [<span class="toc-section-number">3.0.5</span> Geometrical
    distortion](#geometrical-distortion)
  - [<span class="toc-section-number">3.0.6</span> Ascending and
    descending orbits](#ascending-and-descending-orbits)
  - [<span class="toc-section-number">3.1</span> Methodology and
    workflow](#sec-methodology-and-workflow)
    - [<span class="toc-section-number">3.1.1</span> SAR phase
      components](#sar-phase-components)
    - [<span class="toc-section-number">3.1.2</span> Interferometric
      phase components](#sec-interferometric-phase-components)
    - [<span class="toc-section-number">3.1.3</span> Multi-interferogram
      techniques](#multi-interferogram-techniques)
    - [<span class="toc-section-number">3.1.4</span> Pointwise and
      Distributed Scatterers](#pointwise-and-distributed-scatterers)
  - [<span class="toc-section-number">3.2</span> A Generic
    Multi-Interferogram InSAR
    Processor](#a-generic-multi-interferogram-insar-processor)
    - [<span class="toc-section-number">3.2.1</span> Reference image
      selection](#reference-image-selection)
    - [<span class="toc-section-number">3.2.2</span> Image
      Co-registration](#image-co-registration)
    - [<span class="toc-section-number">3.2.3</span> Generation of
      differential
      interferograms](#generation-of-differential-interferograms)
    - [<span class="toc-section-number">3.2.4</span> Selection of
      measurement points](#selection-of-measurement-points)
    - [<span class="toc-section-number">3.2.5</span> Phase
      unwrapping](#phase-unwrapping)
    - [<span class="toc-section-number">3.2.6</span> Atmospheric
      denoising and discrimination of displacement
      information](#atmospheric-denoising-and-discrimination-of-displacement-information)
    - [<span class="toc-section-number">3.2.7</span> Generation of
      displacement time series for each
      MP](#generation-of-displacement-time-series-for-each-mp)
    - [<span class="toc-section-number">3.2.8</span>
      Geocoding](#geocoding)
  - [<span class="toc-section-number">3.3</span> Source
    data](#source-data)
    - [<span class="toc-section-number">3.3.1</span> Input
      data](#input-data)
  - [<span class="toc-section-number">3.4</span>
    Processing](#sec-processing)
    - [<span class="toc-section-number">3.4.1</span> e-GEOS](#e-geos)
    - [<span class="toc-section-number">3.4.2</span> TRE
      ALTAMIRA](#tre-altamira)
    - [<span class="toc-section-number">3.4.3</span> NORCE](#norce)
    - [<span class="toc-section-number">3.4.4</span> GAF/DLR](#gafdlr)
    - [<span class="toc-section-number">3.4.5</span> Computational load
      and data storage](#computational-load-and-data-storage)
    - [<span class="toc-section-number">3.4.6</span> Single burst vs
      multi-burst approaches: Data mosaicking](#sec-data-mosaicking)
    - [<span class="toc-section-number">3.4.7</span> Processing of
      complex areas](#processing-of-complex-areas)
  - [<span class="toc-section-number">3.5</span> Output
    products](#output-products)
    - [<span class="toc-section-number">3.5.1</span> Basic
      Products](#basic-products)
    - [<span class="toc-section-number">3.5.2</span> Calibrated
      Products](#calibrated-products)
    - [<span class="toc-section-number">3.5.3</span> Ortho
      Products](#sec-ortho-products)
    - [<span class="toc-section-number">3.5.4</span> Updates](#updates)
- [<span class="toc-section-number">4</span> Quality control and
  production verification](#quality-control-and-production-verification)
- [<span class="toc-section-number">5</span> Recognized technical
  issues](#recognized-technical-issues)
- [<span class="toc-section-number">6</span> Terms of use and product
  technical support](#terms-of-use-and-product-technical-support)
  - [<span class="toc-section-number">6.1</span> Terms of
    use](#terms-of-use)
  - [<span class="toc-section-number">6.2</span> Citation](#citation)
  - [<span class="toc-section-number">6.3</span> Product technical
    support](#product-technical-support)
- [<span class="toc-section-number">7</span> List of abbreviations &
  acronyms](#list-of-abbreviations--acronyms)
- [<span class="toc-section-number">8</span> Glossary of
  terms](#glossary-of-terms)
- [<span class="toc-section-number">9</span> References](#references)
  - [<span class="toc-section-number">9.1</span>
    Methodology](#methodology-1)
  - [<span class="toc-section-number">9.2</span> Methodology and
    Workflow](#methodology-and-workflow)
  - [<span class="toc-section-number">9.3</span> Interferometric phase
    components](#interferometric-phase-components)
  - [<span class="toc-section-number">9.4</span> Pointwise and
    Distributed Scatterers](#pointwise-and-distributed-scatterers-1)
  - [<span class="toc-section-number">9.5</span> A Generic
    Multi-Interferogram InSAR
    Processor](#a-generic-multi-interferogram-insar-processor-1)
  - [<span class="toc-section-number">9.6</span> PS and
    DS](#ps-and-ds-1)
  - [<span class="toc-section-number">9.7</span> Side Lobes Reduction
    Techniques](#side-lobes-reduction-techniques)
  - [<span class="toc-section-number">9.8</span> Generation of
    differential
    interferograms](#generation-of-differential-interferograms-1)
  - [<span class="toc-section-number">9.9</span> Phase
    Unwrapping](#phase-unwrapping-1)
  - [<span class="toc-section-number">9.10</span> Atmospheric
    Denoising](#atmospheric-denoising)
  - [<span class="toc-section-number">9.11</span> Generation of
    Displacement Time Series for Each
    MP](#generation-of-displacement-time-series-for-each-mp-1)
  - [<span class="toc-section-number">9.12</span>
    Geocoding](#geocoding-1)
  - [<span class="toc-section-number">9.13</span> Earthquake
    Catalogue](#earthquake-catalogue-1)
  - [<span class="toc-section-number">9.14</span> Processing
    e-GEOS](#processing-e-geos)
  - [<span class="toc-section-number">9.15</span> Processing TRE
    ALTAMIRA](#processing-tre-altamira)
  - [<span class="toc-section-number">9.16</span> Processing
    NORCE](#processing-norce)
  - [<span class="toc-section-number">9.17</span> Processing
    GAF/DLR](#processing-gafdlr)
  - [<span class="toc-section-number">9.18</span> Peculiarities
    Associated with Wide Area
    Processing](#peculiarities-associated-with-wide-area-processing)
  - [<span class="toc-section-number">9.19</span> Calibration
    Process](#calibration-process-1)
  - [<span class="toc-section-number">9.20</span> Decomposition
    Rationale](#decomposition-rationale-1)

<style>
#quarto-document-content table {
  display: table;
  width: 100%;
}
#processing table tbody td:first-child {
  font-weight: bold;
  text-align: center;
  vertical-align: middle;
}
</style>

# Executive summary

This document provides a comprehensive overview of the theoretical
foundations, algorithmic design, and practical production workflows
behind the European Ground Motion Service (EGMS), an operational
component of the Copernicus Land Monitoring Service (CLMS). EGMS
delivers standardized, high-precision, millimeter-level ground
displacement measurements across continental Europe using radar
interferometry derived from the Copernicus Sentinel-1 satellite
constellation.

The primary objective of this Algorithm Theoretical Basis Document
(ATBD) is to summarize product specifications and detail the underlying
scientific and technical methodologies governing EGMS production. This
encompasses the end-to-end processing pipeline: from fundamental
Synthetic Aperture Radar (SAR) and Interferometric SAR (InSAR)
principles to advanced multi-interferogram techniques, continental-scale
Wide Area Processing (WAP), Global Navigation Satellite System (GNSS)
calibration, 2D vector decomposition, and annual update mechanisms.

The document provides information about:

- **Background of the document**: Outlines the scope and objectives, as
  well as the content and structure of the Algorithm Theoretical Basis
  document.
- **Methodology and Workflow**: Details the general thematic content and
  product descriptions, including the fundamental principles of
  Synthetic Aperture Radar (SAR) and Interferometric SAR (InSAR),
  amplitude and phase concepts, ascending and descending orbits, and the
  overall methodology and workflow of InSAR processing.
- **A Generic Multi-Interferogram InSAR Processor**: Details the core
  algorithmic building blocks of Wide Area Processing (WAP), covering
  primary reference selection, image/burst coregistration, differential
  interferogram formation, Persistent Scatterer (PS) and Distributed
  Scatterer (DS) candidate selection, atmospheric phase screen (APS)
  modelling, and geocoding.
- **Source data**: Summarizes primary input datasets—specifically
  Sentinel-1 Single Look Complex (SLC) images in Interferometric Wide
  (IW) TOPS mode and precise orbit state vectors—alongside ancillary
  data sources, including the Copernicus European DEM (COP-DEM GLO-30),
  Copernicus Snow Cover Extent (SCE) maps, CORINE Land Cover (CLC)
  layers, and USGS earthquake catalogs.
- **Processing Chains & Entity Integration**: Reviews the specific
  algorithmic implementations operated by the four consortium partners
  (e-GEOS, TRE ALTAMIRA, NORCE, and GAF/DLR), highlighting harmonization
  strategies and Root Mean Square Error (RMSE) thresholding used to
  achieve consistent Measurement Point (MP) densities.
- **Peculiarities Associated with Wide Area Processing**: Examines
  continental-scale processing challenges, including massive
  computational and storage footprints, parallelized cloud computing
  architectures, single-burst versus multi-burst mosaicking strategies,
  and boundary edge-matching validation.
- **Output Products**: Explains the technical definitions, processing
  logic, and mathematical formulations for the three hierarchical EGMS
  product levels:
  - *Basic Products (Level 2a)*: Uncalibrated Line-of-Sight (LOS)
    displacement time series and velocity maps relative to local spatial
    references.
  - *Calibrated Products (Level 2b)*: Absolute LOS displacement data
    anchored to the European Terrestrial Reference Frame 2020 (ETRF2020)
    using the A-EPND GNSS velocity model (before the 2020-2025 update
    data were anchored to ETRF2000).
  - *Ortho Products (Level 3)*: 2D spatial decomposition of calibrated
    LOS observations into vertical and East–West ground motion
    components mapped onto a standardized 100 m grid.
- **Product Updates Policy**: Details the operational 5-year sliding
  temporal window applied during annual updates to optimize sensitivity
  to recent deformation transients while maintaining long-term
  continuity and unique persistent point identification.
- **Recognized Technical Issues & Lessons Learned**: Documents systemic
  challenges and operational vulnerabilities encountered during the
  first four years of continental production, emphasizing pipeline
  stability, low-probability defects, and automated quality control.
- **Terms of Use, Support, and Reference Materials**: Outlines open data
  access terms, citation guidelines, product technical support channels,
  a list of abbreviations and acronyms, a technical glossary, and key
  bibliographic references.

In conclusion, this document serves as an essential technical reference
for scientific users, application developers, and institutional
stakeholders seeking a rigorous understanding of the methodologies, data
sources, calibration schemes, and quality assurance protocols
underpinning the European Ground Motion Service.

# Background of the document

## Scope and objectives

This Algorithm Theoretical Basis Document summarizes the product
characteristics and describes the theoretical and practical bases for
EGMS production. The document recalls the main aspects from Basic
Synthetic Aperture Radar (SAR) interferometric theory to the specifics
of EGMS product generation. These include the Basic (L2a), Calibrated
(L2b) and Ortho (L3) InSAR products, plus the model for the positioning
satellite framework used for the calibration of the latter two.

This section continues with a list of associated EGMS references that
may be of use to the reader, followed by a glossary of terms that are
used throughout the document. Subsections 3.1 and 3.2 describe the
Basics of InSAR and generic multi-interferogram processors. Subsections
3.3 through 3.5 detail input data, IPE processing chains, and wide-area
processing, while Subsection 3.6 covers product generation (Basic,
Calibrated, and Ortho) and updates.

It should be noted that, despite the contribution of four independent
InSAR processing chains for generating the deliverables, EGMS results
are characterized by a very high level of consistency and homogeneity.
In fact, before starting any production activity, all processing chains
have been carefully tuned to meet all project requirements and provide
similar products, independently of the actual processing algorithms
adopted by the different operators. The availability of different
processing chains has allowed the providers, during the Operational
Readiness Review phase, to run internal cross-check procedures which
have improved the final quality of the measurements.

## Content and structure

- Chapter 1 provides an executive summary of the project along with
  general information on the European Union’s Earth Observation
  Programme and the Copernicus Land Monitoring Service (CLMS).
- Chapter 2 outlines the scope, objectives, content, and structure of
  this document.
- Chapter 3 details the theoretical basis, processing workflows, input
  data, wide-area processing challenges, output product descriptions
  (Basic, Calibrated, and Ortho), and update policies.
- Chapter 4 outlines the quality control (QC) protocols and verification
  procedures.
- Chapter 5 discusses recognized technical issues and operational
  challenges encountered during production.
- Chapter 6 presents the terms of use, citation guidelines, and
  technical support procedures.
- Supplementary Sections include the List of Abbreviations & Acronyms,
  Glossary of Terms, and References, providing supporting definitions
  and bibliographic citations.

# Methodology

The use of online maps based on satellite data has revolutionized how we
access, visualize and search for geographic information. These data are
commonly acquired by optical sensors, i.e., cameras acquiring images in
the optical domain (visible wavelengths range from approximately 0.3 to
about 0.7 micrometres) or in neighbouring bands, such as infrared and
ultraviolet.

A radar (Radio Detection and Ranging) system operates in the microwave
domain where the wavelengths are of a few centimetres, 100,000 times
longer than those of the visible spectrum. Different radar sensors
operate at different frequencies where, the longer the wavelength, the
more effective the ability to penetrate compatible materials. Therefore,
unlike an optical sensor, a radar can ‘see’ through clouds, fog, and
dust, making it a unique tool for a number of remote sensing
applications (<a href="#fig-1" class="quarto-xref">Figure 1</a>).

A radar is what is known as an active system and uses pulses of
microwave energy to measure the distance and character of objects by
recording the time-delay and strength of returning, echoed signals. A
radar provides its own illumination and so can be used independently of
sun illumination. In monostatic systems, such as Sentinel-1, the same
radar antenna acts as both the transmitter and the receiver, switching
from one mode to another thousands of times a second.

Modern satellite radars are coherent systems; that is, the sensor
records not only the amplitude of returning echoes, but also their
phase, which is related to the sensor-to-target distance. It is the
measurement of possible variations of the phase values in a series of
radar images acquired over the same area on ground at different times,
that is fundamental to SAR interferometry and the European Ground Motion
Service (EGMS).

<a href="#fig-1" class="quarto-xref">Figure 1</a> shows a comparison
between a SAR and an optical image acquired over the same area. The
optical image is derived from a ‘passive’ system that records reflected
solar radiation in discrete wavebands. These data are mapped to the RGB
colour channels of a monitor to display colour images. The SAR image is
derived from an ‘active’ system that emits its own targeted radiation as
a pulse and then records the amplitude and delay of the backscattered
signal, pixel by pixel. The resulting SAR image is simply grey scale
with pixel digital numbers dominated by surface roughness (with
contributions from orientation and material conductivity). The sea
appears dark as its calm surface mirrors the radar signal away from the
satellite. Rocky outcrops, and buildings can appear bright as large
proportions of the incident radar signal is reflected back to the
sensor. Geometric distortions are present in areas of significant
topography due to the ‘ranging’ characteristics of the active imaging
system. Significantly, there are no clouds as these are penetrated by
the radar signal, a distinct advantage for reliable and timely
acquisitions.

<div id="fig-1">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-c3552e3ebba251784a016db478953cae.jpeg"
data-fig-alt="Comparison of a Synthetic Aperture Radar (SAR) backscatter image and a multispectral optical satellite image of the same geographical area featuring a mountainous landscape meeting a coastal or river delta region with meandering waterways. The left panel is labelled &#39;Radar&#39; and displays a monochrome, greyscale SAR backscatter intensity image oriented along an azimuth axis (vertical arrow pointing upward) and a range axis (horizontal arrow pointing right). A small satellite icon is positioned near the bottom-left corner of the radar frame, indicating the sensor viewing geometry. The right panel is labelled &#39;Optical&#39; and displays a natural-color optical satellite image of the identical spatial extent, showing surface land cover, vegetation, and significant cloud cover scattered across the scene as white patches obstructing parts of the ground surface. The radar image penetrates cloud cover and highlights surface topography, terrain slope, and structural backscatter variations through shadow and layover effects, while the optical image shows true-color surface reflectance masked in places by clouds."
alt="Comparison of a Synthetic Aperture Radar (SAR) backscatter image and a multispectral optical satellite image of the same geographical area featuring a mountainous landscape meeting a coastal or river delta region with meandering waterways. The left panel is labelled &#39;Radar&#39; and displays a monochrome, greyscale SAR backscatter intensity image oriented along an azimuth axis (vertical arrow pointing upward) and a range axis (horizontal arrow pointing right). A small satellite icon is positioned near the bottom-left corner of the radar frame, indicating the sensor viewing geometry. The right panel is labelled &#39;Optical&#39; and displays a natural-color optical satellite image of the identical spatial extent, showing surface land cover, vegetation, and significant cloud cover scattered across the scene as white patches obstructing parts of the ground surface. The radar image penetrates cloud cover and highlights surface topography, terrain slope, and structural backscatter variations through shadow and layover effects, while the optical image shows true-color surface reflectance masked in places by clouds." />

Figure 1: Comparison of two images from a radar and optical sensor
acquired over the same area. Radar can penetrate cloud and acquire data
independently of sun illumination. Radar images, however, are usually
more difficult to interpret to non-specialists. On the left, an
amplitude SAR image, where pixel brightness depends on the amount of
electromagnetic energy backscattered towards the radar by the elementary
scatterers present in each resolution cell.

</div>

Comparison of a Synthetic Aperture Radar (SAR) backscatter image and a
multispectral optical satellite image of the same geographical area
featuring a mountainous landscape meeting a coastal or river delta
region with meandering waterways. The left panel is labelled “Radar” and
displays a monochrome, greyscale SAR backscatter intensity image
oriented along an azimuth axis (vertical arrow pointing upward) and a
range axis (horizontal arrow pointing right). A small satellite icon is
positioned near the bottom-left corner of the radar frame, indicating
the sensor viewing geometry. The right panel is labelled “Optical” and
displays a natural-color optical satellite image of the identical
spatial extent, showing surface land cover, vegetation, and significant
cloud cover scattered across the scene as white patches obstructing
parts of the ground surface. The radar image penetrates cloud cover and
highlights surface topography, terrain slope, and structural backscatter
variations through shadow and layover effects, while the optical image
shows true-color surface reflectance masked in places by clouds.

A close examination of a radar image shows that, even for a single
surface type, grey level variations may occur between adjacent
resolution cells. These variations can create a grainy texture that is
characteristic of radar images and is called ‘speckle’. Speckle occurs
because each resolution cell associated with an extended target contains
several scattering centres, and these sub-cell returns, by positive and
negative interference, cause light or dark results. This creates the
characteristic “salt and pepper” appearance. Speckle is a system
phenomenon and is not the result of spatial variation of average
reflectivity of the radar illuminated surface.

A close examination of a radar image shows that, even for a single
surface type, grey level variations may occur between adjacent
resolution cells. These variations can create a grainy texture that is
characteristic of radar images and is called ‘speckle’. Speckle occurs
because each resolution cell associated with an extended target contains
several scattering centres, and these sub-cell returns, by positive and
negative interference, cause light or dark results. This creates the
characteristic “salt and pepper” appearance. Speckle is a system
phenomenon and is not the result of spatial variation of average
reflectivity of the radar illuminated surface.

<div id="fig-2">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-c692f3ca61d8ecfbecc987a38b2942b1.jpeg"
style="width:292pt"
data-fig-alt="Black-and-white satellite image captured by a radar (Radio Detection and Ranging) sensor operating in the microwave domain, displaying an agricultural landscape intersected by a dark, highly meandering river channel. Water bodies appear dark due to specular reflection away from the sensor. Agricultural fields and land cover parcels of varying geometry are delineated by backscatter intensity variations, showing speckle noise characteristic of Interferometric Synthetic Aperture Radar (InSAR) and microwave remote sensing. Bright, speckled pixels in the upper and right portions represent areas of higher surface roughness or corner reflection, such as built-up features or dense vegetation, while intermediate grey tones correspond to bare soils or low crops. No text, legends, coordinates, or scale bars are present in the frame."
alt="Black-and-white satellite image captured by a radar (Radio Detection and Ranging) sensor operating in the microwave domain, displaying an agricultural landscape intersected by a dark, highly meandering river channel. Water bodies appear dark due to specular reflection away from the sensor. Agricultural fields and land cover parcels of varying geometry are delineated by backscatter intensity variations, showing speckle noise characteristic of Interferometric Synthetic Aperture Radar (InSAR) and microwave remote sensing. Bright, speckled pixels in the upper and right portions represent areas of higher surface roughness or corner reflection, such as built-up features or dense vegetation, while intermediate grey tones correspond to bare soils or low crops. No text, legends, coordinates, or scale bars are present in the frame." />

Figure 2: An example of speckle, Tiber Valley, Italy (courtesy ESA)

</div>

Black-and-white satellite image captured by a radar (Radio Detection and
Ranging) sensor operating in the microwave domain, displaying an
agricultural landscape intersected by a dark, highly meandering river
channel. Water bodies appear dark due to specular reflection away from
the sensor. Agricultural fields and land cover parcels of varying
geometry are delineated by backscatter intensity variations, showing
speckle noise characteristic of Interferometric Synthetic Aperture Radar
(InSAR) and microwave remote sensing. Bright, speckled pixels in the
upper and right portions represent areas of higher surface roughness or
corner reflection, such as built-up features or dense vegetation, while
intermediate grey tones correspond to bare soils or low crops. No text,
legends, coordinates, or scale bars are present in the frame.

The effect of speckle is typically reduced by either filtering or
multi-look processing. In both cases, speckle is reduced at the expense
of spatial resolution.

The effect of speckle is typically reduced by either filtering or
multi-look processing. In both cases, speckle is reduced at the expense
of spatial resolution.

### Amplitude and phase

In general, a sensor is ‘coherent’ if it can generate an electromagnetic
field exhibiting a fixed (non-random) phase relationship between the
field values at different locations and times. If a laser beam could be
‘frozen’ in time, the values of the electric (and magnetic) field would
appear regularly arranged in space, approximating a sinusoidal pattern.
Although radar systems operate at different frequencies compared to
laser devices, they can generate an illuminating beam that can be
thought of as a pure sinusoidal wave with known amplitude and phase.
Amplitude values are associated with the amount of electromagnetic
energy backscattered towards the sensor by any object on ground, while
phase values are related to the sensor-to-target distance.

The sensor-to-target distance can be expressed as an integer number of
wavelengths, plus any fraction of a wavelength remaining, if the
distance is not an exact multiple of the wavelength. The phase recorded
by the radar signal is either zero (exact integer) or just this fraction
of a cycle, ranging from 0 to $2\pi$ (phase values, are known
modulo-$2\pi$). In fact, the two-way travel path of the radar pulse
needs to be accounted for, and so the ‘effective wavelength’ of the
system is $\lambda/2$, since the ‘phase signature’ of a point-wise
object does not change if its distance from the radar is changed by
multiples of $\lambda/2$.

### Synthetic Aperture Radar

Satellite sensors are mounted on their platforms with the direction of
transmission orthogonal to the flight direction. The inclination of the
radar antenna with respect to the nadir (i.e., the direction pointing
directly below the sensor) is referred to as the off-nadir, or look,
angle ($\theta$).

For most satellite SAR systems available today, the off-nadir angle can
be selected among a set of values ranging from about 20 to 50 degrees.
It should be noted that, due to the curvature of the Earth’s surface,
the incidence angle of the radiation ($\alpha$) on flat horizontal
terrain is actually larger than the off-nadir angle
(<a href="#fig-3" class="quarto-xref">Figure 3</a>).

<div id="fig-3">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-c437b44bda0c641c990b9cdce69e9ed8.jpeg"
style="width:352pt"
data-fig-alt="Synthetic Aperture Radar (SAR) imaging geometry and acquisition parameters diagram. The diagram illustrates a radar satellite moving along an orbit with a defined satellite velocity vector. Key geometric components and variables include: 1. Satellite antenna dimensions represented by length $L$ along the track and width $D$ across the track. 2. Platform altitude $H$ measured from the Earth surface along the vertical dashed line. 3. Off-nadir angle $\theta$ (look angle) between the vertical nadir vector and the radar beam. 4. Line Of Sight (range) connecting the satellite antenna to the target on the ground. 5. Incidence angle $\alpha$ between the radar Line Of Sight and the surface normal at the illuminated target point. 6. Ground range direction perpendicular to the satellite track. 7. Azimuth direction parallel to the satellite velocity vector along the orbit. 8. Swath width on the ground illuminated by the radar beam. 9. Antenna footprint in azimuth direction defined by $\beta_s \times R$, where $\beta_s$ is the beam divergence and $R$ is slant range. The background shows a perspective view of the Earth&#39;s curvature beneath the imaging geometry."
alt="Synthetic Aperture Radar (SAR) imaging geometry and acquisition parameters diagram. The diagram illustrates a radar satellite moving along an orbit with a defined satellite velocity vector. Key geometric components and variables include: 1. Satellite antenna dimensions represented by length $L$ along the track and width $D$ across the track. 2. Platform altitude $H$ measured from the Earth surface along the vertical dashed line. 3. Off-nadir angle $\theta$ (look angle) between the vertical nadir vector and the radar beam. 4. Line Of Sight (range) connecting the satellite antenna to the target on the ground. 5. Incidence angle $\alpha$ between the radar Line Of Sight and the surface normal at the illuminated target point. 6. Ground range direction perpendicular to the satellite track. 7. Azimuth direction parallel to the satellite velocity vector along the orbit. 8. Swath width on the ground illuminated by the radar beam. 9. Antenna footprint in azimuth direction defined by $\beta_s \times R$, where $\beta_s$ is the beam divergence and $R$ is slant range. The background shows a perspective view of the Earth&#39;s curvature beneath the imaging geometry." />

Figure 3: Geometry of a typical spaceborne SAR system, defining range,
ground range and azimuth directions (from Ferretti, 2014).

</div>

Synthetic Aperture Radar (SAR) imaging geometry and acquisition
parameters diagram. The diagram illustrates a radar satellite moving
along an orbit with a defined satellite velocity vector. Key geometric
components and variables include: 1. Satellite antenna dimensions
represented by length $L$ along the track and width $D$ across the
track. 2. Platform altitude $H$ measured from the Earth surface along
the vertical dashed line. 3. Off-nadir angle $\theta$ (look angle)
between the vertical nadir vector and the radar beam. 4. Line Of Sight
(range) connecting the satellite antenna to the target on the ground. 5.
Incidence angle $\alpha$ between the radar Line Of Sight and the surface
normal at the illuminated target point. 6. Ground range direction
perpendicular to the satellite track. 7. Azimuth direction parallel to
the satellite velocity vector along the orbit. 8. Swath width on the
ground illuminated by the radar beam. 9. Antenna footprint in azimuth
direction defined by $\beta_s \times R$, where $\beta_s$ is the beam
divergence and $R$ is slant range. The background shows a perspective
view of the Earth’s curvature beneath the imaging geometry.

The direction along the sensor line-of-sight (LoS) is usually called the
slant-range (or simply range) direction. The off-nadir angle is never
zero, since the radar would receive the echoes from the imaged objects
at nearly the same time, making it impossible to create an image.

The spatial resolution in azimuth (orthogonal to range) of a radar is
directly proportional to the sensor wavelength ($\lambda$) and to the
distance of the target ($R_0$), but inversely proportional to the size
of the radar antenna ($D$):

$$L \approx \frac{R_0 \lambda}{D}$$

<div id="fig-4">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-9a9b737c89d009d467a029cb8ed8b8e0.png"
style="width:334pt"
data-fig-alt="Geometric diagram illustrating the configuration of a radar system acquiring synthetic aperture radar (SAR) data. The system features a central reference point A located on a surface baseline, connected by a vertical line representing slant range distance $R_0$ to point D representing the radar sensor position. Orange dashed lines delineate the triangular area of radar illumination or observation geometry. The sensor width at the top is denoted by $D$. Along the surface baseline passing through point A, pulse repetition intervals or time increments are marked by $\Delta t$ with yellow double-sided arrows indicating spatial intervals. The total synthetic aperture length at the bottom is labelled $L$."
alt="Geometric diagram illustrating the configuration of a radar system acquiring synthetic aperture radar (SAR) data. The system features a central reference point A located on a surface baseline, connected by a vertical line representing slant range distance $R_0$ to point D representing the radar sensor position. Orange dashed lines delineate the triangular area of radar illumination or observation geometry. The sensor width at the top is denoted by $D$. Along the surface baseline passing through point A, pulse repetition intervals or time increments are marked by $\Delta t$ with yellow double-sided arrows indicating spatial intervals. The total synthetic aperture length at the bottom is labelled $L$." />

Figure 4: Synthetic Aperture geometric representation.

</div>

Geometric diagram illustrating the configuration of a radar system
acquiring synthetic aperture radar (SAR) data. The system features a
central reference point A located on a surface baseline, connected by a
vertical line representing slant range distance $R_0$ to point D
representing the radar sensor position. Orange dashed lines delineate
the triangular area of radar illumination or observation geometry. The
sensor width at the top is denoted by $D$. Along the surface baseline
passing through point A, pulse repetition intervals or time increments
are marked by $\Delta t$ with yellow double-sided arrows indicating
spatial intervals. The total synthetic aperture length at the bottom is
labelled $L$.

For example, a C-band radar satellite (5.5 cm wavelength) orbiting at an
altitude of 900 km with a 10 m physical antenna would yield a
real-aperture azimuth resolution of approximately 4,500 m—a value far
too coarse for practical Earth observation applications. A Synthetic
Aperture Radar is a side-looking, imaging radar system that uses the
motion of the sensor, in our case an orbiting satellite, to synthesize a
much larger aperture, and hence improve azimuth resolution to a useful
degree. A SAR sensor records a sequence of echoes from a given target as
the satellite advances along its flight path ($\Delta t$), subsequent
signal processing coherently combines these pulses to synthesize an
antenna much larger than the physical aperture. The amplitudes of the
multiple acquisitions slowly vary while the phases of the signal can be
adjusted according to geometric considerations, and the various
contributions coherently summed. Following the approach, azimuth
resolution in the order of a few metres can be easily reached
(synthetizing an antenna of roughly thousands of metres), at the cost of
additional processing efforts after the image’s acquisition.

Across-track (range) resolution is determined by the bandwidth of the
system, i.e., the bandwidth and length of the radar pulse used to
illuminate the ground.

Usually, the pulse repetition frequency ranges from a few hundred to a
few thousand Hertz for airborne and spaceborne systems, respectively.
The pulse transmitted by the SAR interacts with the Earth’s surface and
only a portion of it is backscattered to the receiving antenna, which
can be the same as the transmit antenna (for a monostatic radar) or a
different one (for bi- or multi-static radar systems). The amplitude and
the phase of the backscattered signal depend on the physical (i.e.,
geometry, roughness) and electrical (i.e., permittivity) properties of
the imaged object, the characteristic of the radar sensor, as well as
the propagation media. The width of the acquired swath from spaceborne
SAR systems varies typically from 5 to 500 km. The spatial resolution of
satellite SAR images depends on several parameters. The interested
reader should refer to one of the many tutorials now available on SAR
systems (see references).

Sentinel-1 images, used in EGMS, have a spatial resolution of about 20 m
x 5 m in azimuth and ground-range.
<a href="#fig-5" class="quarto-xref">Figure 5</a> shows an example of an
amplitude image acquired by the Sentinel-1 system. The image is in SAR
coordinates (range and azimuth).

<div id="fig-5">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-d5da0b60c24c65d83c7b8b8b95d34d55.jpeg"
style="width:432pt"
data-fig-alt="Grayscale Synthetic Aperture Radar (SAR) intensity image titled &#39;Mean Intensity - VV Polarization&#39;. The image displays backscatter measurements over a mixed landscape containing urban areas, agricultural fields, and water bodies. Axis details: - Y-axis (vertical): Range [pixel], scaled from 0 to 3000 pixels with major tick marks at 500, 1000, 1500, 2000, 2500, and 3000. - X-axis (horizontal): Azimuth [pixel], scaled from 0 to 1600 pixels with major tick marks at 200, 400, 600, 800, 1000, 1200, 1400, and 1600. Visual features and backscatter characteristics: - Urban and built-up structures appear as bright, high-intensity white clusters (high radar backscatter), particularly concentrated in the upper right quadrant. - Agricultural fields and rural land cover appear as a textured mosaic of varying gray shades representing moderate backscatter. - Water bodies and smooth flat surfaces appear as near-black regions of very low backscatter due to specular reflection away from the sensor, notably visible along the left edge and top center."
alt="Grayscale Synthetic Aperture Radar (SAR) intensity image titled &#39;Mean Intensity - VV Polarization&#39;. The image displays backscatter measurements over a mixed landscape containing urban areas, agricultural fields, and water bodies. Axis details: - Y-axis (vertical): Range [pixel], scaled from 0 to 3000 pixels with major tick marks at 500, 1000, 1500, 2000, 2500, and 3000. - X-axis (horizontal): Azimuth [pixel], scaled from 0 to 1600 pixels with major tick marks at 200, 400, 600, 800, 1000, 1200, 1400, and 1600. Visual features and backscatter characteristics: - Urban and built-up structures appear as bright, high-intensity white clusters (high radar backscatter), particularly concentrated in the upper right quadrant. - Agricultural fields and rural land cover appear as a textured mosaic of varying gray shades representing moderate backscatter. - Water bodies and smooth flat surfaces appear as near-black regions of very low backscatter due to specular reflection away from the sensor, notably visible along the left edge and top center." />

Figure 5: Example of a radar (amplitude) image. To limit the inherent
‘speckle’ noise found in radar images, the amplitude values from 30
Sentinel-1 images acquired over the area of interest have been averaged.

</div>

Grayscale Synthetic Aperture Radar (SAR) intensity image titled “Mean
Intensity - VV Polarization”. The image displays backscatter
measurements over a mixed landscape containing urban areas, agricultural
fields, and water bodies.

Axis details: - Y-axis (vertical): Range \[pixel\], scaled from 0 to
3000 pixels with major tick marks at 500, 1000, 1500, 2000, 2500, and
3000. - X-axis (horizontal): Azimuth \[pixel\], scaled from 0 to 1600
pixels with major tick marks at 200, 400, 600, 800, 1000, 1200, 1400,
and 1600.

Visual features and backscatter characteristics: - Urban and built-up
structures appear as bright, high-intensity white clusters (high radar
backscatter), particularly concentrated in the upper right quadrant. -
Agricultural fields and rural land cover appear as a textured mosaic of
varying gray shades representing moderate backscatter. - Water bodies
and smooth flat surfaces appear as near-black regions of very low
backscatter due to specular reflection away from the sensor, notably
visible along the left edge and top center.

### Revisiting time

Each spaceborne SAR system has a well-defined revisiting time, i.e. the
interval between acquisitions of the same area with the same geometric
acquisition configuration (and hence the same electromagnetic
properties). The revisiting time, which varies from a few days to a few
weeks, is a function of the satellite mission’s overall design and
objectives. As an illustration, Sentinel-1C has a revisit frequency of
12 days. The inclusion of the identical Sentinel-1D in a diametrically
opposite orbit, positioned 180 degrees apart, allows for a combined
revisit time of 6 days over Europe.

Coupled with revisiting times are the concepts of a) the relative
position of the SAR instrument between acquisitions (baseline), b) the
absolute position of the SAR sensor at time of acquisition (orbit state
vectors), and c), the precision of the sensor trajectory through space
(orbital tube). Further information on these topics is given in sections
3.3.

### Polarisation

Imaging radar systems typically transmit a polarised radar pulse, i.e.,
the electric field associated with each radar pulse oscillates in a
specific plane (usually vertical or horizontal with reference to the
ground). This has clear implications for the signal-to-target
interaction depending on the relative size and orientation of both.
Depending on the structure of a target, different backscattering can
occur when it is hit by signals of different orientation (a crop for
example). SAR ‘polarimetry’ is therefore employed to learn more about a
target and to aid with classification. The polarisation mode generally
employed by the Sentinel-1 SAR instrument is vertical. The system can,
however, record both vertical and horizontal polarised signals. In
general, SAR data can be: HH (horizontal transmit, horizontal receive),
VV, HV, or VH. Sentinel-1 data are VV and VH. It should be noted that in
EGMS only single-polarisation, co-polarized, data (VV), acquired by
Sentinel-1 sensors are used.

<div id="fig-6">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-95b44dd68d1b33296e9dcc70d576f230.jpeg"
style="width:395pt"
data-fig-alt="Synthetic Aperture Radar (SAR) polarization states and scattering mechanisms illustrated across three sections. Section (i) shows the locus of an elliptically polarized wave propagating along the z-axis, with the electric field oscillating in the x and y axes and projecting onto a transverse plane to form an elliptical trace. Section (ii) depicts typical polarization states on x-y coordinate systems: (a) Horizontal polarization (H) along the x-axis and Vertical polarization (V) along the y-axis; (b) Linear 45-degree and Linear -45-degree polarizations; (c) Left circular (L) and Right circular (R) polarizations shown as circular traces with directional arrows. Section (iii) illustrates radar scattering interactions with a forest canopy and ground surface under different polarization combinations: (a) HH polarization shows horizontal radar waves interacting with tree trunks and the ground, producing horizontal backscatter; (b) HV and VH cross-polarizations show incident waves in one plane scattering into the orthogonal plane due to volumetric scattering within the canopy; (c) VV polarization shows vertical radar waves interacting with vertical vegetation structures and the ground surface."
alt="Synthetic Aperture Radar (SAR) polarization states and scattering mechanisms illustrated across three sections. Section (i) shows the locus of an elliptically polarized wave propagating along the z-axis, with the electric field oscillating in the x and y axes and projecting onto a transverse plane to form an elliptical trace. Section (ii) depicts typical polarization states on x-y coordinate systems: (a) Horizontal polarization (H) along the x-axis and Vertical polarization (V) along the y-axis; (b) Linear 45-degree and Linear -45-degree polarizations; (c) Left circular (L) and Right circular (R) polarizations shown as circular traces with directional arrows. Section (iii) illustrates radar scattering interactions with a forest canopy and ground surface under different polarization combinations: (a) HH polarization shows horizontal radar waves interacting with tree trunks and the ground, producing horizontal backscatter; (b) HV and VH cross-polarizations show incident waves in one plane scattering into the orthogonal plane due to volumetric scattering within the canopy; (c) VV polarization shows vertical radar waves interacting with vertical vegetation structures and the ground surface." />

Figure 6: Example of electromagnetic wave polarization applied to remote
sensing. From
https://www.eorc.jaxa.jp/ALOS/en/img_up/pal_polarization.htm

</div>

Synthetic Aperture Radar (SAR) polarization states and scattering
mechanisms illustrated across three sections.

Section (i) shows the locus of an elliptically polarized wave
propagating along the z-axis, with the electric field oscillating in the
x and y axes and projecting onto a transverse plane to form an
elliptical trace.

Section (ii) depicts typical polarization states on x-y coordinate
systems: (a) Horizontal polarization (H) along the x-axis and Vertical
polarization (V) along the y-axis; (b) Linear 45-degree and Linear
-45-degree polarizations; (c) Left circular (L) and Right circular (R)
polarizations shown as circular traces with directional arrows.

Section (iii) illustrates radar scattering interactions with a forest
canopy and ground surface under different polarization combinations: (a)
HH polarization shows horizontal radar waves interacting with tree
trunks and the ground, producing horizontal backscatter; (b) HV and VH
cross-polarizations show incident waves in one plane scattering into the
orthogonal plane due to volumetric scattering within the canopy; (c) VV
polarization shows vertical radar waves interacting with vertical
vegetation structures and the ground surface.

### Geometrical distortion

A set of points evenly sampled in range direction, for an undulating
topography, can correspond to an irregular set of points in ground
range. The area associated to each pixel of a radar image is not
constant and depends on the local slope. Terrain slopes facing the
sensor are ‘compressed’ into a few samples, while a much higher data
sampling is obtained along the opposite slope (assuming the area is not
in shadow, i.e., has not been reached by a radar signal and so does not
generate any radar return).

Since image pixels can correspond to terrain patches with different
extents, the amplitude of the radar return can vary accordingly. Slopes
facing the sensor are said to be affected by foreshortening and
typically correspond to very bright pixels. This is because the
resolution cell can be hundreds of meters in ground range, and more
power can be backscattered towards the radar compared to flat terrain.
On the contrary, slopes facing the opposite direction appear dark, local
incidence angles are high, and spatial sampling is better than that over
flat terrain as the resolution cell now shrinks to a few meters.

Another effect visible in mountainous areas or in urban areas where tall
buildings are present is called layover. This occurs when the radar beam
reaches the top of a mountain or a tall feature before it reaches the
base - the return signal from the top is received by the sensor before
the signal from the bottom. As a result, the top of the mountain is
displaced towards the radar from its true position on the ground, and
‘lays over’ the base.

All these effects of geometric distortion are visible in
<a href="#fig-7" class="quarto-xref">Figure 7</a>.

<div id="fig-7">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-86874678d7b38fced977faff562c4e8c.jpeg"
style="width:366pt"
data-fig-alt="Conceptual diagram illustrating synthetic aperture radar (SAR) geometric distortions over a topographic feature (volcano/mountain profile) along the ground range and slant range. The diagram includes a secondary inset showing a radar amplitude image in Synthetic Aperture Radar coordinates with azimuth and range axes, marked by a cross-section line from A to A&#39;. Main diagram logic and spatial mapping: 1. The cross-section profile of the terrain extends from point A to A&#39; along the Ground Range axis. 2. Radar signals projecting from the Slant Range interact with the terrain slope, causing specific geometric distortion effects mapped onto the sensor&#39;s linear detection cells: - Foreshortening occurs on slopes facing the radar sensor where ground surface increments are compressed into fewer slant range cells. - Lay-over occurs where radar returns from the top of a steep slope reach the sensor before returns from the base, causing top and bottom features to overlap in the same range cells. - Shadow occurs behind topographic peaks where the radar beam is blocked, resulting in zero backscatter and a black/dark cell output. - Secondary Lay-over zones appear adjacent to shadowed regions due to steep reverse-slope geometry. 3. The inset Synthetic Aperture Radar amplitude image displays the corresponding backscatter intensity in SAR coordinates, with orthogonal axes labelled &#39;range&#39; (vertical, pointing downwards) and &#39;azimuth&#39; (horizontal, pointing right) accompanied by a satellite icon."
alt="Conceptual diagram illustrating synthetic aperture radar (SAR) geometric distortions over a topographic feature (volcano/mountain profile) along the ground range and slant range. The diagram includes a secondary inset showing a radar amplitude image in Synthetic Aperture Radar coordinates with azimuth and range axes, marked by a cross-section line from A to A&#39;. Main diagram logic and spatial mapping: 1. The cross-section profile of the terrain extends from point A to A&#39; along the Ground Range axis. 2. Radar signals projecting from the Slant Range interact with the terrain slope, causing specific geometric distortion effects mapped onto the sensor&#39;s linear detection cells: - Foreshortening occurs on slopes facing the radar sensor where ground surface increments are compressed into fewer slant range cells. - Lay-over occurs where radar returns from the top of a steep slope reach the sensor before returns from the base, causing top and bottom features to overlap in the same range cells. - Shadow occurs behind topographic peaks where the radar beam is blocked, resulting in zero backscatter and a black/dark cell output. - Secondary Lay-over zones appear adjacent to shadowed regions due to steep reverse-slope geometry. 3. The inset Synthetic Aperture Radar amplitude image displays the corresponding backscatter intensity in SAR coordinates, with orthogonal axes labelled &#39;range&#39; (vertical, pointing downwards) and &#39;azimuth&#39; (horizontal, pointing right) accompanied by a satellite icon." />

Figure 7: SAR amplitude image acquired over the Vesuvius volcano.
Studying a range line passing through the caldera (section A-A’) shows
pixels affected by foreshortening, layover, and shadowing, as well as
areas characterised by good spatial sampling (although with low
reflectivity values) along the slides facing away from the sensor
(adapted from Ferretti, 2014).

</div>

Conceptual diagram illustrating synthetic aperture radar (SAR) geometric
distortions over a topographic feature (volcano/mountain profile) along
the ground range and slant range. The diagram includes a secondary inset
showing a radar amplitude image in Synthetic Aperture Radar coordinates
with azimuth and range axes, marked by a cross-section line from A to
A’.

Main diagram logic and spatial mapping: 1. The cross-section profile of
the terrain extends from point A to A’ along the Ground Range axis. 2.
Radar signals projecting from the Slant Range interact with the terrain
slope, causing specific geometric distortion effects mapped onto the
sensor’s linear detection cells: - Foreshortening occurs on slopes
facing the radar sensor where ground surface increments are compressed
into fewer slant range cells. - Lay-over occurs where radar returns from
the top of a steep slope reach the sensor before returns from the base,
causing top and bottom features to overlap in the same range cells. -
Shadow occurs behind topographic peaks where the radar beam is blocked,
resulting in zero backscatter and a black/dark cell output. - Secondary
Lay-over zones appear adjacent to shadowed regions due to steep
reverse-slope geometry. 3. The inset Synthetic Aperture Radar amplitude
image displays the corresponding backscatter intensity in SAR
coordinates, with orthogonal axes labelled “range” (vertical, pointing
downwards) and “azimuth” (horizontal, pointing right) accompanied by a
satellite icon.

### Ascending and descending orbits

All satellites equipped with SAR sensors circumnavigate the Earth in a
near-polar orbit at an altitude ranging from 500 to 800 km above the
Earth’s surface, depending on the satellite platform hosting the SAR
sensor (<a href="#fig-8" class="quarto-xref">Figure 8</a> (a)). The
angle between true north-south and the satellite’s orbit varies
slightly, depending on the mission, but in general lies in the range of
ten degrees. By combining the rotation of the Earth and the orbital
paths of the satellites, the entire surface of the Earth is illuminated
by two different satellite geometries. When the satellite travels in a
descending orbit, meaning that it travels from north to south, it views
a target area looking westward (in right-looking mode), while during its
ascending orbit, that is, when it moves from south back to the north, it
views the same target area looking eastward.

By acquiring data in both geometries over an area of interest that is
characterised by rough topography, it is possible to achieve a more
effective spatial sampling since areas affected by foreshortening or
layover in one acquisition geometry will correspond (if not in shadow)
to slopes well sampled by the other acquisition geometry.

The possibility of collecting data in two opposite acquisition
geometries over any area of interest is a key feature that can be
exploited successfully to recover two components of the displacement
field affecting the area of interest from multiple InSAR observations
(<a href="#fig-8" class="quarto-xref">Figure 8</a> (b)).

<div id="fig-8">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-fbf68d67f06c4ef0a30d6db55494e978.jpeg"
style="width:402pt"
data-fig-alt="Diagram showing satellite ascending and descending orbital geometries around the Earth, labelled as (a). The left globe illustrates an ascending orbit, where the satellite moves from south (S) to north (N) along a red dashed orbital path, indicated by a red curved arrow and a yellow directional arrow pointing upward toward the Earth&#39;s surface. The right globe illustrates a descending orbit, where the satellite moves from north (N) to south (S) along a red dashed orbital path, indicated by a red curved arrow and a yellow directional arrow pointing downward toward the Earth&#39;s surface. Both globes feature a spaceborne Synthetic Aperture Radar sensor actively pointing a radar beam toward the terrestrial target area."
alt="Diagram showing satellite ascending and descending orbital geometries around the Earth, labelled as (a). The left globe illustrates an ascending orbit, where the satellite moves from south (S) to north (N) along a red dashed orbital path, indicated by a red curved arrow and a yellow directional arrow pointing upward toward the Earth&#39;s surface. The right globe illustrates a descending orbit, where the satellite moves from north (N) to south (S) along a red dashed orbital path, indicated by a red curved arrow and a yellow directional arrow pointing downward toward the Earth&#39;s surface. Both globes feature a spaceborne Synthetic Aperture Radar sensor actively pointing a radar beam toward the terrestrial target area." />

Figure 8: All modern satellite SAR sensors orbit the Earth in a
near-polar orbit. When the satellite travels in a descending orbit (from
north to south), it views a target area looking westward (in
right-looking mode), while during its ascending orbit, that is, when it
moves from south back to the north, it views the same target area
looking eastward.

</div>

Diagram showing satellite ascending and descending orbital geometries
around the Earth, labelled as (a). The left globe illustrates an
ascending orbit, where the satellite moves from south (S) to north (N)
along a red dashed orbital path, indicated by a red curved arrow and a
yellow directional arrow pointing upward toward the Earth’s surface. The
right globe illustrates a descending orbit, where the satellite moves
from north (N) to south (S) along a red dashed orbital path, indicated
by a red curved arrow and a yellow directional arrow pointing downward
toward the Earth’s surface. Both globes feature a spaceborne Synthetic
Aperture Radar sensor actively pointing a radar beam toward the
terrestrial target area.

## Methodology and workflow

SAR Interferometry (InSAR) involves the use of two satellite SAR images
acquired over the same area at different times and/or from slightly
different acquisition geometries to make an interferogram, where the
phase of each corresponding pixel is differenced to highlight any
possible changes. Phase variations can be generated by changes in the
acquisition geometry of the sensor, changes in the ‘radar signature’ of
the object on ground, different atmospheric conditions at the time of
acquisition (propagation effects), or changes in the sensor-to-target
distance. Technically, a differential interferogram is a SAR
interferogram compensated for possible phase changes due to different
acquisition geometries. In general, differential InSAR analysis aims at
measuring surface deformation phenomena by tracking changes in the
sensor-to-target distance after removing possible effects due to any
other factors. This technology is at the core of EGMS.

### SAR phase components

InSAR technology is based on SAR signal phase. The signal-angle, or
phase, at the sensor for each pixel of a SAR image is determined by two
main contributions:

- The delay between transmission and reception of the radar pulse.
- The interaction between the incident electromagnetic waves and the
  scatterers within a ground resolution cell.

Due to the physical differences between resolution cells and the random
distribution of the elementary scatterers corresponding to each pixel,
each having a certain distance from the sensor, phase values, even from
neighbouring pixels within a single SAR image, are unrelated, random,
and of no practical use. It is only when corresponding pixels from two
SAR images of the same place acquired at different times (and/or from
slightly different angles) are compared that the phase values can
provide useful information.

InSAR is therefore a technique that exploits the difference in
backscattered phase between two different satellite images of the same
place acquired at different times or from different angles, the result
being an interferogram. In fact, whenever the ‘radar signature’ of the
radar target does not change between two SAR acquisitions (i.e. the
interaction between the radar signal and the object is almost
identical), the resulting interferometric fringes can be exploited to
measure possible variations in the optical path of the signal: InSAR can
then be used either to recover the local topography of the area of
interest (by changing the location of the radar antenna) or to measure
possible variations in the positioning of the object in the satellite’s
line of sight, i.e. movement.

<div id="fig-9">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-96a954c968afae3b90e54673f3b6cba6.jpeg"
data-fig-alt="Synthetic Aperture Radar (SAR) interferogram generation workflow and phase variation diagram. The diagram illustrates the process of combining two SAR acquisitions—a 1st acquisition (Master, labeled $A_M$) and a 2nd acquisition (Slave, labeled $A_S$)—to produce a complex conjugate product $z_M z_S^*$, yielding an Interferogram. Metadata parameters shown for the image pair are normal baseline $B_n = 3\text{ m}$ and temporal baseline $B_t = 70\text{ d}$. A timeline diagram in the lower-left illustrates temporal acquisition geometry, showing a master acquisition (blue circle), an event (yellow star), and a slave acquisition (red circle) along a time axis with a &#39;Comparison&#39; step. The main Interferogram on the right displays concentric fringe patterns (butterfly-like phase pattern) over a geographic area with a scale bar indicating $10\text{ km}$ and a north arrow in the bottom right corner. Two horizontal colour scales are positioned below the interferogram: 1. Phase variation ($\phi$) scale ranging from $-\pi$ (blue) through $0$ (green/yellow) to $+\pi$ (red). 2. Range variation scale in millimetres ranging from $-14\text{ mm}$ (blue) through $0$ (green) to $+14\text{ mm}$ (red), annotated with the half-wavelength conversion formula $\lambda / 2 = 28\text{ mm}$ [note: $\lambda/2$ typically equals $28\text{ mm}$ for C-band SAR like Sentinel-1 where $\lambda \approx 5.6\text{ cm}$]."
alt="Synthetic Aperture Radar (SAR) interferogram generation workflow and phase variation diagram. The diagram illustrates the process of combining two SAR acquisitions—a 1st acquisition (Master, labeled $A_M$) and a 2nd acquisition (Slave, labeled $A_S$)—to produce a complex conjugate product $z_M z_S^*$, yielding an Interferogram. Metadata parameters shown for the image pair are normal baseline $B_n = 3\text{ m}$ and temporal baseline $B_t = 70\text{ d}$. A timeline diagram in the lower-left illustrates temporal acquisition geometry, showing a master acquisition (blue circle), an event (yellow star), and a slave acquisition (red circle) along a time axis with a &#39;Comparison&#39; step. The main Interferogram on the right displays concentric fringe patterns (butterfly-like phase pattern) over a geographic area with a scale bar indicating $10\text{ km}$ and a north arrow in the bottom right corner. Two horizontal colour scales are positioned below the interferogram: 1. Phase variation ($\phi$) scale ranging from $-\pi$ (blue) through $0$ (green/yellow) to $+\pi$ (red). 2. Range variation scale in millimetres ranging from $-14\text{ mm}$ (blue) through $0$ (green) to $+14\text{ mm}$ (red), annotated with the half-wavelength conversion formula $\lambda / 2 = 28\text{ mm}$ [note: $\lambda/2$ typically equals $28\text{ mm}$ for C-band SAR like Sentinel-1 where $\lambda \approx 5.6\text{ cm}$]." />

Figure 9: Formation of an interferogram.

</div>

Synthetic Aperture Radar (SAR) interferogram generation workflow and
phase variation diagram.

The diagram illustrates the process of combining two SAR acquisitions—a
1st acquisition (Master, labeled $A_M$) and a 2nd acquisition (Slave,
labeled $A_S$)—to produce a complex conjugate product $z_M z_S^*$,
yielding an Interferogram. Metadata parameters shown for the image pair
are normal baseline $B_n = 3\text{ m}$ and temporal baseline
$B_t = 70\text{ d}$.

A timeline diagram in the lower-left illustrates temporal acquisition
geometry, showing a master acquisition (blue circle), an event (yellow
star), and a slave acquisition (red circle) along a time axis with a
“Comparison” step.

The main Interferogram on the right displays concentric fringe patterns
(butterfly-like phase pattern) over a geographic area with a scale bar
indicating $10\text{ km}$ and a north arrow in the bottom right corner.

Two horizontal colour scales are positioned below the interferogram: 1.
Phase variation ($\phi$) scale ranging from $-\pi$ (blue) through $0$
(green/yellow) to $+\pi$ (red). 2. Range variation scale in millimetres
ranging from $-14\text{ mm}$ (blue) through $0$ (green) to
$+14\text{ mm}$ (red), annotated with the half-wavelength conversion
formula $\lambda / 2 = 28\text{ mm}$ \[note: $\lambda/2$ typically
equals $28\text{ mm}$ for C-band SAR like Sentinel-1 where
$\lambda \approx 5.6\text{ cm}$\].

### Interferometric phase components

There are several factors that contribute to the phase, $\phi$, of a
pixel P of a SAR image, namely:

<span id="eq-1">$$\phi(P) = \psi + \frac{2\pi}{\lambda} 2r + \varphi_a + \nu \qquad(1)$$</span>

where $\psi$ is the phase component associated with the interaction
between the radar signal and the elementary scatterers within the
resolution cell (dependent on the material and the location of the
scatterers), $2r$ is the 2-way travel path (i.e., $r$ is the
sensor-to-target distance measured along the satellite line of sight),
$\lambda$ is the system wavelength, $\varphi_a$ is the phase component
induced by propagation effects and $\nu$ is the noise.

Whenever an interferogram is generated, by computing the difference of
the phase values of homologous pixels belonging to two satellite SAR
images acquired at different times over the same area of interest, the
interferometric phase $\varphi_i$, i.e., the phase of each pixel of the
interferogram, is then the sum of the following (main) components:

<span id="eq-2">$$\varphi_i = \varphi_d + \varphi_a + \varphi_t + \nu \qquad(2)$$</span>

- **$\varphi_d$ − Displacement component:** Due to any difference in the
  position of the target between the two SAR images, measured in the
  line of sight of the satellite. The displacement component is normally
  the part of interest that algorithms aim to identify. This is the case
  for EGMS.
- **$\varphi_a$ − Atmospheric component:** Due to atmospheric
  perturbation of the electromagnetic waves emitted by the SAR system.
  In fact, the speed of propagation of the radar signal, directly
  impacting on the phase values of the detected image, depends on many
  factors, such as the amount of tropospheric moisture, temperature and
  pressure of the different atmospheric layers, the total electron
  content in the ionosphere, etc. The atmospheric component is normally
  considered a disturbance, and its reliable determination is one of the
  main challenges in InSAR data processing.
- **$\varphi_t$ − Topographic component:** Induced by different
  acquisition geometries at the time of the acquisition. This phase
  component can be strongly reduced by taking advantage of prior
  information about the local topography (e.g., using a Digital
  Elevation Model – DEM - of the area of interest) and accurate
  satellite orbit state vectors describing the acquisition geometries.
  In multi-interferogram processing (such as that used in EGMS), DEM
  accuracy requirements are relatively relaxed—a vertical accuracy of
  ~10 m is sufficient—because residual topographic errors can be
  estimated and removed during time-series analysis.
- **$\nu$ - Noise:** This term is the sum of two contributions: one due
  to variations in acquisition geometry that will affect the whole image
  (geometric decorrelation), and the other due to any temporal
  decorrelation of features within the image, such as changing
  vegetation, ploughed fields, demolition/construction of buildings
  (temporal decorrelation). As these types of noise become more
  pronounced, InSAR analysis becomes more challenging.

An example of a SAR interferogram is shown in
<a href="#fig-10" class="quarto-xref">Figure 10</a>. The displacement
field (corresponding to the component $\varphi_d$ in eq. 2) generated by
the $M_w$ 6.3 L’Aquila earthquake (6th April 2009) is clearly visible in
the interferogram. The acquisition geometries of the two SAR images used
to generate the interferogram were similar, strongly limiting the
topographic contribution ($\varphi_t$). However, large areas are
affected by phase noise (decorrelation) and almost no useful information
can be extracted from these areas. Moreover, even in areas where noise
contributions are low, atmospheric disturbances create low frequency
phase components ($\varphi_a$) that hinder the analysis of the
co-seismic displacement field.

Usually, not all pixels in a SAR interferogram contain useful
information. In fact, even if the phase of all pixels is composed of the
components shown in the eq. 1, whenever the noise component is
significant and overwhelming, no useful estimation can be obtained.
Pixels or patches of pixels which contain useful information are known
as coherent, and the indicator normally used to identify these points
and zones is called interferometric coherence. Additional details about
the interferometric coherence will be given in later sections.

<div id="fig-10">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-363f6fab4900086cb8a76cd57445e78b.jpeg"
style="width:341pt"
data-fig-alt="Satellite SAR (Synthetic Aperture Radar) interferogram displaying surface displacement or topography through a rainbow-coloured fringe pattern ranging from −π to +π phase values. The scale bar in the upper right indicates a distance of 20 km. A compass rose points north in the upper left corner. The image annotations explicitly label three notable phenomena: &#39;decorrelation&#39; in areas where the radar signal coherence is lost, and &#39;atmospheric effects&#39; pointing to distinct blue-shaded patches caused by atmospheric phase delay. A circular bullseye-like fringe pattern dominates the central portion of the scene, representing a localized surface deformation or topographical variation. The underlying monochrome terrain relief is visible beneath the overlapping phase fringe cycle. A horizontal colour bar at the bottom maps the phase cycle from blue (−π) through green, yellow, and orange to red (+π)."
alt="Satellite SAR (Synthetic Aperture Radar) interferogram displaying surface displacement or topography through a rainbow-coloured fringe pattern ranging from −π to +π phase values. The scale bar in the upper right indicates a distance of 20 km. A compass rose points north in the upper left corner. The image annotations explicitly label three notable phenomena: &#39;decorrelation&#39; in areas where the radar signal coherence is lost, and &#39;atmospheric effects&#39; pointing to distinct blue-shaded patches caused by atmospheric phase delay. A circular bullseye-like fringe pattern dominates the central portion of the scene, representing a localized surface deformation or topographical variation. The underlying monochrome terrain relief is visible beneath the overlapping phase fringe cycle. A horizontal colour bar at the bottom maps the phase cycle from blue (−π) through green, yellow, and orange to red (+π)." />

Figure 10: Example of a SAR differential interferogram (after removal of
topographic components). Interferometric fringes are generated by the
co-seismic deformation pattern caused by the L’Aquila earthquake in
Italy (April 2009). Images acquired by C-band SAR with approximate 5.5
cm wavelength, meaning each interferometric fringe represents
approximately 28 mm displacement in the satellite line of sight. SAR
data acquired by ESA’s Envisat mission.

</div>

Satellite SAR (Synthetic Aperture Radar) interferogram displaying
surface displacement or topography through a rainbow-coloured fringe
pattern ranging from −π to +π phase values. The scale bar in the upper
right indicates a distance of 20 km. A compass rose points north in the
upper left corner. The image annotations explicitly label three notable
phenomena: “decorrelation” in areas where the radar signal coherence is
lost, and “atmospheric effects” pointing to distinct blue-shaded patches
caused by atmospheric phase delay. A circular bullseye-like fringe
pattern dominates the central portion of the scene, representing a
localized surface deformation or topographical variation. The underlying
monochrome terrain relief is visible beneath the overlapping phase
fringe cycle. A horizontal colour bar at the bottom maps the phase cycle
from blue (−π) through green, yellow, and orange to red (+π).

All interferograms can be categorised using two main parameters: the
temporal baseline ($B_t$), and the normal baseline ($B_n$), more
precisely:

- $B_t$ is the time that separates the acquisition of the two images
  used to generate an interferogram. Intuitively, the shorter the period
  of separation, the higher the signal-to-noise ratio of the
  interferogram, and the better the phase coherence (i.e.,
  $\Delta\psi \sim 0$). In areas only slightly affected by temporal
  decorrelation (e.g., rock deserts, urban environments), even long
  periods of separation (high values of temporal baseline) do not
  necessarily affect signal quality. Those are the kind of radar targets
  most suitable for multi-temporal InSAR analysis.
- $B_n$ is the difference in position of the sensor between the two
  acquisitions, directly proportional to the change in incidence angle
  of the radar beam. The larger the normal baseline, the more sensitive
  the system to local topography, although the quality of the
  interferometric phase decreases. There is in fact a practical limit to
  the normal baseline, called critical baseline, where the differing
  view angles become so large that the phase signal becomes decorrelated
  and no useful information can be extracted. The critical baseline
  depends on the acquisition geometry and the bandwidth of the radar
  and, in the case of Sentinel-1, is around 8,000 m, much larger than
  the ‘orbital tube’ defined for the Sentinel-1 mission, which is less
  than 100 m (i.e., given any two acquisitions over a certain area the
  probability that the distance between the two orbital paths is more
  than 100 m is extremely low).

Every interferometric fringe in the interferogram corresponds to
displacement along the satellite line-of-sight of $\lambda/2$ (due to
the two-way travel path). Provided the displacement field is spatially
correlated, the fringe pattern would resemble a set of contour lines,
and the actual deformation would then be computed after a phase
unwrapping procedure, adding the proper number of phase cycles to each
pixel of the image, starting from a reference point $P_0$. Because InSAR
measurements are relative, displacement values are calculated with
respect to a reference point within the SAR scene that is assumed to be
motionless or to have known motion.

Almost all phase unwrapping algorithms assume that the true unwrapped
phase field is ‘smooth’ and varies ‘slowly’ in space. More precisely,
neighbouring phase values are supposed to be within one-half cycle
($\pi$ radians) of one another. Similar hypotheses are used to unwrap
along the time direction whenever displacement data are estimated from a
long temporal series of SAR images acquired over the same area of
interest at different times. Phase unwrapping is one of the most
difficult steps in InSAR data processing for which only sub-optimal
solutions can often be identified, especially when using only two SAR
images (i.e. one interferogram). Ground movements that cause unwrapping
difficulties include abrupt, discontinuous, or rapid displacements.

Apart from the processing difficulties presented by phase ambiguity, the
need for phase unwrapping implies that all InSAR measurements are
relative to a reference point and are not ‘absolute’. That is the reason
why EGMS uses GNSS data to calibrate all InSAR data, making it (almost)
independent of the selection of the reference point used in the
processing.

### Multi-interferogram techniques

As discussed in the previous sections, the interferometric technique
involves a phase comparison of SAR images, gathered at different times
with slightly different looking angles. The technology has the potential
to detect millimetre range variations, although, apart from cycle
ambiguity problems, practical limitations are found in temporal and
geometrical decorrelation and atmospheric artefacts.

Atmospheric components show a strong spatial correlation within every
single SAR acquisition, but they are uncorrelated in time. Conversely,
target motion is usually strongly correlated in time and can exhibit
different degrees of spatial correlation depending on the phenomenon at
hand.

To improve the accuracy of InSAR measurements, compared to conventional
analyses and to filter-out atmospheric effects, it is useful to work on
a set of SAR acquisitions, rather than just two images, thus adopting a
multi-interferogram approach. If the number of phase contributions to be
dealt with is to be limited, the analysis should focus on coherent
scatterers only (<a href="#fig-11" class="quarto-xref">Figure 11</a>),
i.e., radar targets only slightly affected by temporal and geometrical
decorrelation and that exhibit stable reflectivity values, known as
either Permanent or Persistent Scatterers (PS). In Persistent Scatterer
Interferometry (PSI), preserving the information associated with
point-wise coherent scatterers (the PS) that might be surrounded by
noisy pixels, means no spatial filtering is performed on the
interferograms.

To keep the mathematical framework simple, all interferograms are
generated using a single primary image and displacement values are
estimated selecting a single reference point, common to all
interferograms.

The concepts expressed in the previous paragraphs are the Basic
ingredients of any PSI technique, where the final goal is the estimation
of the elevation and possible displacement for each PS identified within
an area of interest, jointly exploiting all SAR scenes of the
interferometric data-stack.

<div id="fig-11">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-c0b9fed7d5478e77e62ce5a285cdae9d.jpeg"
style="width:440pt"
data-fig-alt="Persistent Scatterer Interferometry (PSI) conceptual diagrams comprising three panels labeled (a), (b), and (c). Panel (a) illustrates satellite radar acquisition geometry for Persistent Scatterer (PS) points. A satellite emits radar signals along paths $R_1$ and $R_2$ to a target building identified as a Persistent Scatterer (PS), reflecting surface changes with a range difference $\Delta R$. Vegetated areas surrounding the building feature crossed-out trees, indicating low coherence or unsuitability for Persistent Scatterer Interferometry analysis. Panel (b) shows a 3D stack of multiple interferometric images displayed across slant range and azimuth axes, with a vertical baseline axis ranging from 10 to 100. Persistent Scatterer (PS) points and a Reference (Ref) point are tracked vertically across the multi-temporal stack of satellite passes. Panel (c) represents the spatio-temporal distribution of Persistent Scatterer (PS) and Reference (Ref) points across time ($t_0, t_1, t_2, t_3, \dots, t_N$) and space. Horizontal lines represent acquisition epochs $\alpha_0, \alpha_1, \alpha_2, \alpha_3, \dots, \alpha_N$ showing phase values and deformation measurements over time for each spatial target."
alt="Persistent Scatterer Interferometry (PSI) conceptual diagrams comprising three panels labeled (a), (b), and (c). Panel (a) illustrates satellite radar acquisition geometry for Persistent Scatterer (PS) points. A satellite emits radar signals along paths $R_1$ and $R_2$ to a target building identified as a Persistent Scatterer (PS), reflecting surface changes with a range difference $\Delta R$. Vegetated areas surrounding the building feature crossed-out trees, indicating low coherence or unsuitability for Persistent Scatterer Interferometry analysis. Panel (b) shows a 3D stack of multiple interferometric images displayed across slant range and azimuth axes, with a vertical baseline axis ranging from 10 to 100. Persistent Scatterer (PS) points and a Reference (Ref) point are tracked vertically across the multi-temporal stack of satellite passes. Panel (c) represents the spatio-temporal distribution of Persistent Scatterer (PS) and Reference (Ref) points across time ($t_0, t_1, t_2, t_3, \dots, t_N$) and space. Horizontal lines represent acquisition epochs $\alpha_0, \alpha_1, \alpha_2, \alpha_3, \dots, \alpha_N$ showing phase values and deformation measurements over time for each spatial target." />

Figure 11: A) multi-interferogram techniques aim at identifying coherent
radar targets (referred to as persistent scatterers) that are only
slightly affected by phase decorrelation. b) Given a data stack of
multi-temporal SAR acquisitions, the analysis is carried out on a sparse
PS grid, rather than on all image pixels. c) After PS identification and
reference point selection, atmospheric effects are estimated and removed
taking advantage of their statistical behaviour. The APS superimposed on
each SAR image is almost uncorrelated in time, but is correlated
spatially, while displacement phase components are usually correlated in
time. (Adapted from Ferretti, 2014).

</div>

Persistent Scatterer Interferometry (PSI) conceptual diagrams comprising
three panels labeled (a), (b), and (c).

Panel (a) illustrates satellite radar acquisition geometry for
Persistent Scatterer (PS) points. A satellite emits radar signals along
paths $R_1$ and $R_2$ to a target building identified as a Persistent
Scatterer (PS), reflecting surface changes with a range difference
$\Delta R$. Vegetated areas surrounding the building feature crossed-out
trees, indicating low coherence or unsuitability for Persistent
Scatterer Interferometry analysis.

Panel (b) shows a 3D stack of multiple interferometric images displayed
across slant range and azimuth axes, with a vertical baseline axis
ranging from 10 to 100. Persistent Scatterer (PS) points and a Reference
(Ref) point are tracked vertically across the multi-temporal stack of
satellite passes.

Panel (c) represents the spatio-temporal distribution of Persistent
Scatterer (PS) and Reference (Ref) points across time
($t_0, t_1, t_2, t_3, \dots, t_N$) and space. Horizontal lines represent
acquisition epochs
$\alpha_0, \alpha_1, \alpha_2, \alpha_3, \dots, \alpha_N$ showing phase
values and deformation measurements over time for each spatial target.

There are several multi-interferogram processing techniques that differ
mainly in the rules used to choose the image-pairs processed that make
the individual interferograms which are then processed collectively. Any
two SAR images of the same place can be processed to obtain an
interferogram, but only those conforming to specific parameters will
yield useful data.

The SAR images that make up an interferometric pair can be defined in
terms of their temporal and normal baselines that, for some techniques,
must both fulfil certain thresholds and limits.

As mentioned, the various multi-interferogram techniques differ mainly
in the set of rules used to establish which image pairs shall be
interferometrically processed. Many tutorials are available. The
interested readers should refer to the bibliographic references at the
end of the document.

Three established methods are outlined below:

- **Persistent Scatterer Interferometry (PSI):** In a set of $N$ SAR
  images, one is selected as a reference, normally in the temporal
  centre of the dataset to minimize the dispersion of the temporal
  baseline values. $N-1$ interferometric pairs are established between
  the reference image and the remaining $N-1$, resulting in the
  generation of $N-1$ interferograms. All the interferograms are used in
  the processing (except those showing strong decorrelation effects over
  large portions of the image due, for instance, to snow coverage).
- **Advanced Methods based on both PS and DS:** In a set of $N$ images
  all possible interferograms are generated, by computing the coherence
  matrix of each image pixel. An optimum set of $N$ phase values is then
  extracted from each matrix. After the estimation of the optimum phase
  values, the processing follows the steps used by most PSI algorithms.
  An example of these algorithms is SqueeSAR® (Ferretti et al., 2011).
- **Small Baseline Subset (SBAS):** Thresholds for the normal and
  temporal baselines are established and then all image-pairs according
  to these thresholds are processed. Consequently, there is no single
  primary scene. The SBAS approach reduces issues caused by temporal
  decorrelation because of the shorter spatial and temporal thresholds
  imposed. However, as not all interferometric pairs are used in the
  processing, results can suffer more from fading signals affecting DS,
  at least whenever the number of interferograms is kept to a minimum
  (Ansari et al., 2021).

Another differentiator between different multi-interferogram techniques
is their focus on different families of radar targets, which will be the
subject of the next section.

### Pointwise and Distributed Scatterers

There are two main families of persistent scatterer that can be
identified in a SAR image; ‘Pointwise’ and ‘Distributed’
(<a href="#fig-12" class="quarto-xref">Figure 12</a>). Both are part of
EGMS products.

- **Pointwise scatterers (PS):** These are ground features creating a
  dominant scattering centre within the resolution cell they belong to,
  strongly limiting any phase decorrelation effects due to different
  acquisition geometries. In fact, whenever there is a strong, dominant,
  scatterer within a resolution cell the interference effects between
  different scatterers almost disappear. Point scatterers are usually
  characterised by high reflectivity values and stable phase values.
  Objects that make good radar targets are varied and can be natural or
  man-made. Among the natural forms are rock outcrops, hard un-vegetated
  earth surfaces, boulders, etc. Among the artificial objects are
  buildings, streetlights, transmission towers, bridge parapets,
  above-ground pipelines, features on dams and roof structures, and any
  rectilinear structure that can create a dihedral that reflects the
  radar signal back to the satellite (Perissin and Ferretti, 2007). PS
  density depends heavily on terrain cover: vegetated areas exhibit a
  low density of radar targets suitable for InSAR measurements, while
  urban areas are favourable for PS analyses. No measurement points are
  identified over water and in general where radar reflectivity changes
  with time.
- **Distributed scatterers (DS):** These are ground features that
  individually do not show strong amplitude, nor a very stable phase,
  yet, when combined via averaging, their spatial and electromagnetic
  homogeneity allows specific algorithms to amplify their radar
  response. Although many PS can be identified in urban areas, DS are
  much more common in natural environments and, even although often
  affected by geometrical decorrelation, can exhibit good coherence
  levels even in interferograms with temporal baselines of many years,
  provided that normal baselines values are kept low. To enhance
  signal-to-noise ratios (SNR), interferograms should be filtered
  spatially, and only pixels exhibiting good coherence in many
  interferograms should be considered for analysis.

<div id="fig-12">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-0cbd02e0a203253a452adde73c0adfe3.jpeg"
data-fig-alt="Conceptual diagram illustrating the distinction between Permanent or Persistent Scatterers (PS) and Distributed Scatterers (DS) using Synthetic Aperture Radar (SAR) satellite acquisitions over a gridded landscape. The diagram contains three main components: a satellite emitting radar signals toward the surface, a signal intensity chart in the top right, and a perspective isometric grid representing different land cover types and radar target behaviors on the ground. Legend definitions on the left: - Red indicates PS (Permanent Scatterers), representing point-wise coherent targets such as electricity pylons that exhibit stable reflectivity and high phase consistency. - Blue indicates DS (Distributed Scatterers), representing natural surfaces such as low vegetation, water, and agricultural plots with moderate backscatter. - Orange indicates No Data areas. Signal chart (top right): - Displays &#39;Received Signal&#39; on the Y-axis against &#39;Range&#39; on the X-axis. - Red stems highlight sharp, high-amplitude peaks corresponding to Persistent Scatterers (PS). - Blue and orange waveforms represent the noisy background and smaller amplitude variations corresponding to Distributed Scatterers (DS) and low-signal areas. Landscape grid: - Grid cells display various ground covers including forests (green tree icons), water/wetlands (light blue cells), agricultural fields (orange/green patterned cells), and bare soil or urban infrastructure (electricity pylon towers). - Red-highlighted grid cells mark the locations of Persistent Scatterers associated with the pylon structures, which stand out as high-coherence point targets amidst surrounding distributed scatterer pixels."
alt="Conceptual diagram illustrating the distinction between Permanent or Persistent Scatterers (PS) and Distributed Scatterers (DS) using Synthetic Aperture Radar (SAR) satellite acquisitions over a gridded landscape. The diagram contains three main components: a satellite emitting radar signals toward the surface, a signal intensity chart in the top right, and a perspective isometric grid representing different land cover types and radar target behaviors on the ground. Legend definitions on the left: - Red indicates PS (Permanent Scatterers), representing point-wise coherent targets such as electricity pylons that exhibit stable reflectivity and high phase consistency. - Blue indicates DS (Distributed Scatterers), representing natural surfaces such as low vegetation, water, and agricultural plots with moderate backscatter. - Orange indicates No Data areas. Signal chart (top right): - Displays &#39;Received Signal&#39; on the Y-axis against &#39;Range&#39; on the X-axis. - Red stems highlight sharp, high-amplitude peaks corresponding to Persistent Scatterers (PS). - Blue and orange waveforms represent the noisy background and smaller amplitude variations corresponding to Distributed Scatterers (DS) and low-signal areas. Landscape grid: - Grid cells display various ground covers including forests (green tree icons), water/wetlands (light blue cells), agricultural fields (orange/green patterned cells), and bare soil or urban infrastructure (electricity pylon towers). - Red-highlighted grid cells mark the locations of Persistent Scatterers associated with the pylon structures, which stand out as high-coherence point targets amidst surrounding distributed scatterer pixels." />

Figure 12: Point scatterers (PS) vs distributed scatterers (DS).

</div>

Conceptual diagram illustrating the distinction between Permanent or
Persistent Scatterers (PS) and Distributed Scatterers (DS) using
Synthetic Aperture Radar (SAR) satellite acquisitions over a gridded
landscape. The diagram contains three main components: a satellite
emitting radar signals toward the surface, a signal intensity chart in
the top right, and a perspective isometric grid representing different
land cover types and radar target behaviors on the ground.

Legend definitions on the left: - Red indicates PS (Permanent
Scatterers), representing point-wise coherent targets such as
electricity pylons that exhibit stable reflectivity and high phase
consistency. - Blue indicates DS (Distributed Scatterers), representing
natural surfaces such as low vegetation, water, and agricultural plots
with moderate backscatter. - Orange indicates No Data areas.

Signal chart (top right): - Displays “Received Signal” on the Y-axis
against “Range” on the X-axis. - Red stems highlight sharp,
high-amplitude peaks corresponding to Persistent Scatterers (PS). - Blue
and orange waveforms represent the noisy background and smaller
amplitude variations corresponding to Distributed Scatterers (DS) and
low-signal areas.

Landscape grid: - Grid cells display various ground covers including
forests (green tree icons), water/wetlands (light blue cells),
agricultural fields (orange/green patterned cells), and bare soil or
urban infrastructure (electricity pylon towers). - Red-highlighted grid
cells mark the locations of Persistent Scatterers associated with the
pylon structures, which stand out as high-coherence point targets amidst
surrounding distributed scatterer pixels.

Multi-interferogram techniques based on the SBAS approach focus on DS,
while PSI algorithms aim to detect and exploit (mostly) PS. Lately, a
growing number of InSAR processing algorithms (such as SqueeSAR®) try to
extract information from both families of radar targets.

The utilisation of both pointwise and distributed scatterers allows
multi-interferogram techniques to effectively retrieve data over varying
landcover types (<a href="#fig-12" class="quarto-xref">Figure 12</a>).
The most advanced techniques process the two families of scatterers
jointly, in a single process.

While point scatterers are relatively simple to handle, distributed
scatterers, by nature of their spatially distributed nature, must be
consciously managed. In fact, any spatial averaging should be carried
out only on pixels exhibiting similar reflectivity values (and possibly
affected by the same displacement), which should be identified using
specific statistical approaches. Moreover, as pointed out in recent
publications (Ansari et al., 2021), DS can be affected by “fading
signals” that can bias the estimation of ground motion.

## A Generic Multi-Interferogram InSAR Processor

EGMS products are being made by a consortium comprising four different
InSAR Processing Entities (IPE). Consequently, there are differences in
the processing algorithms implemented in the different processing
chains, although the end products have the same attributes, and all meet
the project’s requirements in terms of quality, consistency and
homogeneity. This section describes the main components that are common
to all, i.e., the processing steps of a generic multi-interferogram
InSAR processor for wide area processing.

InSAR techniques based on Persistent Scatterer Interferometry (PSI), at
the core of the EGMS service, are based on a 2-step processing strategy:
first all interferograms are unwrapped on a sparse grid of PS Candidates
(PSC), then, after estimation and removal of the atmospheric components,
all points providing useful information are identified and the final
results are generated
(<a href="#fig-13" class="quarto-xref">Figure 13</a>). Due to the high
spatial correlation of atmospheric phase components, even a sparse grid
of measurements may allow proper sampling of the atmospheric effects:
their phase components can be estimated on a sparse grid of coherent
scatterers and then interpolated all over the image, obtaining an
estimation of the atmospheric phase screen on each interferogram. After
estimation and removal of the atmospheric effects (or, at least, after a
strong reduction of their impact on the data), it is possible to operate
a pixel-by-pixel analysis that can further improve the results by
increasing the spatial density of measurement points (MP). Both
elevation and displacement data can be estimated for all MP by jointly
using all SAR images, compensated for atmospheric disturbances.

<div id="fig-13">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-c9f07d5659728effa01890c4be1ac3ea.png"
style="width:435pt"
data-fig-alt="SAR processing workflow diagram detailing the sequential steps for processing Synthetic Aperture Radar (SAR) images and Digital Elevation Model (DEM) data to generate ground motion deliverables. The process follows a sequential workflow: 1. Input SAR Images undergo Reference Image Selection. 2. The selected reference and images undergo Co-Registration. 3. The co-registered data is combined with an external Digital Elevation Model (DEM) input to generate a Differential Interferogram. 4. The output feeds into MPs Candidates (Measurement Points Candidates) selection. 5. Data is processed through a Geodetic Network. 6. The process continues to Phase Unwrapping. 7. Atmospheric Processing is applied to remove atmospheric delays. 8. MP (PS/DS) Identification is performed to identify Persistent Scatterers and Distributed Scatterers. 9. Side Lobes Removal is executed. 10. Geocoding is applied to convert radar coordinates to map coordinates. 11. Process ends with the generation of final Deliverables."
alt="SAR processing workflow diagram detailing the sequential steps for processing Synthetic Aperture Radar (SAR) images and Digital Elevation Model (DEM) data to generate ground motion deliverables. The process follows a sequential workflow: 1. Input SAR Images undergo Reference Image Selection. 2. The selected reference and images undergo Co-Registration. 3. The co-registered data is combined with an external Digital Elevation Model (DEM) input to generate a Differential Interferogram. 4. The output feeds into MPs Candidates (Measurement Points Candidates) selection. 5. Data is processed through a Geodetic Network. 6. The process continues to Phase Unwrapping. 7. Atmospheric Processing is applied to remove atmospheric delays. 8. MP (PS/DS) Identification is performed to identify Persistent Scatterers and Distributed Scatterers. 9. Side Lobes Removal is executed. 10. Geocoding is applied to convert radar coordinates to map coordinates. 11. Process ends with the generation of final Deliverables." />

Figure 13: Representation of a generic InSAR processing chain.

</div>

SAR processing workflow diagram detailing the sequential steps for
processing Synthetic Aperture Radar (SAR) images and Digital Elevation
Model (DEM) data to generate ground motion deliverables.

The process follows a sequential workflow: 1. Input SAR Images undergo
Reference Image Selection. 2. The selected reference and images undergo
Co-Registration. 3. The co-registered data is combined with an external
Digital Elevation Model (DEM) input to generate a Differential
Interferogram. 4. The output feeds into MPs Candidates (Measurement
Points Candidates) selection. 5. Data is processed through a Geodetic
Network. 6. The process continues to Phase Unwrapping. 7. Atmospheric
Processing is applied to remove atmospheric delays. 8. MP (PS/DS)
Identification is performed to identify Persistent Scatterers and
Distributed Scatterers. 9. Side Lobes Removal is executed. 10. Geocoding
is applied to convert radar coordinates to map coordinates. 11. Process
ends with the generation of final Deliverables.

In the following sections, we will describe the most important
processing steps, namely:

- Reference image selection, coregistration and interferogram generation
- Selection of “MP candidates”
- Multi-interferogram phase unwrapping
- Estimation of the atmospheric phase screen
- Identification of all MP and generation of the results

### Reference image selection

Given $N$ SAR images of the area of interest characterized by the same
acquisition geometry, data are first co-registered on a unique primary,
carefully selected in order to minimize the dispersion of temporal and
geometrical baseline values
(<a href="#fig-14" class="quarto-xref">Figure 14</a>) and maximize the
average coherence, i.e., the expected SNR of all interferograms:

$$\max_i \left\{ \sum_{j=1}^{N} \left(1 - \frac{\lvert B_n^{ij} \rvert}{B_c}\right) \cdot e^{-\lvert B_t^{ij} \rvert / \tau} \right\}$$

where $B_n^{ij}$ and $B_t^{ij}$ are the geometrical (normal) and
temporal baseline of the interferogram between image $i$ and $j$, $B_c$
is the critical baseline of the system (dependent on the radar
bandwidth, wavelength, and acquisition geometry) and $\tau$ is a
decorrelation constant, usually set to 30 days.

<div id="fig-14">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-60f2303c7fd3348191ca6a6707053e0a.jpeg"
style="width:379pt"
data-fig-alt="Scatter plot with baseline network connections showing perpendicular baseline ($B_n$ in metres) on the vertical axis against time (in days) on the horizontal axis. The vertical axis ranges from −150 m to +150 m with tick marks at −150, −100, −50, 0, +50, +100, and +150 m. The horizontal axis represents time in days with labelled major ticks at 70, 140, 210, 280, 350, 420, 490, 560, and 630 days. A central reference point labelled &#39;Master&#39; is positioned at time 350 days and $B_n = 0$ m. Multiple secondary SAR acquisitions (data points) are distributed across the time-baseline space, connected by lines radiating outward from the central Master acquisition to form a single-master interferogram network. Point coordinates (approximate time in days, baseline in metres) include: (0, +25), (35, +60), (140, +75), (210, +25), (280, +35), (315, +135), (390, +60), (455, +28), (525, +118), (595, +100), and positive/negative baseline counterparts extending from day 0 to 630. The chart illustrates a star-graph configuration for Interferometric Synthetic Aperture Radar processing, where multiple slave acquisitions are paired with a single master image to generate interferograms."
alt="Scatter plot with baseline network connections showing perpendicular baseline ($B_n$ in metres) on the vertical axis against time (in days) on the horizontal axis. The vertical axis ranges from −150 m to +150 m with tick marks at −150, −100, −50, 0, +50, +100, and +150 m. The horizontal axis represents time in days with labelled major ticks at 70, 140, 210, 280, 350, 420, 490, 560, and 630 days. A central reference point labelled &#39;Master&#39; is positioned at time 350 days and $B_n = 0$ m. Multiple secondary SAR acquisitions (data points) are distributed across the time-baseline space, connected by lines radiating outward from the central Master acquisition to form a single-master interferogram network. Point coordinates (approximate time in days, baseline in metres) include: (0, +25), (35, +60), (140, +75), (210, +25), (280, +35), (315, +135), (390, +60), (455, +28), (525, +118), (595, +100), and positive/negative baseline counterparts extending from day 0 to 630. The chart illustrates a star-graph configuration for Interferometric Synthetic Aperture Radar processing, where multiple slave acquisitions are paired with a single master image to generate interferograms." />

Figure 14: Example of baseline plot where each acquisition corresponds
to a point having a specific geometrical and temporal baseline with
respect to a reference (primary) orbit.

</div>

Scatter plot with baseline network connections showing perpendicular
baseline ($B_n$ in metres) on the vertical axis against time (in days)
on the horizontal axis. The vertical axis ranges from −150 m to +150 m
with tick marks at −150, −100, −50, 0, +50, +100, and +150 m. The
horizontal axis represents time in days with labelled major ticks at 70,
140, 210, 280, 350, 420, 490, 560, and 630 days. A central reference
point labelled “Master” is positioned at time 350 days and $B_n = 0$ m.
Multiple secondary SAR acquisitions (data points) are distributed across
the time-baseline space, connected by lines radiating outward from the
central Master acquisition to form a single-master interferogram
network. Point coordinates (approximate time in days, baseline in
metres) include: (0, +25), (35, +60), (140, +75), (210, +25), (280,
+35), (315, +135), (390, +60), (455, +28), (525, +118), (595, +100), and
positive/negative baseline counterparts extending from day 0 to 630. The
chart illustrates a star-graph configuration for Interferometric
Synthetic Aperture Radar processing, where multiple slave acquisitions
are paired with a single master image to generate interferograms.

Sub-optimal selection of a primary image can have a significant impact
on the quality of InSAR measurements, as all interferograms are
generated using that image as the reference one. That is the reason why
SAR operators usually carry out a visual inspection of this SAR image
before starting the InSAR analysis, checking whether the data suffered
from any loss of SNR (due, for instance, to severe weather conditions at
the time of the acquisition) or exhibit any processing artefacts
introduced during the data focusing phase.

Furthermore, to maintain high-quality results, the reference image may
be changed when updating an analysis on a previously processed area, if
it drifts too far from the dataset’s temporal barycentre or falls
outside the designated temporal span of the analysis.

### Image Co-registration

Co-registration involves the resampling of all secondary images onto the
grid of the primary one, to ensure pixel-to-pixel alignment. Accurate
co-registration is fundamental to InSAR processing, as it ensures
individual targets on the ground contribute to the same pixel in all
images of the dataset.

<div id="fig-15">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-9017511dc7f45eac75cefc903c3221fb.png"
style="width:338pt"
data-fig-alt="InSAR processing workflow diagram detailing the data inputs, reference selection, geometric co-registration, and spectral diversity analysis steps. The process involves the following sequential and parallel steps: 1. Input datasets comprise Orbits, Sentinel-1 (S1) Images, and a Digital Elevation Model (DEM). 2. S1 Images feed into Master Selection, which generates a Master Image. 3. Orbits, S1 Images, DEM, and the Master Image feed into Geometric Co-Registration. 4. Once geometric co-registration is complete, the output proceeds to Spectral Diversity analysis. 5. The spectral diversity output proceeds to Overlapping areas data analysis as the final step in this processing chain."
alt="InSAR processing workflow diagram detailing the data inputs, reference selection, geometric co-registration, and spectral diversity analysis steps. The process involves the following sequential and parallel steps: 1. Input datasets comprise Orbits, Sentinel-1 (S1) Images, and a Digital Elevation Model (DEM). 2. S1 Images feed into Master Selection, which generates a Master Image. 3. Orbits, S1 Images, DEM, and the Master Image feed into Geometric Co-Registration. 4. Once geometric co-registration is complete, the output proceeds to Spectral Diversity analysis. 5. The spectral diversity output proceeds to Overlapping areas data analysis as the final step in this processing chain." />

Figure 15: Co-registration workflow.

</div>

InSAR processing workflow diagram detailing the data inputs, reference
selection, geometric co-registration, and spectral diversity analysis
steps.

The process involves the following sequential and parallel steps: 1.
Input datasets comprise Orbits, Sentinel-1 (S1) Images, and a Digital
Elevation Model (DEM). 2. S1 Images feed into Master Selection, which
generates a Master Image. 3. Orbits, S1 Images, DEM, and the Master
Image feed into Geometric Co-Registration. 4. Once geometric
co-registration is complete, the output proceeds to Spectral Diversity
analysis. 5. The spectral diversity output proceeds to Overlapping areas
data analysis as the final step in this processing chain.

Co-registration must compensate for several factors including:

- Different acquisition geometries originating from non-identical
  orbital paths.
- Different sensor parameters (e.g., sampling rates, PRF, velocities),
  although these effects are minimised in EGMS, as all SAR data are
  acquired by twin satellites.

The first step in co-registration is the 2D resampling of the secondary
image based on the satellite state vectors of the two images (primary
and secondary) and a digital elevation model of the area of interest.
The estimation of (re)sampling parameters is then refined via local
cross-correlation analyses over small image patches, recovering possible
errors introduced by orbital errors, timing errors, etc. The precision
of satellite state vectors provided by ESA for the Copernicus missions
is extremely high and, in some processing chains, the resampling is
carried out based on the orbital data only, without any
cross-correlation step.

As already mentioned, SAR data used for EGMS is acquired by Sentinel-1
in Interferometric Wide (IW) Swath mode that implements a new type of
ScanSAR mode called ‘Terrain Observation with Progressive Scan’ (TOPS).
TOPS mode aims to achieve the same coverage and resolution as ScanSAR,
but with a nearly uniform signal-to-noise ratio and therefore better
image quality.

Sentinel-1 IW acquisitions, although extremely effective for covering
wide areas, have very tight requirements for InSAR applications. In
fact, due to the TOPS acquisition mode, even a small error in the
azimuth co-registration would cause artificial phase ramps within each
burst (Prats et al., 2012).

<div id="fig-16">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-5c6bd5e52c1bf1ad84550204d52ae6ea.jpeg"
style="width:386pt"
data-fig-alt="Three-panel satellite radar imagery comparison used in European Ground Motion Service (EGMS) data processing for Interferometric Synthetic Aperture Radar (InSAR) analysis. The left panel shows a grayscale Synthetic Aperture Radar (SAR) amplitude image representing backscatter intensity over a land surface. The middle and right panels show rainbow-coloured InSAR interferograms (phase difference maps wrapped from 0 to 2$\pi$) generated with different primary image acquisitions, illustrating fringe patterns caused by topography, surface deformation, and atmospheric delay."
alt="Three-panel satellite radar imagery comparison used in European Ground Motion Service (EGMS) data processing for Interferometric Synthetic Aperture Radar (InSAR) analysis. The left panel shows a grayscale Synthetic Aperture Radar (SAR) amplitude image representing backscatter intensity over a land surface. The middle and right panels show rainbow-coloured InSAR interferograms (phase difference maps wrapped from 0 to 2$\pi$) generated with different primary image acquisitions, illustrating fringe patterns caused by topography, surface deformation, and atmospheric delay." />

Figure 16: Prats et al., 2012 - Example of along-track linear phase
ramps in a TOPS interferogram due to an artificially induced azimuth
constant registration error (middle). Interferogram coherence (left).
The same interferogram without azimuth registration error (right).

</div>

Three-panel satellite radar imagery comparison used in European Ground
Motion Service (EGMS) data processing for Interferometric Synthetic
Aperture Radar (InSAR) analysis. The left panel shows a grayscale
Synthetic Aperture Radar (SAR) amplitude image representing backscatter
intensity over a land surface. The middle and right panels show
rainbow-coloured InSAR interferograms (phase difference maps wrapped
from 0 to 2$\pi$) generated with different primary image acquisitions,
illustrating fringe patterns caused by topography, surface deformation,
and atmospheric delay.

Typically, to avoid phase artifacts between bursts, an azimuth
co-registration accuracy better than 0.001 pixels is necessary. The
established method to achieve the necessary azimuth co-registration
accuracy is based on Enhanced Spectral Diversity (Scheiber, 2000; Prats,
2012), which is at the core of all co-registration algorithms used in
Sentinel-1 InSAR applications. This resampling technique is applied as a
second step (after the first resampling based on DEM and satellite state
vectors) whenever a multi-burst approach is adopted for data processing.

### Generation of differential interferograms

InSAR is based on the measurement of phase changes. Operationally, an
interferogram is made by multiplying the complex values of one SAR image
by the complex conjugate of another one, after they have been properly
resampled (co-registered) on the same grid:

<span id="eq-3">$$I = z_P z_S^* = A_P A_S e^{j(\varphi_P - \varphi_S)} = A_i e^{j\varphi_i} \qquad(3)$$</span>

The first image is conventionally called the ‘primary’ image, while the
second is the ‘secondary’ one (hence the subscript $P$ and $S$ to the
complex values $z$, the amplitude values ($A$) and the phase components
($\varphi$)). For each pixel $P$, the differences of the phase
components can be expressed by
<a href="#eq-2" class="quarto-xref">Equation 2</a> introduced in
<a href="#sec-interferometric-phase-components"
class="quarto-xref">Section 3.1.2</a> that we report here for
convenience:

$$\varphi_i = \varphi_d + \varphi_a + \varphi_t + \nu$$

where $\varphi_d = \frac{4\pi}{\lambda} d$ is the phase shift introduced
by the target displacement $d$ between the two acquisitions, $\varphi_a$
is a phase contribution induced by different atmospheric conditions at
the time of the acquisitions, $\varphi_t$ is a component due to the
changes in the acquisition geometry (i.e., non-zero geometrical
baseline), strongly dependent on the local topography, and $\nu$ is the
noise (not only thermal, but including also temporal and geometrical
decorrelation phenomena impacting on the phase value of the pixel).

Any multi-interferogram technique aiming at detecting and monitoring
ground deformation must perform three main tasks:

1.  Identify pixels characterized by high SNR (low noise, $\nu$).
2.  Estimate and remove atmospheric effects ($\varphi_a$).
3.  Estimate local displacements compensating for possible topographic
    effects ($\varphi_t$).

The process is not trivial since phase values are known modulo-$2\pi$
and the proper number of phase cycles has to be estimated by means of a
phase unwrapping algorithm. However, one should consider any InSAR
processing chain as a process starting from a set of interferograms -
where phase values are a blend of different signal components – and
aiming at separating the different phase contributions
(<a href="#fig-17" class="quarto-xref">Figure 17</a>).

<div id="fig-17">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-ff221fd165bec1061063aecaba32452f.jpeg"
data-fig-alt="Decomposition workflow diagram illustrating the constituent components of an Interferometric Synthetic Aperture Radar (InSAR) interferogram used in the European Ground Motion Service (EGMS). The top sequence shows an original interferogram equated to the sum of its distinct phase components: 1. Original interferogram equals the atmospheric phase screen plus Digital Elevation Model (DEM) related component plus deformation plus noise. The bottom sequence demonstrates a spatial operation involving azimuth and range axes (with a satellite icon indicating acquisition geometry) linking to a processed interferogram image, which is equated to a combined phase screen and deformation component plus noise. The process models the decomposition of satellite radar interferometry signals into physical and atmospheric contributors, highlighting atmospheric phase screens, topographic residuals from Digital Elevation Models, surface deformation signals, and decorrelation noise."
alt="Decomposition workflow diagram illustrating the constituent components of an Interferometric Synthetic Aperture Radar (InSAR) interferogram used in the European Ground Motion Service (EGMS). The top sequence shows an original interferogram equated to the sum of its distinct phase components: 1. Original interferogram equals the atmospheric phase screen plus Digital Elevation Model (DEM) related component plus deformation plus noise. The bottom sequence demonstrates a spatial operation involving azimuth and range axes (with a satellite icon indicating acquisition geometry) linking to a processed interferogram image, which is equated to a combined phase screen and deformation component plus noise. The process models the decomposition of satellite radar interferometry signals into physical and atmospheric contributors, highlighting atmospheric phase screens, topographic residuals from Digital Elevation Models, surface deformation signals, and decorrelation noise." />

Figure 17: Multi-interferogram algorithms aim at exploiting
multi-temporal InSAR data stacks for separating different phase
components: target displacement, topography dependent components and
atmospheric effects.

</div>

Decomposition workflow diagram illustrating the constituent components
of an Interferometric Synthetic Aperture Radar (InSAR) interferogram
used in the European Ground Motion Service (EGMS).

The top sequence shows an original interferogram equated to the sum of
its distinct phase components: 1. Original interferogram equals the
atmospheric phase screen plus Digital Elevation Model (DEM) related
component plus deformation plus noise.

The bottom sequence demonstrates a spatial operation involving azimuth
and range axes (with a satellite icon indicating acquisition geometry)
linking to a processed interferogram image, which is equated to a
combined phase screen and deformation component plus noise.

The process models the decomposition of satellite radar interferometry
signals into physical and atmospheric contributors, highlighting
atmospheric phase screens, topographic residuals from Digital Elevation
Models, surface deformation signals, and decorrelation noise.

This problem can be made more tractable by using: (a) an estimate of the
local topography; (b) a statistical description of the signals to be
estimated or removed and (c) a model of the variation of the
interferometric phase in the neighborhood of a generic pixel $P_0$,
namely:

<span id="eq-4">$$\phi(P) - \phi(P_0) \approx \frac{4\pi}{\lambda} d + C_z \cdot \varepsilon_z + \varphi_a + \text{noise} \qquad(4)$$</span>

where $C_z$ is a constant proportional to the normal baseline ($B_n$) of
the interferogram, $\varepsilon_z$ is error in the DEM used to
compensate the topographic component and $d$ is target displacement to
be estimated.

In fact, an estimation of the local topography is always available (as a
minimum, one could consider the Earth ellipsoid as an a priori model)
and the “raw” interferograms can be compensated for the phase
contribution expected from this topography. The process is sketched in
<a href="#fig-18" class="quarto-xref">Figure 18</a>, where the
“synthetic interferogram” obtained from the DEM and the satellite state
vectors, is subtracted from the original interferogram obtaining a
differential interferogram, where atmospheric contributions and possible
phase components due to surface deformation become visible. A
differential interferogram is then an interferogram where
baseline-related phase components have been estimated and (mostly)
removed using an a priori DEM.

<div id="fig-18">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-c464be76ca6f46d551e577fabd03594f.jpeg"
style="width:441pt"
data-fig-alt="Synthetic Aperture Radar (SAR) processing workflow for generating a differential interferogram, consisting of three primary operational components: input satellite image pairs, a Digital Elevation Model (DEM), and radar acquisition parameters. 1. Two co-registered SAR images (primary in blue, secondary in red) are acquired along range and azimuth coordinates to produce an interferogram (left panel) containing topographic, displacement, and atmospheric phase fringes. 2. A Digital Elevation Model (DEM) and contour map (top centre) are used to simulate the topographic phase component, generating a synthetic interferogram (middle panel). 3. The synthetic interferogram is subtracted from the initial interferogram to yield the differential interferogram (right panel), which isolates ground displacement and atmospheric/noise residuals. Acquisition metadata parameters shown in the top right box are: Sensor = ERS-1/2, Pol. = VV, Band = C, wavelength $\lambda = 0.0566\text{ m}$, carrier frequency $f_0 = 5.3\text{ GHz}$, Orbit = ascending, perpendicular baseline $B_n = 59\text{ m}$, and temporal baseline $B_t = 1\text{ day}$."
alt="Synthetic Aperture Radar (SAR) processing workflow for generating a differential interferogram, consisting of three primary operational components: input satellite image pairs, a Digital Elevation Model (DEM), and radar acquisition parameters. 1. Two co-registered SAR images (primary in blue, secondary in red) are acquired along range and azimuth coordinates to produce an interferogram (left panel) containing topographic, displacement, and atmospheric phase fringes. 2. A Digital Elevation Model (DEM) and contour map (top centre) are used to simulate the topographic phase component, generating a synthetic interferogram (middle panel). 3. The synthetic interferogram is subtracted from the initial interferogram to yield the differential interferogram (right panel), which isolates ground displacement and atmospheric/noise residuals. Acquisition metadata parameters shown in the top right box are: Sensor = ERS-1/2, Pol. = VV, Band = C, wavelength $\lambda = 0.0566\text{ m}$, carrier frequency $f_0 = 5.3\text{ GHz}$, Orbit = ascending, perpendicular baseline $B_n = 59\text{ m}$, and temporal baseline $B_t = 1\text{ day}$." />

Figure 18: Differential interferogram generation (adapted from Ferretti,
2014). In the original and the synthetic interferogram phase components
related to the “flat Earth” model have been removed for visualization
purposes.

</div>

Synthetic Aperture Radar (SAR) processing workflow for generating a
differential interferogram, consisting of three primary operational
components: input satellite image pairs, a Digital Elevation Model
(DEM), and radar acquisition parameters. 1. Two co-registered SAR images
(primary in blue, secondary in red) are acquired along range and azimuth
coordinates to produce an interferogram (left panel) containing
topographic, displacement, and atmospheric phase fringes. 2. A Digital
Elevation Model (DEM) and contour map (top centre) are used to simulate
the topographic phase component, generating a synthetic interferogram
(middle panel). 3. The synthetic interferogram is subtracted from the
initial interferogram to yield the differential interferogram (right
panel), which isolates ground displacement and atmospheric/noise
residuals. Acquisition metadata parameters shown in the top right box
are: Sensor = ERS-1/2, Pol. = VV, Band = C, wavelength
$\lambda = 0.0566\text{ m}$, carrier frequency $f_0 = 5.3\text{ GHz}$,
Orbit = ascending, perpendicular baseline $B_n = 59\text{ m}$, and
temporal baseline $B_t = 1\text{ day}$.

From <a href="#eq-4" class="quarto-xref">Equation 4</a> it is clear that
SAR interferometry can be used to optimize the DEM of an area of
interest (from baseline-related phase components) and to detect surface
deformation phenomena. The sensitivity, however, is quite different.
Local topography can be estimated with an accuracy of a few meters,
while displacement fields can be detected with an accuracy of a few
millimetres (ESA Manual, 2007).

Limitations of conventional InSAR analysis, based on just two SAR
images, are due to atmospheric effects and phase decorrelation related
to variations of the phase reflectivity due to the acquisition geometry
or the nature and the locations of elementary scatterers within the
resolution cell. Moreover, as already stressed, phase values are only
known modulo-$2\pi$ and the proper number of phase cycles has to be
estimated (for each pixel) by means of a phase unwrapping algorithm.

### Selection of measurement points

Once all differential interferograms are ready, EGMS processing chains
identify a set of measurement points candidates (MPC). Proper
identification of high coherence scatterers is paramount in estimating
and compensating for the atmospheric disturbances. In fact, the better
the selection, the higher the probability of a reliable phase unwrapping
and an effective estimation of the atmospheric components.

For MPCs selection, there are two main categories of estimators:

- Amplitude-based algorithms.
- Phase-based algorithms.

#### Amplitude Data – Dispersion Index and Signal-To-Clutter Ratio

Estimators belonging to this class are based on the idea that points
exhibiting high and consistent amplitude values of their radar return in
time, do also show a good phase stability over the same period. In other
words, the stability of the radar cross section of the target is used as
a proxy for phase stability. The idea can be easily illustrated with a
graphical approach (Ferretti et al., 2001).

<div id="fig-19">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-fca4b3737a3f4ebeea92f11863150fe8.jpeg"
style="width:432pt"
data-fig-alt="Vector phase diagram and mathematical relation illustrating interferometric phase noise for radar signal processing in European Ground Motion Service (EGMS) applications. The diagram depicts a horizontal green vector representing signal amplitude A (signal), a blue vector representing the noisy phasor at angle $\phi$, and a red vector labeled n (noise) originating from the signal vector tip and terminating at the noisy phasor tip, enclosed by a red circular boundary. To the right, the mathematical relation states: If $SNR \gg 1 \rightarrow \sigma_\phi \sim \frac{\sigma_n}{\mu} = D_A$. The logic encodes that when the Signal-to-Noise Ratio (SNR) is much greater than 1, the phase standard deviation $\sigma_\phi$ is approximated by the noise standard deviation $\sigma_n$ divided by the mean amplitude $\mu$, which equals the amplitude dispersion index $D_A$."
alt="Vector phase diagram and mathematical relation illustrating interferometric phase noise for radar signal processing in European Ground Motion Service (EGMS) applications. The diagram depicts a horizontal green vector representing signal amplitude A (signal), a blue vector representing the noisy phasor at angle $\phi$, and a red vector labeled n (noise) originating from the signal vector tip and terminating at the noisy phasor tip, enclosed by a red circular boundary. To the right, the mathematical relation states: If $SNR \gg 1 \rightarrow \sigma_\phi \sim \frac{\sigma_n}{\mu} = D_A$. The logic encodes that when the Signal-to-Noise Ratio (SNR) is much greater than 1, the phase standard deviation $\sigma_\phi$ is approximated by the noise standard deviation $\sigma_n$ divided by the mean amplitude $\mu$, which equals the amplitude dispersion index $D_A$." />

Figure 19: Model behind the use of the amplitude dispersion index (DA)
as a proxy for phase stability.

</div>

Vector phase diagram and mathematical relation illustrating
interferometric phase noise for radar signal processing in European
Ground Motion Service (EGMS) applications. The diagram depicts a
horizontal green vector representing signal amplitude A (signal), a blue
vector representing the noisy phasor at angle $\phi$, and a red vector
labeled n (noise) originating from the signal vector tip and terminating
at the noisy phasor tip, enclosed by a red circular boundary. To the
right, the mathematical relation states: If
$SNR \gg 1 \rightarrow \sigma_\phi \sim \frac{\sigma_n}{\mu} = D_A$. The
logic encodes that when the Signal-to-Noise Ratio (SNR) is much greater
than 1, the phase standard deviation $\sigma_\phi$ is approximated by
the noise standard deviation $\sigma_n$ divided by the mean amplitude
$\mu$, which equals the amplitude dispersion index $D_A$.

If the power of the complex circular Gaussian noise affecting the radar
signal is much lower than the power of the signal, we do not expect
strong variations of the signal phase. Introducing the temporal
coherence $\gamma_t$, we can write (again, for additive circular
Gaussian noise affecting the data):

$$\gamma_t \triangleq \frac{1}{N} \sum_{j=1}^{N} e^{i\varphi_j} \implies E[\gamma_t] = e^{-\frac{\sigma_\varphi^2}{2}} \implies E[\gamma_t] \approx e^{-\frac{1}{2}\left(\frac{\sigma_A}{\mu_A}\right)^2} = e^{-\frac{1}{2} D_A^2} \implies D_A = \sqrt{-2\log \gamma_t}$$

Therefore, low values of the amplitude dispersion index, that is the
ratio between the mean and the standard deviation of the amplitude
values of the SAR images, computed on a pixel-by-pixel basis (with no
spatial smoothing), can allow one to identify pointwise, coherent
scatterers within the SAR scene. Typically, more than 20 scenes should
be available to get reliable estimates of this index: this hypothesis is
always met in EGMS. The pixels with $D_A$ values lower than 0.25 are
considered good MPC.

A second methodology is based on the signal-to-clutter ratio (SCR). This
approach is based on the same signal model used for developing the
Dispersion Index method described above. This time the noise (clutter)
power is estimated from neighbouring pixels
(<a href="#fig-20" class="quarto-xref">Figure 20</a>). The original
approach was developed to check the phase stability of corner reflectors
(CEOS, 1993). Whenever a temporal series of SAR images is available over
the area, the figure of interest is the average value of the SCR in all
SAR data.

<div id="fig-20">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-cf2b0d3a6c2687b2ccdd231e0ce93742.jpeg"
data-fig-alt="Diagram illustrating the spatial sampling structure for calculating the Signal-to-Clutter Ratio ($SCR$) in Synthetic Aperture Radar (SAR) interferometry and European Ground Motion Service (EGMS) processing chains. The graphic displays a multi-layer grid representing stacked interferograms or amplitude images containing spatial pixels. The main components and mathematical logic are defined as follows: 1. $P_c$ represents the central candidate pixel being evaluated for high coherence and phase stability. 2. $P_i$ represents surrounding spatial or temporal sample pixels within a designated reference window. 3. The formula for the Signal-to-Clutter Ratio is: $$SCR = \frac{A^2(P_c)}{\frac{1}{N_P} \sum_{i \in Red} A^2(P_i)}$$ where $A^2(P_c)$ is the squared amplitude of the central candidate pixel, $N_P$ is the total number of pixels in the reference window subset ($Red$), and the denominator represents the average squared amplitude of the surrounding clutter pixels $P_i$ within that subset. 4. The spatial arrangement highlights the central pixel $P_c$ in green with cross-shaped sampling paths intersecting surrounding pixels $P_i$ across multiple temporal layers."
alt="Diagram illustrating the spatial sampling structure for calculating the Signal-to-Clutter Ratio ($SCR$) in Synthetic Aperture Radar (SAR) interferometry and European Ground Motion Service (EGMS) processing chains. The graphic displays a multi-layer grid representing stacked interferograms or amplitude images containing spatial pixels. The main components and mathematical logic are defined as follows: 1. $P_c$ represents the central candidate pixel being evaluated for high coherence and phase stability. 2. $P_i$ represents surrounding spatial or temporal sample pixels within a designated reference window. 3. The formula for the Signal-to-Clutter Ratio is: $$SCR = \frac{A^2(P_c)}{\frac{1}{N_P} \sum_{i \in Red} A^2(P_i)}$$ where $A^2(P_c)$ is the squared amplitude of the central candidate pixel, $N_P$ is the total number of pixels in the reference window subset ($Red$), and the denominator represents the average squared amplitude of the surrounding clutter pixels $P_i$ within that subset. 4. The spatial arrangement highlights the central pixel $P_c$ in green with cross-shaped sampling paths intersecting surrounding pixels $P_i$ across multiple temporal layers." />

Figure 20: Computation of the signal-to-clutter ratio (SCR).

</div>

Diagram illustrating the spatial sampling structure for calculating the
Signal-to-Clutter Ratio ($SCR$) in Synthetic Aperture Radar (SAR)
interferometry and European Ground Motion Service (EGMS) processing
chains. The graphic displays a multi-layer grid representing stacked
interferograms or amplitude images containing spatial pixels.

The main components and mathematical logic are defined as follows: 1.
$P_c$ represents the central candidate pixel being evaluated for high
coherence and phase stability. 2. $P_i$ represents surrounding spatial
or temporal sample pixels within a designated reference window. 3. The
formula for the Signal-to-Clutter Ratio is:
$$SCR = \frac{A^2(P_c)}{\frac{1}{N_P} \sum_{i \in Red} A^2(P_i)}$$ where
$A^2(P_c)$ is the squared amplitude of the central candidate pixel,
$N_P$ is the total number of pixels in the reference window subset
($Red$), and the denominator represents the average squared amplitude of
the surrounding clutter pixels $P_i$ within that subset. 4. The spatial
arrangement highlights the central pixel $P_c$ in green with
cross-shaped sampling paths intersecting surrounding pixels $P_i$ across
multiple temporal layers.

Since the signal model is the same as for the detection based on the
dispersion index (Adam et al. 2005, Ferretti et al., 2001):

$$\sigma_\phi \approx D_A = \frac{\sigma_A}{\mu_A} = \frac{1}{\sqrt{2 \cdot \text{SCR}}}$$

It should be noted that, while the dispersion index does not imply any
spatial averaging of the data, for the SCR method the presence of other
strong scatterers in the neighbourhood of the pixel under study can bias
the estimation. The detection, however, can be effective even for data
stacks of a few SAR images.

#### Phase-based estimators

The second family of algorithms for MPC selection is based on phase
values. The easiest approach is the computation of the spatial coherence
map of each differential interferogram, defined as:

<span id="eq-5">$$\hat{\gamma}_s(P) = \left| \frac{\sum_{P_i \in W} z_M(P_i) z_S^*(P_i)}{\sqrt{\sum_{P_i \in W} |z_M(P_i)|^2 \sum_{P_i \in W} |z_S(P_i)|^2}} \right| \qquad(5)$$</span>

where the summation is extended to a suitable 2D window $W$ centred on
pixel $P$. The footers $M$ and $S$ to the complex values $z$ represent
the pixels belonging to the ‘primary’ and the ‘secondary’ images
respectively.

Rather than computing the coherence maps of all possible interferograms
usually the analysis is limited to pairs of successive acquisitions (or
those characterized by low $B_n$ values, like in SBAS). Coherence maps
are then averaged and those pixels exceeding a certain threshold are
selected as MPC. The problem with
<a href="#eq-5" class="quarto-xref">Equation 5</a> is that the spatial
averaging does not allow one to operate on a pixel-by-pixel basis (i.e.,
single-look). It is therefore difficult to detect pointwise targets
surrounded by clutter. To improve the spatial resolution of the
estimation a different approach is implemented. Rather than working on
the average spatial coherence $\hat{\gamma}_s$, MPC are selected based
on the modulus of the temporal coherence:

<span id="eq-6">$$\gamma_t(P) = \left| \frac{1}{N} \sum_{i=0}^{N} e^{j\varphi_i(P)} \right| \qquad(6)$$</span>

where $P$ represents the single pixel that the evaluation is performed
upon, $N$ is the number of images, and $\varphi_i$ the different pixel
phase values in the images. Since the selection of MP must be carried
before the estimation and removal of atmospheric components, one can
check for the phase stability of pixel $P$ vs. the mean value of the
interferometric phase $\bar{\varphi}_i$, estimated over a suitable
(local) window centred on $P$, where atmospheric components should be
very similar:

<span id="eq-7">$$\hat{\gamma}_t(P) = \left| \frac{1}{N} \sum_{i=0}^{N} e^{j(\varphi_i(P) - \bar{\varphi}_i)} \right| \qquad(7)$$</span>

More advanced multi-interferogram techniques generate, for each pixel, a
coherence matrix containing all possible interferograms that can be
generated from the SAR data stack. The temporal coherence is then
estimated as a measure of consistency of the different phase variations
(Ferretti et al., 2011).

#### PS and DS

Persistent (pointwise) Scatterers (PS) are dominant ground targets (such
as man-made structures or bare rock) that maintain stable
electromagnetic backscattering over extended observation periods. Most
PS derive from built structures or rocky outcrops. Urban environments
provide for dense arrays of PS. Because of these characteristics, PS are
not found in more rural, vegetated environments. To help overcome this
limitation of InSAR, new algorithms were developed to exploit
‘Distributed Scatterers’ (DS).

Distributed Scatterers (DS): Many non-urban landcover types exhibit a
fairly good amount of phase coherence in some interferograms, but not
enough on a pixel-by-pixel basis to scatter sufficient signal back to
the radar sensor to reliably overcome the noise. By combining the radar
signal of pixels that are contiguous into one, larger ‘distributed
scatterer’, the SNR level can be improved, and the dispersion of the
phase values strongly reduced.

<div id="fig-21">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-8154039ffccd15b819b0361010a22e23.jpeg"
style="width:239pt"
data-fig-alt="Schematic grid diagram illustrating the spatial distribution and clustering of Persistent Scatterers (PS) and Distributed Scatterers (DS) used in Interferometric Synthetic Aperture Radar (InSAR) and European Ground Motion Service (EGMS) analyses. The grid consists of 9 rows and 10 columns of square cells. Individual cells are classified and colour-coded as follows: - Blue cells labelled &#39;PS&#39; represent Persistent Scatterers (single point targets with stable radar phase across time). Four isolated PS cells are located at coordinates (row 1, col 7), (row 3, col 6), (row 5, col 4), and (row 9, col 9). - Orange cells labelled &#39;DS&#39; represent a cluster of Distributed Scatterers (homogeneous radar targets requiring spatial averaging). A connected group of 6 orange DS cells occupies the top-left area across rows 1 and 2. - Green cells labelled &#39;DS&#39; represent a second distinct cluster of Distributed Scatterers. A connected group of 9 green DS cells occupies the lower-left area across rows 5 to 9. - Grey cells labelled &#39;DS&#39; represent a third large cluster of Distributed Scatterers. A connected group of 11 grey DS cells occupies the middle-to-lower-right area across rows 4 to 8. - Unfilled white cells represent non-selected pixels or background areas not classified as MPC (Measurement Point Candidates)."
alt="Schematic grid diagram illustrating the spatial distribution and clustering of Persistent Scatterers (PS) and Distributed Scatterers (DS) used in Interferometric Synthetic Aperture Radar (InSAR) and European Ground Motion Service (EGMS) analyses. The grid consists of 9 rows and 10 columns of square cells. Individual cells are classified and colour-coded as follows: - Blue cells labelled &#39;PS&#39; represent Persistent Scatterers (single point targets with stable radar phase across time). Four isolated PS cells are located at coordinates (row 1, col 7), (row 3, col 6), (row 5, col 4), and (row 9, col 9). - Orange cells labelled &#39;DS&#39; represent a cluster of Distributed Scatterers (homogeneous radar targets requiring spatial averaging). A connected group of 6 orange DS cells occupies the top-left area across rows 1 and 2. - Green cells labelled &#39;DS&#39; represent a second distinct cluster of Distributed Scatterers. A connected group of 9 green DS cells occupies the lower-left area across rows 5 to 9. - Grey cells labelled &#39;DS&#39; represent a third large cluster of Distributed Scatterers. A connected group of 11 grey DS cells occupies the middle-to-lower-right area across rows 4 to 8. - Unfilled white cells represent non-selected pixels or background areas not classified as MPC (Measurement Point Candidates)." />

Figure 21: PS (blue) and 3 families of DSs (orange, green, and grey).

</div>

Schematic grid diagram illustrating the spatial distribution and
clustering of Persistent Scatterers (PS) and Distributed Scatterers (DS)
used in Interferometric Synthetic Aperture Radar (InSAR) and European
Ground Motion Service (EGMS) analyses. The grid consists of 9 rows and
10 columns of square cells.

Individual cells are classified and colour-coded as follows: - Blue
cells labelled “PS” represent Persistent Scatterers (single point
targets with stable radar phase across time). Four isolated PS cells are
located at coordinates (row 1, col 7), (row 3, col 6), (row 5, col 4),
and (row 9, col 9). - Orange cells labelled “DS” represent a cluster of
Distributed Scatterers (homogeneous radar targets requiring spatial
averaging). A connected group of 6 orange DS cells occupies the top-left
area across rows 1 and 2. - Green cells labelled “DS” represent a second
distinct cluster of Distributed Scatterers. A connected group of 9 green
DS cells occupies the lower-left area across rows 5 to 9. - Grey cells
labelled “DS” represent a third large cluster of Distributed Scatterers.
A connected group of 11 grey DS cells occupies the middle-to-lower-right
area across rows 4 to 8. - Unfilled white cells represent non-selected
pixels or background areas not classified as MPC (Measurement Point
Candidates).

DS processing can be summarized by the following steps:

- Identification of the various DS families in the area of interest:
  Analyze and group together contiguous points showing the same
  statistical behavior (usually referred to as Statistically Homogeneous
  Pixels – SHP).
- Radar returns of all points in the same family are averaged.
- All points belonging to a DS are then processed as if they were a PS.

It should be noted that the signal associated with a DS is always a
combination of radar returns from many pixels exhibiting similar radar
returns. Therefore, while in PSI analyses there is no loss of spatial
resolution, whenever DS are considered, the final results refer to a
“patch of terrain” rather than a single resolution cell.

EGMS data and processing algorithms (with the exception of SqueeSAR®
which naturally deals with both families of scatterers) are based
primarily on PSI algorithms and InSAR techniques based on DS are
introduced only for complementing PS results in areas where the density
of pointwise scatterers does not meet the project’s requirements.

Measurement points belonging to the DS family are characterized by a
non-zero value of a processing parameter called “Effective Area”,
corresponding to a rough estimation - without considering the local
topography - of the extent of the DS in $\text{m}^2$ (usually
corresponding to \>20 pixels). For more information about DS the reader
should refer to (Ferretti et al., 2011).

#### Sidelobes

The sidelobes of the Impulse Response Function (IRF) of a SAR (Synthetic
Aperture Radar) system are artifacts or attenuated replicas of a point
target that appear in the SAR image adjacent to the target’s main
response (main lobe).

- **Impulse Response (IRF):** The IRF of a SAR system describes how the
  radar “sees” an ideal point object (an isolated and infinitesimally
  small reflector). In an ideal system, the IRF would be a narrow,
  well-defined peak, indicating the precise location of the target.
- **Main Lobe:** The main lobe is the central and most intense peak of
  the IRF. It represents the actual position and strongest response of
  the target.
- **Sidelobes:** Due to the physical limitations of the SAR antenna
  (finite size of the synthetic aperture) and signal processing
  techniques (such as weighting windows applied to data in the frequency
  domain to control sidelobes), the real IRF is not an ideal peak.
  Instead, it exhibits additional peaks of lower intensity extending
  laterally from the main lobe in both the range (distance from the
  sensor) and azimuth (sensor’s flight direction) directions. These
  peaks are the sidelobes.

<div id="fig-22">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-66937a8a22bbb33d63c90e4957311940.jpeg"
style="width:322pt"
data-fig-alt="Line chart showing the mathematical function absolute value of cardinal sine, denoted as /sinc x/, plotted on a Cartesian coordinate system. The vertical Y-axis represents the absolute amplitude value, intersecting the horizontal X-axis at the origin where the central peak reaches a maximum value of 1. The curve is symmetric around the central vertical axis (Y-axis), displaying a prominent central maximum peak at x = 0 with a value of 1, flanked by alternating positive and negative lobes whose absolute values decay symmetrically toward zero as the distance from the origin increases along the X-axis. The function touches the X-axis at regular intervals corresponding to the roots where sinc x equals zero."
alt="Line chart showing the mathematical function absolute value of cardinal sine, denoted as /sinc x/, plotted on a Cartesian coordinate system. The vertical Y-axis represents the absolute amplitude value, intersecting the horizontal X-axis at the origin where the central peak reaches a maximum value of 1. The curve is symmetric around the central vertical axis (Y-axis), displaying a prominent central maximum peak at x = 0 with a value of 1, flanked by alternating positive and negative lobes whose absolute values decay symmetrically toward zero as the distance from the origin increases along the X-axis. The function touches the X-axis at regular intervals corresponding to the roots where sinc x equals zero." />

Figure 22: IRF representation as a sinc function. Main lobe is centred
on the 0 direction, while secondary lobes are clearly visible at its
ends.

</div>

Line chart showing the mathematical function absolute value of cardinal
sine, denoted as \|sinc x\|, plotted on a Cartesian coordinate system.
The vertical Y-axis represents the absolute amplitude value,
intersecting the horizontal X-axis at the origin where the central peak
reaches a maximum value of 1. The curve is symmetric around the central
vertical axis (Y-axis), displaying a prominent central maximum peak at x
= 0 with a value of 1, flanked by alternating positive and negative
lobes whose absolute values decay symmetrically toward zero as the
distance from the origin increases along the X-axis. The function
touches the X-axis at regular intervals corresponding to the roots where
sinc x equals zero.

Why sidelobes are important:

- **Image Artifacts:** Sidelobes can create “ghosts” or false images of
  real targets. A very bright target can generate sidelobes strong
  enough to be interpreted as weaker targets nearby. This can lead to
  misinterpretations of the SAR image.
- **Masking of Weak Targets:** The sidelobes of bright targets can
  overlap and mask the main response of weaker targets located nearby,
  making their detection and analysis difficult.
- **Image Quality:** A high level of sidelobes is generally undesirable
  as it degrades the overall quality of the SAR image, reducing contrast
  and introducing ambiguity.
- **Resolution:** Techniques used to suppress sidelobes often involve a
  slight broadening of the main lobe, which can reduce the spatial
  resolution of the SAR image. There is therefore a trade-off between
  sidelobe suppression and maintaining high resolution.

<div id="fig-23">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-0f10c270a9fc037cefb7f46d76385d4b.jpeg"
style="width:219pt"
data-fig-alt="Two-part grayscale Interferometric Synthetic Aperture Radar (InSAR) amplitude image illustrating radar backscatter and sidelobe effects. The upper panel (b) displays a satellite radar intensity scene of a terrain area containing bright reflective targets, with a yellow rectangular bounding box highlighting a strong point-like reflector representing a Persistent Scatterer (PS). The lower panel shows a zoomed-in view of the radar response surrounding the highlighted target, displaying prominent orthogonal linear sidelobes intersecting at a central high-intensity pixel, characteristic of impulse response functions or strong point-target reflections in Synthetic Aperture Radar (SAR) imagery used within the European Ground Motion Service (EGMS)."
alt="Two-part grayscale Interferometric Synthetic Aperture Radar (InSAR) amplitude image illustrating radar backscatter and sidelobe effects. The upper panel (b) displays a satellite radar intensity scene of a terrain area containing bright reflective targets, with a yellow rectangular bounding box highlighting a strong point-like reflector representing a Persistent Scatterer (PS). The lower panel shows a zoomed-in view of the radar response surrounding the highlighted target, displaying prominent orthogonal linear sidelobes intersecting at a central high-intensity pixel, characteristic of impulse response functions or strong point-target reflections in Synthetic Aperture Radar (SAR) imagery used within the European Ground Motion Service (EGMS)." />

Figure 23: An example of strong target in a SAR image which shows
numerous side lobes both in range and in azimuth direction.

</div>

Two-part grayscale Interferometric Synthetic Aperture Radar (InSAR)
amplitude image illustrating radar backscatter and sidelobe effects. The
upper panel (b) displays a satellite radar intensity scene of a terrain
area containing bright reflective targets, with a yellow rectangular
bounding box highlighting a strong point-like reflector representing a
Persistent Scatterer (PS). The lower panel shows a zoomed-in view of the
radar response surrounding the highlighted target, displaying prominent
orthogonal linear sidelobes intersecting at a central high-intensity
pixel, characteristic of impulse response functions or strong
point-target reflections in Synthetic Aperture Radar (SAR) imagery used
within the European Ground Motion Service (EGMS).

<div id="fig-24">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-9ec98a1834612899a3e84aae743ac7e9.jpeg"
style="width:369pt"
data-fig-alt="Satellite imagery showing a high-resolution, gridded Interferometric Synthetic Aperture Radar (InSAR) scene composed of individual pixels or measurement points. The visual displays a multi-coloured raster grid with prominent linear features and field or infrastructure boundaries crisscrossing the terrain. The colour palette ranges from black and dark blue/green in low-backscatter or shadowed areas to bright cyan, yellow, and orange highlights representing high radar backscatter or coherence. Distinct vertical and diagonal patterns of bright pixels indicate radar returns from linear scatterers or persistent scatterers (PS) / distributed scatterers (DS) captured during European Ground Motion Service (EGMS) processing."
alt="Satellite imagery showing a high-resolution, gridded Interferometric Synthetic Aperture Radar (InSAR) scene composed of individual pixels or measurement points. The visual displays a multi-coloured raster grid with prominent linear features and field or infrastructure boundaries crisscrossing the terrain. The colour palette ranges from black and dark blue/green in low-backscatter or shadowed areas to bright cyan, yellow, and orange highlights representing high radar backscatter or coherence. Distinct vertical and diagonal patterns of bright pixels indicate radar returns from linear scatterers or persistent scatterers (PS) / distributed scatterers (DS) captured during European Ground Motion Service (EGMS) processing." />

Figure 24: The result of a target showing numerous sidelobes during a
DInSAR processing.

</div>

Satellite imagery showing a high-resolution, gridded Interferometric
Synthetic Aperture Radar (InSAR) scene composed of individual pixels or
measurement points. The visual displays a multi-coloured raster grid
with prominent linear features and field or infrastructure boundaries
crisscrossing the terrain. The colour palette ranges from black and dark
blue/green in low-backscatter or shadowed areas to bright cyan, yellow,
and orange highlights representing high radar backscatter or coherence.
Distinct vertical and diagonal patterns of bright pixels indicate radar
returns from linear scatterers or persistent scatterers (PS) /
distributed scatterers (DS) captured during European Ground Motion
Service (EGMS) processing.

#### Sidelobe reduction techniques

Since PS usually correspond to strong, dominant scatterers, any PSI
algorithm cannot overlook the potential impact of their radar response
on nearby pixels and the problem related to the impulse response
function (IRF) of the system. In fact, SAR signals are usually
oversampled both in range and azimuth and the contribution of a single
PS extends over more than one pixel. The IRF of the radar system must be
taken into account while running MPC selection algorithms. For this
reason, a cluster of pixels rather than just the pixel position
corresponding to the exact location of the target will be detected.

<div id="fig-25">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-eee7e1fb11837aaa350549e30327eab0.jpeg"
style="width:273pt"
data-fig-alt="Heatmap representing a 2D grid structure (approximately 13 by 13 cells) illustrating the Impulse Response Function (IRF) and associated sidelobes of a Synthetic Aperture Radar (SAR) system. The colour scale ranges from dark blue (low intensity/background) through light blue and green to yellow (highest intensity). The central cell contains a red triangle marking the main lobe peak with high-intensity yellow/green values concentrated in the central cross-shaped area. Additional smaller yellow triangles indicate attenuated secondary peaks or sidelobes radiating outwards along the principal horizontal and vertical axes at regular pixel intervals from the central target."
alt="Heatmap representing a 2D grid structure (approximately 13 by 13 cells) illustrating the Impulse Response Function (IRF) and associated sidelobes of a Synthetic Aperture Radar (SAR) system. The colour scale ranges from dark blue (low intensity/background) through light blue and green to yellow (highest intensity). The central cell contains a red triangle marking the main lobe peak with high-intensity yellow/green values concentrated in the central cross-shaped area. Additional smaller yellow triangles indicate attenuated secondary peaks or sidelobes radiating outwards along the principal horizontal and vertical axes at regular pixel intervals from the central target." />

Figure 25: The radar signature of a dominant scatterer resembles the
impulse response function of the system. Depending on the SCR value, one
single PS (the red triangle) can create many other measurement points
(orange triangles).

</div>

Heatmap representing a 2D grid structure (approximately 13 by 13 cells)
illustrating the Impulse Response Function (IRF) and associated
sidelobes of a Synthetic Aperture Radar (SAR) system. The colour scale
ranges from dark blue (low intensity/background) through light blue and
green to yellow (highest intensity). The central cell contains a red
triangle marking the main lobe peak with high-intensity yellow/green
values concentrated in the central cross-shaped area. Additional smaller
yellow triangles indicate attenuated secondary peaks or sidelobes
radiating outwards along the principal horizontal and vertical axes at
regular pixel intervals from the central target.

Different algorithms can be adopted to suppress these “replicas” of the
true PS (Perissin and Rocca, 2006; Iglesias and Mallorqui, 2013). The
tuning of their processing parameters is extremely challenging since,
working on real SAR images, ground truth is almost never available. The
possibility to work jointly on a long temporal series of SAR data,
however, increases the reliability of this kind of algorithms, strongly
reducing the presence of “false PS”, without losing the high density of
PS usually available in urban areas (Perissin and Rocca, 2006).

An important take away of this section is that the number of MP
identified by a processing chain for PSI analysis cannot be considered
the most important metric for evaluating its quality. A different tuning
of the sidelobe suppression algorithm (or simply the absence of it) can
dramatically change the density of MP, in particular over urban areas.

### Phase unwrapping

In the PS technique, differential interferograms are unwrapped on the
sparse grid of PS candidates (PSC) using a procedure that effectively
takes into account all available information (i.e., all available
images). Usually, a constant velocity model is applied on phase
variations between neighbouring pixels, where the impact of atmospheric
components is assumed to be very similar and so cancels out in the
difference. Therefore, the phase model can be written as follows:

$$\varphi_i(P) - \varphi_i(P_c) \approx \frac{4\pi}{\lambda} B_{t,i} \cdot v + C_{z,i} \cdot \varepsilon_z = \Delta \hat{\varphi}_i \qquad i = 1 \cdots N$$

Since phase values are wrapped, DEM error ($\varepsilon_z$) and the
displacement rate ($v$) are estimated by maximizing the temporal
coherence:

$$\max_{v,\varepsilon_z} \left| \frac{1}{N} \sum_{i=0}^{N} e^{j(\Delta \varphi_i - \Delta \hat{\varphi}_i)} \right|$$

Phase differences are then unwrapped taking advantage of the estimated
values of relative velocity and relative elevation of each pair of high
coherent scatterers (the MPC), for all arcs of a network connecting all
MPC.

<div id="fig-26">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-1023bac7eaefc1d98da4db58907604bf.png"
style="width:407pt"
data-fig-alt="Network graph diagram illustrating pairwise interferometric phase differences ($\Delta\varphi$) between five spatial nodes representing Persistent Scatterers (PS) in European Ground Motion Service (EGMS) or Interferometric Synthetic Aperture Radar (InSAR) processing. The graph consists of 5 circular nodes numbered 1, 2, 3, 4, and 5 connected by edges representing measured phase difference values between node pairs: Node 1 is connected to Node 2 ($\Delta\varphi_{12}$), Node 4 ($\Delta\varphi_{14}$), and Node 5 ($\Delta\varphi_{15}$). Node 2 is connected to Node 1 ($\Delta\varphi_{12}$), Node 3 ($\Delta\varphi_{23}$), and Node 4 ($\Delta\varphi_{24}$). Node 3 is connected to Node 2 ($\Delta\varphi_{23}$), Node 4 ($\Delta\varphi_{34}$), and Node 5 ($\Delta\varphi_{35}$). Node 4 is connected to Node 1 ($\Delta\varphi_{14}$), Node 2 ($\Delta\varphi_{24}$), Node 3 ($\Delta\varphi_{34}$), and Node 5 (edge present without explicit label). Node 5 is connected to Node 1 ($\Delta\varphi_{15}$), Node 3 ($\Delta\varphi_{35}$), and Node 4. The diagram encodes a fully connected or partially connected adjacency network used for phase unwrapping, network inversion, and error minimization in Persistent Scatterer Interferometry (PSI)."
alt="Network graph diagram illustrating pairwise interferometric phase differences ($\Delta\varphi$) between five spatial nodes representing Persistent Scatterers (PS) in European Ground Motion Service (EGMS) or Interferometric Synthetic Aperture Radar (InSAR) processing. The graph consists of 5 circular nodes numbered 1, 2, 3, 4, and 5 connected by edges representing measured phase difference values between node pairs: Node 1 is connected to Node 2 ($\Delta\varphi_{12}$), Node 4 ($\Delta\varphi_{14}$), and Node 5 ($\Delta\varphi_{15}$). Node 2 is connected to Node 1 ($\Delta\varphi_{12}$), Node 3 ($\Delta\varphi_{23}$), and Node 4 ($\Delta\varphi_{24}$). Node 3 is connected to Node 2 ($\Delta\varphi_{23}$), Node 4 ($\Delta\varphi_{34}$), and Node 5 ($\Delta\varphi_{35}$). Node 4 is connected to Node 1 ($\Delta\varphi_{14}$), Node 2 ($\Delta\varphi_{24}$), Node 3 ($\Delta\varphi_{34}$), and Node 5 (edge present without explicit label). Node 5 is connected to Node 1 ($\Delta\varphi_{15}$), Node 3 ($\Delta\varphi_{35}$), and Node 4. The diagram encodes a fully connected or partially connected adjacency network used for phase unwrapping, network inversion, and error minimization in Persistent Scatterer Interferometry (PSI)." />

Figure 26: A graph of MPC. Links represent phase differences between the
points. Each arc is weighted with temporal coherence.

</div>

Network graph diagram illustrating pairwise interferometric phase
differences ($\Delta\varphi$) between five spatial nodes representing
Persistent Scatterers (PS) in European Ground Motion Service (EGMS) or
Interferometric Synthetic Aperture Radar (InSAR) processing. The graph
consists of 5 circular nodes numbered 1, 2, 3, 4, and 5 connected by
edges representing measured phase difference values between node pairs:
Node 1 is connected to Node 2 ($\Delta\varphi_{12}$), Node 4
($\Delta\varphi_{14}$), and Node 5 ($\Delta\varphi_{15}$). Node 2 is
connected to Node 1 ($\Delta\varphi_{12}$), Node 3
($\Delta\varphi_{23}$), and Node 4 ($\Delta\varphi_{24}$). Node 3 is
connected to Node 2 ($\Delta\varphi_{23}$), Node 4
($\Delta\varphi_{34}$), and Node 5 ($\Delta\varphi_{35}$). Node 4 is
connected to Node 1 ($\Delta\varphi_{14}$), Node 2
($\Delta\varphi_{24}$), Node 3 ($\Delta\varphi_{34}$), and Node 5 (edge
present without explicit label). Node 5 is connected to Node 1
($\Delta\varphi_{15}$), Node 3 ($\Delta\varphi_{35}$), and Node 4. The
diagram encodes a fully connected or partially connected adjacency
network used for phase unwrapping, network inversion, and error
minimization in Persistent Scatterer Interferometry (PSI).

It should be noted that this approach can cope with non-uniform target
motion, as long as the non-linear component of the displacement does not
impact on the actual number of phase cycles to be added to the wrapped
phase values (<a href="#fig-27" class="quarto-xref">Figure 27</a>). In
other words: phase unwrapping procedures based on the linear model can
still allow one to correctly estimate the number of phase cycles for
some points affected by non-linear behaviour.

EGMS is based on a linear phase unwrapping approach.

<div id="fig-27">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-d4c11618e5d59eff7a513e5b4f659ba7.jpeg"
style="width:439pt"
data-fig-alt="Two-part line and scatter chart comparing interferometric phase ($\phi$) on the y-axis against time on the x-axis during Differential InSAR (DInSAR) processing. Each sub-chart (a) and (b) features a horizontal time axis, a vertical phase axis ($\phi$), light blue triangle markers outlining an upper and lower envelope or noise bound, a sequence of black triangles representing measurement points, and a dotted red trend line with a phase jump interval marked as $2\pi$. Sub-chart (a) displays a continuous linear phase trend over time with black triangle measurement points following a downward sloping red dotted regression line bound by light blue markers, indicating a steady velocity or uncorrected phase ramp. Sub-chart (b) displays a flattened phase trend where the black triangles level off after an initial drop, while a secondary set of red triangles and a corresponding red dotted trend line track an upper path separated by a $2\pi$ phase ambiguity interval from the main black scatter series. Both charts illustrate phase unwrapping challenges, impulse response function (IRF) effects, and sidelobe contamination in Persistent Scatterer Interferometry (PSI) and European Ground Motion Service (EGMS) data processing."
alt="Two-part line and scatter chart comparing interferometric phase ($\phi$) on the y-axis against time on the x-axis during Differential InSAR (DInSAR) processing. Each sub-chart (a) and (b) features a horizontal time axis, a vertical phase axis ($\phi$), light blue triangle markers outlining an upper and lower envelope or noise bound, a sequence of black triangles representing measurement points, and a dotted red trend line with a phase jump interval marked as $2\pi$. Sub-chart (a) displays a continuous linear phase trend over time with black triangle measurement points following a downward sloping red dotted regression line bound by light blue markers, indicating a steady velocity or uncorrected phase ramp. Sub-chart (b) displays a flattened phase trend where the black triangles level off after an initial drop, while a secondary set of red triangles and a corresponding red dotted trend line track an upper path separated by a $2\pi$ phase ambiguity interval from the main black scatter series. Both charts illustrate phase unwrapping challenges, impulse response function (IRF) effects, and sidelobe contamination in Persistent Scatterer Interferometry (PSI) and European Ground Motion Service (EGMS) data processing." />

Figure 27: Example showing a phase unwrapping procedure based on a
linear model for target motion. In (a) the true motion of the target
(black samples) in not perfectly linear, but phase unwrapping based on
the linear model can still provide the correct number of phase cycles,
while in (b) the model (dashed red line) leads to underestimation of
target motion and wrong estimation of phase cycles for several
interferograms (red samples).

</div>

Two-part line and scatter chart comparing interferometric phase ($\phi$)
on the y-axis against time on the x-axis during Differential InSAR
(DInSAR) processing. Each sub-chart (a) and (b) features a horizontal
time axis, a vertical phase axis ($\phi$), light blue triangle markers
outlining an upper and lower envelope or noise bound, a sequence of
black triangles representing measurement points, and a dotted red trend
line with a phase jump interval marked as $2\pi$. Sub-chart (a) displays
a continuous linear phase trend over time with black triangle
measurement points following a downward sloping red dotted regression
line bound by light blue markers, indicating a steady velocity or
uncorrected phase ramp. Sub-chart (b) displays a flattened phase trend
where the black triangles level off after an initial drop, while a
secondary set of red triangles and a corresponding red dotted trend line
track an upper path separated by a $2\pi$ phase ambiguity interval from
the main black scatter series. Both charts illustrate phase unwrapping
challenges, impulse response function (IRF) effects, and sidelobe
contamination in Persistent Scatterer Interferometry (PSI) and European
Ground Motion Service (EGMS) data processing.

Once the unwrapped values of the phase variations between nearby MPC
have been estimated, phase data are then integrated. Since the result of
the global optimization process at the core of any phase unwrapping
algorithm is restricted to be a set of integers, many of the procedures
used for matrix inversion or integration of local differences do not
provide the best results or they simply provide the wrong answer. In
fact, one should rely on algorithms based on integer programming, region
growing techniques, iterative $L_p$-norm optimization, graph theory or
network flow (Costantini, 1998; Chen, 2001; Ferretti et al., 2007).

In EGMS two families of algorithms are used to unwrap the
interferograms:

- Algorithms based on network flow (Costantini, 1998; Chen, 2001).
- Algorithms based on iterative $L_p$-norm optimizations (Ghiglia and
  Pritt, 1998).

Phase unwrapping represents the most computationally and conceptually
challenging step in InSAR processing. In fact, in general, if no a
priori constraints are applied to the phase values, phase unwrapping
represents an ill-posed inverse problem (Ferretti, 2007). Therefore an
infinite number of different solutions can be found, all honouring the
data (a solution is said to honour the data if its modulo-$2\pi$ version
is identical to the original interferogram).

It should be noted, however, that the joint use of many interferograms
can be extremely beneficial for estimating the correct number of phase
cycles in each of them. In fact, almost all phase unwrapping algorithms
assume that the true unwrapped phase field is “smooth” and varies
“slowly”. If only one interferogram is available, neighbouring phase
values are supposed to be within one-half cycle ($\pi$ radians) of one
another. The joint analysis based on an InSAR data-stack can allow one
to relax this hypothesis and correctly perform the phase unwrapping also
in areas affected by strong, local, phase variations, provided that the
model estimated from the images available can describe the phase
variations with an error always less than half a cycle.

### Atmospheric denoising and discrimination of displacement information

The propagation of the radar signal is affected by different phenomena
taking place both in the ionosphere and the troposphere, generating an
“extra-delay”. Consequently, the analysis of the phase values of SAR
interferogram must consider the Atmospheric Phase Screen (APS)
associated with every SAR acquisition.

<div id="fig-28">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-622f4c667660c4411b62583a114ed3ed.jpeg"
style="width:367pt"
data-fig-alt="The image contains two main panels labelled (a) and (b), displaying satellite-based radar data related to Interferometric Synthetic Aperture Radar (InSAR) processing for the European Ground Motion Service (EGMS). Panel (a) shows a greyscale radar interferogram with concentric fringe patterns indicating ground deformation, oriented with a North arrow. The top margin includes metadata text: &#39;01Aug05 - 02Apr06 Bn=+44 [m] T=+245 [d]&#39;. The axes represent spatial coordinates in metres: the X-axis is labelled &#39;East Direction - Step 125 [m]&#39; ranging from 50 to 350, and the Y-axis is labelled &#39;North Direction - Step 125 [m]&#39; ranging from 50 to 250. Panel (b) presents two side-by-side greyscale sub-panels representing radar image components: 1. &#39;Amplitude&#39;: A radar amplitude image showing surface features, with an orientation coordinate cross indicating North, and directional axes labelled &#39;azimuth&#39; (horizontal arrow pointing right) and &#39;range&#39; (vertical arrow pointing down). 2. &#39;Interferogram&#39;: A processed radar interferogram containing broad atmospheric or deformation fringes, marked with a horizontal scale bar indicating a distance of &#39;50 km&#39;."
alt="The image contains two main panels labelled (a) and (b), displaying satellite-based radar data related to Interferometric Synthetic Aperture Radar (InSAR) processing for the European Ground Motion Service (EGMS). Panel (a) shows a greyscale radar interferogram with concentric fringe patterns indicating ground deformation, oriented with a North arrow. The top margin includes metadata text: &#39;01Aug05 - 02Apr06 Bn=+44 [m] T=+245 [d]&#39;. The axes represent spatial coordinates in metres: the X-axis is labelled &#39;East Direction - Step 125 [m]&#39; ranging from 50 to 350, and the Y-axis is labelled &#39;North Direction - Step 125 [m]&#39; ranging from 50 to 250. Panel (b) presents two side-by-side greyscale sub-panels representing radar image components: 1. &#39;Amplitude&#39;: A radar amplitude image showing surface features, with an orientation coordinate cross indicating North, and directional axes labelled &#39;azimuth&#39; (horizontal arrow pointing right) and &#39;range&#39; (vertical arrow pointing down). 2. &#39;Interferogram&#39;: A processed radar interferogram containing broad atmospheric or deformation fringes, marked with a horizontal scale bar indicating a distance of &#39;50 km&#39;." />

Figure 28: (a) Example of propagation anomalies generated by atmospheric
stratification. The area of interest is the Etna volcano in Sicily.
Interferometric fringes resemble the contour lines of the volcano. (b)
Amplitude data and differential interferogram over the Po valley in
Italy. Fringes are generated by tropospheric effects.

</div>

The image contains two main panels labelled (a) and (b), displaying
satellite-based radar data related to Interferometric Synthetic Aperture
Radar (InSAR) processing for the European Ground Motion Service (EGMS).

Panel (a) shows a greyscale radar interferogram with concentric fringe
patterns indicating ground deformation, oriented with a North arrow. The
top margin includes metadata text: “01Aug05 - 02Apr06 Bn=+44 \[m\]
T=+245 \[d\]”. The axes represent spatial coordinates in metres: the
X-axis is labelled “East Direction - Step 125 \[m\]” ranging from 50 to
350, and the Y-axis is labelled “North Direction - Step 125 \[m\]”
ranging from 50 to 250.

Panel (b) presents two side-by-side greyscale sub-panels representing
radar image components: 1. “Amplitude”: A radar amplitude image showing
surface features, with an orientation coordinate cross indicating North,
and directional axes labelled “azimuth” (horizontal arrow pointing
right) and “range” (vertical arrow pointing down). 2. “Interferogram”: A
processed radar interferogram containing broad atmospheric or
deformation fringes, marked with a horizontal scale bar indicating a
distance of “50 km”.

The main contributions of the APS are the following (Adam, 2019;
Hanssen, 2001):

- **Ionospheric effects** - These effects can be quite important for low
  frequency radar sensors (operating at frequency lower than
  Sentinel-1), especially for regional mapping, but have a limited
  impact in InSAR analyses based on X-band or C-band sensors, at least
  at mid-latitudes. Variations of the free electron density usually give
  rise to phase artefacts well modelled by low-order polynomials (even
  over areas of thousands of square kilometres), which can be dealt with
  quite easily.
- **Atmospheric turbulence (wet delay)** - Variations in water vapor
  density can create measurable changes in signal propagation velocity,
  generating phase artefacts in multi-temporal SAR analyses
  (<a href="#fig-28" class="quarto-xref">Figure 28</a> (b)). The spatial
  correlation of this kind of phenomena can be described, in
  geostatistics, by a specific variogram (Wackernagel, 2003). The
  correlation length of turbulence phenomena can vary from 1 to 10 km
  but, in general, is much shorter than that associated with ionospheric
  effects.
- **Atmospheric stratification (dry delay)** - Apart from turbulence
  phenomena, vertical stratification of the atmosphere into layers of
  different propagation velocities (i.e., different indexes of
  refraction at different elevations) causes additional atmospheric
  delays in mountainous regions, strongly correlated to the local
  topography (<a href="#fig-28" class="quarto-xref">Figure 28</a> (a)).

In multi-interferogram techniques, once phase data are unwrapped, it is
possible to estimate and (partially) remove the atmospheric components
superimposed on each interferogram, taking advantage of their
statistical description, and considering a proper model to describe the
motion of the radar targets.

If no prior information is available, the motion of each MPC is modelled
(in time) as a low order polynomial plus a seasonal component. Both DEM
error and polynomial coefficients are then estimated for each PSC by
solving a linear system of equations:

$$\phi_i(P) - \phi_i(P_0) = C_{t0} + C_{t1} B_{ti} + \cdots + C_{tq} B_{ti}^q + S_s \sin(2\pi B_{ti}) + S_c \cos(2\pi B_{ti}) + C_{zi} \varepsilon_{zi} \qquad i = 1 \cdots N$$

where $q$ is the order of the polynomial, temporal baseline values are
expressed in years and $C_{t0}, \dots, S_c$ are coefficients to be
estimated. In EGMS, the availability of hundreds of Sentinel-1
acquisitions all over Europe makes it possible to avoid any major
problem with overfitting.

After solving the linear system above for each measurement point where
phase values have been unwrapped, phase residues with respect to the
model are interpolated and low-pass filtered in space and high-pass
filtered in time. Low-frequency components of the phase residues (in
time) can be related to unmodeled displacement components and should not
be considered as atmospheric effects.

This filtering procedure takes into account our knowledge about
atmospheric phase components: they are expected to be spatially
correlated, but uncorrelated in time. In fact, atmospheric conditions
change quickly with time; therefore, given the typical temporal baseline
of satellite InSAR measurements, propagation effects are considered
uncorrelated in time.

After filtering, estimated atmospheric components are interpolated on
the regular image grid, taking into account their variograms (spatial
correlation) and the local topography. In fact, based on the previous
discussion, considering both ionospheric and tropospheric effects, we
can model the extra path generated by atmospheric effects as follows
(Ferretti et al., 2005; Even et al., 2010):

$$d_\alpha(r, x) = \tau(r, x) + C_h h(r, x) + C_r r + C_x x + C_0$$

where $r$ and $x$ are the range and the azimuth coordinate, $\tau$ is
the component of the extra path length due to turbulence phenomena, $h$
is the elevation of pixel $P(r, x)$ and $C_h, C_r, C_x$ and $C_0$ are
four constants regressed from the data during the processing.

Key methodological considerations include:

- Since all interferograms have a common primary scene and the
  atmospheric phase screen (APS) of each interferogram is actually the
  difference between the APS of primary and that of the secondary image,
  the mean of all APS is an estimate of the APS of the primary image.
- The APS estimated by the PS approach is actually the sum of
  tropospheric effects (turbulence phenomena and atmospheric
  stratification effects), as well as ionospheric effects.
- An optimum filtering of the atmospheric components would be possible
  if we could characterize the spectrum (or the variogram) of the
  displacement field affecting the area of interest. This is rarely the
  case and that is the reason why APS estimation procedures focus on a
  simple model for the displacement signal and a statistical analysis of
  the atmospheric components.
- In WAP analyses, Inverse Distance Weighting – IDW (Zimmerman, 1999) is
  frequently adopted over kriging (Wackernagel, 2003) to reduce
  computational complexity without noticeably degrading the quality of
  atmospheric screen interpolation.

#### Numerical Weather Models

The procedure outlined above does not rely on any prior information.
Over the last decade, though, there has been a growing level of interest
in the use of Numerical Weather Models (NWM) for estimating the APS of
multi-temporal SAR data stacks. Since NWM data are usually characterized
by a spatial resolution of 3 km (or less) and a temporal sampling of 6
hours (Adam, 2019), the use of this information source can help remove
low wavenumber atmospheric components from SAR interferograms but have
limited impact on local effects caused by wet delay. Today, the best
results are obtained by computationally intensive algorithms, which run
hindcast procedures, taking into account wind speed and direction, as
well as all other meteorological parameters, and aim to estimate the APS
at the time of the acquisition in the best possible way. These
algorithms, however, are not always compatible with WAP analyses.

Since APS estimation from NWM will become in the future a product
associated with Sentinel-1 imagery, provided by ESA, EGMS may benefit
from this information source as soon as it will become available. It
should be pointed out, however, that for now, EGMS products are not
using NWM and are derived from a data-driven approach.

### Generation of displacement time series for each MP

Once the interferograms have been compensated for atmospheric
disturbances the algorithm proceeds with a pixel-by-pixel analysis. The
problem is to select all points where reliable displacement information
can be extracted from the available SAR scenes, correcting for spurious
phase components due to DEM errors.

A PS is then an image pixel where the dispersion of the phase values,
after estimation of its precise elevation, is low with respect to the
suitable displacement model. It should be noted that interferograms are
not unwrapped, since phase unwrapping is carried out on a sparse PS grid
only; therefore, phase unwrapping should be performed as well, in order
to generate the final results.

Since the introduction of the PS technique, different procedures have
been developed to identify PS or, in general, measurement points. The
interested reader can find a detailed analysis concerning the constant
velocity model and for signals exhibiting a seasonal behaviour in
Colesanti et al. 2003. In general, pixel $P$ is identified as PS
whenever its temporal coherence exceeds a certain threshold (Ferretti,
2001):

<span id="eq-8">$$\gamma_t(P) = \max_{\mathbf{p}} \left| \frac{1}{N} \sum_{i=1}^{N} e^{j\phi_{ci}(P)} e^{-j m_i(\mathbf{p})} \right| \qquad(8)$$</span>

where data ($\phi_{ci}$) are interferometric phases compensated for
atmospheric effects and model $m$ is described by a suitable parameter
vector ($\mathbf{p}$), including the precise scatterer elevation (or DEM
error). The threshold is set based on a Monte Carlo simulation, after
fixing a false alarm rate (typically lower than $10^{-5}$): in other
words, we want the probability of erroneously labelling a pixel
corresponding to pure noise as an “MP” to be less than a certain
threshold.

Lately there has been growing attention on non-parametric models, where
the only constraint on the time series of displacement data
corresponding to a measurement point is the temporal correlation of its
samples. With or without a parametric model, phase data must be
unwrapped, and, for all PS, their geographic coordinates are estimated
taking into account their SAR coordinates and the estimated precise
elevations.

It is important to remember that deformation phenomena with very rapid
evolution, may induce a problem of ambiguity in the measurement, which
can complicate the interpretation of EGMS results. In fact, on a single
isolated radar target, any InSAR technique not relying on prior
information about target motion only allows one to correctly measure
movements of less than $\lambda/4$ (about 14mm for Sentinel-1) between
two subsequent acquisitions: any movement exceeding $\lambda/4$ would be
“aliased”. At the extreme, if the target moves exactly half a wavelength
between two successive acquisitions, it would not be possible to detect
any change compared to the case of a stable target, since no change in
interferometric phase would be measured. That is the reason why it is of
utmost importance, in particular for areas where just a few isolated MP
are available, to run the InSAR analysis on more than one InSAR data
stack. In EGMS, for all areas of interest, all the available data stacks
are systematically processed.

#### More about the reference time and the reference point

As for many geodetic techniques (e.g., levelling, GNSS), InSAR
measurements are relative to a reference point in space (RP) - usually
referred to as $P_0$ - and a reference date in time (RT).

##### Temporal Reference

Once data have been unwrapped, it is easy to change the temporal
reference of the dataset from the primary scene used for the
interferometric analysis to the first available acquisition, or indeed,
to any “virtual” reference (setting a virtual temporal reference is only
a matter of adding an offset to a time series and has no effect on the
relative displacement over an interval).

<div id="fig-29">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-531d79b9217608097910f8191a8e535c.jpg"
data-fig-alt="Four scatter plots (labelled a, b, c, and d) showing displacement time series data over a 60-day period. Each chart plots Displacement [mm] on the Y-axis (ranging from -30 mm to 10 mm with 5 mm intervals) against Time [days] on the X-axis (ranging from 0 to 60 days with 10-day intervals). Blue scatter points represent individual measurement epochs, and a solid red line indicates the fitted linear trend of displacement over time. Chart (a) shows a starting displacement near 7 mm dropping to approximately -18 mm at day 59, with a specific measurement point highlighted by a green circle at day 15 near 0 mm. Chart (b) shows displacement decreasing from around 5 mm to -20 mm, with a green-circled point at day 0 near 0 mm. Chart (c) shows displacement starting near 3 mm and falling to approximately -23 mm, featuring a green-circled outlier point at day 21 near 0 mm. Chart (d) shows displacement starting near 0 mm and dropping to around -25 mm, with a linear trend indicating a continuous subsidence rate without any highlighted points."
alt="Four scatter plots (labelled a, b, c, and d) showing displacement time series data over a 60-day period. Each chart plots Displacement [mm] on the Y-axis (ranging from -30 mm to 10 mm with 5 mm intervals) against Time [days] on the X-axis (ranging from 0 to 60 days with 10-day intervals). Blue scatter points represent individual measurement epochs, and a solid red line indicates the fitted linear trend of displacement over time. Chart (a) shows a starting displacement near 7 mm dropping to approximately -18 mm at day 59, with a specific measurement point highlighted by a green circle at day 15 near 0 mm. Chart (b) shows displacement decreasing from around 5 mm to -20 mm, with a green-circled point at day 0 near 0 mm. Chart (c) shows displacement starting near 3 mm and falling to approximately -23 mm, featuring a green-circled outlier point at day 21 near 0 mm. Chart (d) shows displacement starting near 0 mm and dropping to around -25 mm, with a linear trend indicating a continuous subsidence rate without any highlighted points." />

Figure 29: Temporal reference point. (a) The time series is referred to
the primary image (circled in green). (b) The time series is referred to
the first image in the dataset (circled in green). (c) The time series
is referred to a particular noisy image (circled in green). (d) The time
series is referred to the origin of the fitted model (the red line).

</div>

Four scatter plots (labelled a, b, c, and d) showing displacement time
series data over a 60-day period. Each chart plots Displacement \[mm\]
on the Y-axis (ranging from -30 mm to 10 mm with 5 mm intervals) against
Time \[days\] on the X-axis (ranging from 0 to 60 days with 10-day
intervals). Blue scatter points represent individual measurement epochs,
and a solid red line indicates the fitted linear trend of displacement
over time. Chart (a) shows a starting displacement near 7 mm dropping to
approximately -18 mm at day 59, with a specific measurement point
highlighted by a green circle at day 15 near 0 mm. Chart (b) shows
displacement decreasing from around 5 mm to -20 mm, with a green-circled
point at day 0 near 0 mm. Chart (c) shows displacement starting near 3
mm and falling to approximately -23 mm, featuring a green-circled
outlier point at day 21 near 0 mm. Chart (d) shows displacement starting
near 0 mm and dropping to around -25 mm, with a linear trend indicating
a continuous subsidence rate without any highlighted points.

<a href="#fig-29" class="quarto-xref">Figure 29</a> shows a time series
where the temporal reference has been set to four different epochs. In
(a) the time series is referred to the time when the image used as the
primary was acquired. In (b) the very same time series is referred to
the first acquisition of the dataset. It should be noted that any
changes of the reference time do not affect the shape of the time
series, apart from a mere shift. Of course, the noise component
affecting the image acquired at the date used as reference create a
constant shift of the time series. This effect is highlighted in
<a href="#fig-29" class="quarto-xref">Figure 29</a> (c), in which the
time series is referenced to a noisy image.

In order to mitigate the possible impact of unfavorable selections of
the reference image and – more generally – to limit the impact of noise
components (or any atmospheric leakage) superimposed on the data, the
approach followed in EGMS is to refer all time series to the origin of a
regression model used for coherence estimation, as shown in
<a href="#fig-29" class="quarto-xref">Figure 29</a> (d) where the
regression model is linear.

In EGMS the model used to estimate the temporal coherence of the MP and
for computing the RMS error of each displacement time series is a third
order polynomial, plus a seasonal component:

$$d(t) = c_0 + c_1 t + c_2 t^2 + c_3 t^3 + A \cos(2\pi t + \varphi)$$

where the unit of time is 1 year.

After the regression, each time series is added a constant value so that
$d(t_0) = 0$, where $t_0$ is the acquisition time of the first sample of
the time series.

This approach allows one to limit the impact of noise components
superimposed on the reference scene. In fact, even if the model is not
the right one to describe the displacement of the point, this approach
would simply introduce a constant shift to the time series with no major
impact on the measurements.

##### Spatial Reference

Similarly to the construction of a “virtual temporal reference”, it is
possible to adopt a similar approach for overcoming the problems related
to the selection of a spatial reference point, $P_0$.

In fact, the radar benchmark used as local reference should be
characterized by high phase coherence values and very stable radar
return. Moreover, it should not be affected by any local displacement
phenomena, since its “signature” (i.e. motion) would impact on all
timeseries of the dataset.

To optimize the SNR, the reference point is usually selected as the
point exhibiting the lowest value of the amplitude dispersion index
($D_A$) among the PS available in the centre of the AOI. To check for a
possible displacement of the reference point, one can compute the
average of all timeseries in the dataset. In fact, whenever correlated
in time and non-negligible, this “common mode” is due to the motion of
the local benchmark. Usually, InSAR providers select the reference point
as the PS minimizing the “common mode” of the dataset.

In EGMS, however, a different approach was chosen, which follows the
rationale behind the selection of a virtual reference time described in
the previous section. In fact, rather than selecting a physical point
within the measurement points identified in the AOI, the estimated
“signature” of the reference point is simply subtracted from all
timeseries. In other words, displacement data are referred to their mean
value in the dataset, without requiring the selection of a single
physical benchmark point.

The adoption of a virtual reference point can strongly limit the impact
of both displacement and noise components affecting $P_0$ allowing the
generation of a set of timeseries which, on average, exhibit higher
values of the SNR.

<a href="#fig-30" class="quarto-xref">Figure 30</a> represents the look
and feel of the same data following a standard reference approach (a)
and the EGMS reference approach (b). Data in panel (b) shows higher SNR
level.

<div id="fig-30">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-4d81335a4a857b975fc100c011d13235.jpeg"
data-fig-alt="Two side-by-side geographic maps labelled (a) and (b), displaying spatial point data representing surface displacement or ground motion from the European Ground Motion Service (EGMS). Both maps overlay a coloured point scatter network onto a background reference map, covering the same geographic extent with road networks, urban areas, and water bodies visible underneath. Each map includes a horizontal colour scale bar in the bottom right corner ranging from negative values (red, −3 mm) through intermediate values (green) to positive values (blue, +3 mm), with units indicated as [mm]. Map (a) and map (b) illustrate how changing the temporal reference point (such as selecting a primary image versus the first image in the dataset) introduces a constant shift across the time series while preserving the underlying spatial distribution pattern of surface motion points."
alt="Two side-by-side geographic maps labelled (a) and (b), displaying spatial point data representing surface displacement or ground motion from the European Ground Motion Service (EGMS). Both maps overlay a coloured point scatter network onto a background reference map, covering the same geographic extent with road networks, urban areas, and water bodies visible underneath. Each map includes a horizontal colour scale bar in the bottom right corner ranging from negative values (red, −3 mm) through intermediate values (green) to positive values (blue, +3 mm), with units indicated as [mm]. Map (a) and map (b) illustrate how changing the temporal reference point (such as selecting a primary image versus the first image in the dataset) introduces a constant shift across the time series while preserving the underlying spatial distribution pattern of surface motion points." />

Figure 30: Look and feel of the same data (a) following a standard
reference approach and (b) the EGMS reference approach.

</div>

Two side-by-side geographic maps labelled (a) and (b), displaying
spatial point data representing surface displacement or ground motion
from the European Ground Motion Service (EGMS). Both maps overlay a
coloured point scatter network onto a background reference map, covering
the same geographic extent with road networks, urban areas, and water
bodies visible underneath. Each map includes a horizontal colour scale
bar in the bottom right corner ranging from negative values (red, −3 mm)
through intermediate values (green) to positive values (blue, +3 mm),
with units indicated as \[mm\]. Map (a) and map (b) illustrate how
changing the temporal reference point (such as selecting a primary image
versus the first image in the dataset) introduces a constant shift
across the time series while preserving the underlying spatial
distribution pattern of surface motion points.

It should be noted that the selection of a reference point is necessary
only for Basic (L2a) products. The Calibrated (L2b) and Ortho (L3)
products are anchored to the reference GNSS network, and hence the
reference point motion signature is almost completely compensated,
whatever its magnitude. Therefore, Calibrated and Ortho data are much
less affected by the motion of the reference point.

### Geocoding

Geocoding, in the context of SAR data processing, refers to the
transformation of image pixels from the inherent radar coordinate system
(slant range, azimuth time/Doppler) to a standard geographic coordinate
system (latitude, longitude, height) referenced to a specific map
projection and datum. The process assigns real-world coordinates to each
image pixel, enabling its integration with other geospatial information
like maps, optical imagery, or GIS layers.

The geolocation procedure applied to EGMS data involves the estimation
of the geographical coordinates of all MPs, that is, for all image
pixels exceeding the threshold set on temporal coherence. Basically, all
geocoding algorithms for estimating the 3d location of radar targets use
the same set of equations reported in Ferretti et al., 2007 – Section
3.4. The input data of this processing step are the following:

- Orbital data of the primary image.
- Range and azimuth coordinates of each MP.
- Elevation of each MP (including the height correction estimated during
  the analysis).
- \[Optional\]: PS range and azimuth sub-pixel position.
- \[Optional\]: prior information about the location of a radar target
  visible in the SAR image.

While the output for the procedures used in EGMS are:

- Geographic coordinates of each MP.
- Easting, Northing and Height using any projection.
- Ellipsoidal and orthometric height of each MP.

#### Range-Doppler

The Range-Doppler (RD) method provides the fundamental mathematical
framework for relating SAR image coordinates (range, azimuth
time/Doppler) to geographic coordinates (latitude, longitude, height or
X, Y, Z in an Earth-centred system). It is a rigorous physical model
based on the precise geometry of SAR image formation. The core idea is
that the location of a target on the Earth’s surface is uniquely
determined by the intersection of three surfaces defined by the radar
measurements and the sensor’s position, which can be achieved by the
simultaneous solution of the following three equations:

1.  **Range equation:** Defined by the measured slant range ($R$) from
    the known sensor position. The target must lie on the surface of a
    sphere centred at the sensor with radius $R$.
2.  **Doppler equation:** Defined by the measured Doppler centroid
    frequency. All points yielding the same Doppler frequency relative
    to the sensor’s velocity lie on the surface of a cone with its axis
    aligned with the velocity vector. For zero-Doppler processing, this
    simplifies to a plane perpendicular to the relative velocity vector.
3.  **Earth model equation:** Defined by a mathematical model of the
    Earth’s shape, typically a reference ellipsoid (like WGS84),
    augmented by the terrain height ($h$) obtained from a Digital
    Elevation Model (DEM), and possibly corrected with the height
    estimated in the analysis.

#### Inaccuracies

The geometric accuracy of the final geocoded Sentinel-1 product is
influenced by several factors, ranging from the precision of input data,
passing through the inherent characteristics of the SAR imaging
geometry, to the processing choices.

Main defects can be grouped in two main classes:

1.  Common shifts to many MPs, usually introduced by not optimally
    compensated atmospheric phase screen.
2.  Individual errors for each MP depending on the uncertainty of the
    elevation of the target, as well as the spatial resolution of the
    sensor.

- **Digital Elevation Model (DEM) Quality:** The DEM is a fundamental
  input to the process, providing the crucial terrain height information
  needed to solve the Earth model equation and correct for topographic
  distortions. DEM inaccuracies are identified as the major source of
  geocoding inaccuracies. Errors or inaccuracies in the DEM directly
  translate into errors in the East-West positioning of geocoded MPs.
  The propagation of vertical DEM errors into horizontal geocoding
  errors is strongly dependent on the local radar incidence angle,
  following the relationship:

$$\Delta p \approx \frac{\Delta h}{\tan \theta_{inc}}$$

The relationship shows that the same vertical DEM error causes a larger
horizontal positioning error at steeper incidence angles, typically in
the near range of the swath, compared to shallower incidence angles in
the far range.

<div id="fig-31">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-4220efde315c2fec40379eac506e2d55.png"
style="width:356pt"
data-fig-alt="Line chart showing Geocoding Error [m] against Digital Elevation Model (DEM) Uncertainty [m] for three different elevation angle series. Y-axis ranges from 0 to 30 metres in increments of 5 metres. X-axis ranges from 1 to 10 metres in increments of 1 metre. Legend displays three series: orange line (20), green line (30), and blue line (40). All three series show a linear, positive relationship where geocoding error increases proportionally as DEM uncertainty increases from 1 m to 10 m. At a DEM uncertainty of 1 m, the geocoding errors are approximately 2.8 m for the orange series (20), 1.7 m for the green series (30), and 1.2 m for the blue series (40). At a DEM uncertainty of 10 m, the geocoding errors increase to approximately 27.4 m for the orange series (20), 17.3 m for the green series (30), and 11.9 m for the blue series (40). The orange series representing angle 20 exhibits the steepest slope and highest geocoding error across all uncertainty values, while the blue series representing angle 40 shows the lowest geocoding error."
alt="Line chart showing Geocoding Error [m] against Digital Elevation Model (DEM) Uncertainty [m] for three different elevation angle series. Y-axis ranges from 0 to 30 metres in increments of 5 metres. X-axis ranges from 1 to 10 metres in increments of 1 metre. Legend displays three series: orange line (20), green line (30), and blue line (40). All three series show a linear, positive relationship where geocoding error increases proportionally as DEM uncertainty increases from 1 m to 10 m. At a DEM uncertainty of 1 m, the geocoding errors are approximately 2.8 m for the orange series (20), 1.7 m for the green series (30), and 1.2 m for the blue series (40). At a DEM uncertainty of 10 m, the geocoding errors increase to approximately 27.4 m for the orange series (20), 17.3 m for the green series (30), and 11.9 m for the blue series (40). The orange series representing angle 20 exhibits the steepest slope and highest geocoding error across all uncertainty values, while the blue series representing angle 40 shows the lowest geocoding error." />

Figure 31: The propagation of vertical DEM errors into horizontal
geocoding errors as a function of the DEM uncertainty, for different
incidence angles.

</div>

Line chart showing Geocoding Error \[m\] against Digital Elevation Model
(DEM) Uncertainty \[m\] for three different elevation angle series.
Y-axis ranges from 0 to 30 metres in increments of 5 metres. X-axis
ranges from 1 to 10 metres in increments of 1 metre. Legend displays
three series: orange line (20), green line (30), and blue line (40). All
three series show a linear, positive relationship where geocoding error
increases proportionally as DEM uncertainty increases from 1 m to 10 m.
At a DEM uncertainty of 1 m, the geocoding errors are approximately 2.8
m for the orange series (20), 1.7 m for the green series (30), and 1.2 m
for the blue series (40). At a DEM uncertainty of 10 m, the geocoding
errors increase to approximately 27.4 m for the orange series (20), 17.3
m for the green series (30), and 11.9 m for the blue series (40). The
orange series representing angle 20 exhibits the steepest slope and
highest geocoding error across all uncertainty values, while the blue
series representing angle 40 shows the lowest geocoding error.

The absolute vertical accuracy of the elevation values is the primary
determinant of the DEM’s contribution to geocoding error.

- **Orbit Accuracy:** The accuracy of the satellite’s position and
  velocity vectors, provided by the orbit files, is a critical factor.
  Errors in these state vectors propagate directly through the
  Range-Doppler equations used for geocoding, resulting in systematic
  shifts or distortions in the calculated ground coordinates of the
  pixels, which can be accountable for meter-level inaccuracies.
  Sentinel-1 benefits from high-quality orbit determination provided by
  the Copernicus Precise Orbit Determination (POD) service.
- **Geometric Distortions:** The nature of SAR leads to geometric
  distortions in the resulting imagery, particularly in areas with
  significant terrain relief. These distortions are not errors in the
  sensor measurement itself, but rather geometric effects that have
  profound impacts on geocoding accuracy:
  - *Foreshortening:* Slopes tilted towards the radar sensor appear
    compressed in the slant range dimension of the image compared to
    their actual extent on the ground.
  - *Layover:* Extremely steep slopes facing the radar can cause points
    at higher elevations to be mapped to the same or even nearer slant
    range than points at lower elevations, resulting in a reversal of
    the terrain features in the image.
- **Atmospheric Propagation Delays:** As the SAR signal travels through
  the Earth’s atmosphere, its propagation speed and path are altered by
  the troposphere (the lower, neutral part) and the ionosphere (the
  upper, ionized part). These atmospheric effects cause delays and
  shifts that can impact SAR measurements, even if they are generally
  considered a secondary error source compared to DEM and orbit errors
  for many applications.

It should be noted that while state vector accuracy is extremely high
for Sentinel-1 platforms (Small, 2019) and systematic errors can usually
be kept below 2-3 m, random errors dependent on the specific MP are
usually between +/- 8 m horizontally. For instance, in specific areas,
the accuracy of the geolocation of EGMS data is below 7m.

For strong, dominant, scatterers, it is possible to apply specific
algorithms to estimate the sub-pixel location of the scatterer within
the resolution cell (Eineder, 2010). These procedures, however, being
computationally intensive, are not applied in EGMS.

## Source data

### Input data

The Sentinel-1 mission provides the fundamental SAR data that underpins
EGMS. However, to make the Basic EGMS interferometric products, other,
ancillary data are also needed. This section describes the data required
to make the Basic product from which the other two EGMS products are
derived.

#### Copernicus Sentinel-1 Mission

The Sentinel-1 satellites each carry a Synthetic Aperture Radar
operating at C-band, i.e., a wavelength of around 5.5 cm (5.405 GHz). In
the Interferometric Wide (IW) swath mode, which is the main acquisition
mode over land on which EGMS is based, data is acquired at a spatial
resolution of 20 m in azimuth and 5 m in range (single look). IW mode
acquires three sub-swaths per image, with each sub-swath composed of a
series of 9 bursts stacked in the azimuth direction. Each burst is
approximately 80 Km (range) per 20 Km (azimuth), resulting in an overall
250 Km by 180 km image.

<div id="fig-32">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-793b26bdd69315607c5085e114b0ca2e.jpeg"
style="width:385pt" />

Figure 32: Sentinel-1, IW acquisition mode. Each image is composed of 3
main swaths, each one being a collection of 9 bursts.[^1]

</div>

Given the satellite-earth relative motion, each image belongs to a
specific relative orbit, that the satellites repeat every 6 days.

<div id="fig-33">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-ff291ebc6760fc3217499f796756ba6e.jpeg"
style="width:205pt"
data-fig-alt="A 3D rendering of the Earth against a black space background, illustrating satellite orbital swaths and revisit coverage. The globe is shown centred over Africa and Europe, overlaid with multiple overlapping grey and white vertical swath tracks representing synthetic aperture radar passes from the Sentinel-1 satellite. Two Sentinel-1 satellite models are visible in orbit above and below the globe, emitting green sensor beams toward the Earth&#39;s surface. In the bottom right corner, a rectangular legend overlay labelled &#39;Full coverage in days:&#39; displays a progress bar spanning from 0 to 6 days, with a green bar filled up to approximately 1.5 days alongside a &#39;sentinel-1&#39; logo."
alt="A 3D rendering of the Earth against a black space background, illustrating satellite orbital swaths and revisit coverage. The globe is shown centred over Africa and Europe, overlaid with multiple overlapping grey and white vertical swath tracks representing synthetic aperture radar passes from the Sentinel-1 satellite. Two Sentinel-1 satellite models are visible in orbit above and below the globe, emitting green sensor beams toward the Earth&#39;s surface. In the bottom right corner, a rectangular legend overlay labelled &#39;Full coverage in days:&#39; displays a progress bar spanning from 0 to 6 days, with a green bar filled up to approximately 1.5 days alongside a &#39;sentinel-1&#39; logo." />

Figure 33: Sentinel-1 constellation acquisition by relative orbit.
https://sentiwiki.copernicus.eu/web/s1-mission

</div>

A 3D rendering of the Earth against a black space background,
illustrating satellite orbital swaths and revisit coverage. The globe is
shown centred over Africa and Europe, overlaid with multiple overlapping
grey and white vertical swath tracks representing synthetic aperture
radar passes from the Sentinel-1 satellite. Two Sentinel-1 satellite
models are visible in orbit above and below the globe, emitting green
sensor beams toward the Earth’s surface. In the bottom right corner, a
rectangular legend overlay labelled “Full coverage in days:” displays a
progress bar spanning from 0 to 6 days, with a green bar filled up to
approximately 1.5 days alongside a “sentinel-1” logo.

Different levels of Sentinel-1 image data are available to the public:

- **Level-0 (RAW):** Intended only for very specific users as the data
  package contains the flow of information as obtained from the sensor,
  compressed, and without any post-processing. Users need to perform the
  same processing applied by the Payload Data Ground Segment (PDGS).
  [See here for further
  information](https://sentiwiki.copernicus.eu/web/s1-products#S1-Products-Level-0-Products).
- **Level-1 (Single Look Complex):** Main input to EGMS (and most other
  InSAR) processing chains. Level-1 products are obtained by application
  of algorithms and calibration data to Level-0 products. [See here for
  further
  information](https://sentiwiki.copernicus.eu/web/s1-processing#S1-Processing-L1-Algorithms).
- **Level-2 (GRD):** Comprises geo-located geophysical products derived
  from Level-1. [See here for further
  information](https://sentiwiki.copernicus.eu/web/s1-processing#S1-Processing-L2-Algorithms).

For EGMS just Level-1 SLC products are considered.

An intentional swath overlap between adjacent satellite tracks is built
into the acquisition geometry to guarantee seamless continental
coverage. These image overlaps can be useful in InSAR processing for a)
inter-track validation of detected movements and b) to increase
measurement point density as two different look angles are utilised.

#### Satellite state vectors

Because of the geometrically controlled characteristics of InSAR,
Sentinel-1 requires stringent orbit control. Satellite positioning along
the orbital path must be accurate with strict pointing and timing
synchronisation between interferometric pairs. Orbit positioning is
defined using an Earth-relative ‘tube’ with a radius of 50 m (RMS). The
satellites are kept within this tube for most of their lifetime.

<div id="fig-34">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-90b55c755600582aadeca6cd5166b16a.jpeg"
style="width:237pt"
data-fig-alt="Diagram illustrating the orbital acquisition geometry of the Copernicus Sentinel-1 satellite constellation, showing satellite positions along a relative orbit tube. The schematic depicts two satellite positions: one at reference time T and another at time T + 12·M Days along a curved orbital tube representing the spaceborne orbit. Key geometric parameters shown include: the temporal baseline in days (T + 12·M Days), spatial baseline components including perpendicular baseline ($d_{n}$), parallel baseline ($l_{n}$), and total slant range separation ($s_{n}$). The satellites are depicted with solar panels and sensor bodies operating along repeat relative orbits, which form the basis for Interferometric Wide swath mode data acquisition used in the European Ground Motion Service (EGMS)."
alt="Diagram illustrating the orbital acquisition geometry of the Copernicus Sentinel-1 satellite constellation, showing satellite positions along a relative orbit tube. The schematic depicts two satellite positions: one at reference time T and another at time T + 12·M Days along a curved orbital tube representing the spaceborne orbit. Key geometric parameters shown include: the temporal baseline in days (T + 12·M Days), spatial baseline components including perpendicular baseline ($d_{n}$), parallel baseline ($l_{n}$), and total slant range separation ($s_{n}$). The satellites are depicted with solar panels and sensor bodies operating along repeat relative orbits, which form the basis for Interferometric Wide swath mode data acquisition used in the European Ground Motion Service (EGMS)." />

Figure 34: Representation of Sentinel-1 orbital tube.

</div>

Diagram illustrating the orbital acquisition geometry of the Copernicus
Sentinel-1 satellite constellation, showing satellite positions along a
relative orbit tube. The schematic depicts two satellite positions: one
at reference time T and another at time T + 12·M Days along a curved
orbital tube representing the spaceborne orbit. Key geometric parameters
shown include: the temporal baseline in days (T + 12·M Days), spatial
baseline components including perpendicular baseline ($d_{n}$), parallel
baseline ($l_{n}$), and total slant range separation ($s_{n}$). The
satellites are depicted with solar panels and sensor bodies operating
along repeat relative orbits, which form the basis for Interferometric
Wide swath mode data acquisition used in the European Ground Motion
Service (EGMS).

Some nominal characteristics of Sentinel-1’s orbit follow in the table
below:

<div class="tbl-caption">

Table 1 Sentinel-1 orbit characteristics

</div>

| Altitude | Inclination | Period | Cycle | Tube deviation (90%) | Local time at ascending node |
|----|----|----|----|----|----|
| 693 km | 98.18 deg | 98.6 min. | 12 days | ±100 m | 18:00 hours |

##### Precise orbit determination

Knowledge of satellite positioning is required for InSAR processing, and
files relating to precise orbital data for the Sentinel-1 constellation
can be downloaded from the Sentinel Precise Orbit Determination (POD)
Service in two main formats:

- **Restituted orbit:** The position accuracy is 10 cm 2D 1-$\sigma$
  RMS, 2D referring to the along- and across-track directions. The file
  is generated within 45 min with a goal of 30 min from the reception of
  the necessary GNSS data and covers one satellite orbit (plus a small
  extension).
- **Precise orbit:** The position accuracy is 5 cm 3D 1-$\sigma$ RMS.
  The file is made available 20 days after GNSS data acquisition and
  covers 26 hours, one GPS day plus one hour before the start and after
  the end of the day.

#### DEM

In EGMS, the Copernicus European DEM (COP DEM GLO-30)[^2] is used for
this purpose. This product is available in Geotiff 32-bit format as a
continuous dataset divided into 1000 x 1000 km tiles at 25 m
post-spacing with a vertical accuracy of ±7 m RMSE.

Against intuition, a relatively coarse DEM can be used to synthesise an
interferogram from which millimetric change can be derived. As mentioned
above, the orbital positioning of Sentinel-1 is tightly controlled, and
consequently the normal baseline between interferometric pairs almost
never varies beyond 150 m. For this reason, the impact of possible DEM
errors is always well below one phase cycle in any differential
interferogram.

#### Data for the identification of snow-covered images

InSAR relies on targets remaining coherent between satellite image
acquisitions. Any significant change in the spectral characteristics of
a target will reduce coherence to an extent that no reliable measurement
can be made. Snow-cover can compromise the quality of InSAR results in
C-band radar (~5.5 cm wavelength). A proportion of EGMS coverage lies in
mountainous and northern regions where snow-cover can be significant
either seasonally or quasi-permanently, e.g. the Alps, parts of
Scandinavia, etc. To maintain measurement reliability in alpine and
high-latitude regions, prior information—such as the Copernicus Snow
Cover Extent (SCE) product—is used to identify and filter out
snow-affected acquisitions.

The SCE product has been made primarily for meteorological, flood-hazard
and climate-change purposes. However, it provides a useful database by
which Sentinel-1 acquisitions can be assessed for inclusion in InSAR
processing. SCE is mapped daily in near-real time over continental
Europe at a resolution of 500 x 500 m. Data is based on optical
satellite acquisitions from Calibrated (L2b) radiances collected by
NASA’s Terra MODIS (Moderate Resolution Imaging Spectrometer) mission.
More information on the SCE product can be found on the Copernicus Land
Monitoring Service website[^3].

#### CORINE land cover maps

CORINE is a program run by the EEA that provides European maps of
land-cover. Following four previous surveys in 1990, 2000, 2006 and
2012, the fifth and most recent CORINE Land Cover (CLC) inventory was
made in 2018. CLC data is collected by optical satellites and provides
information on the biophysical characteristics of the Earth’s surface in
44 classes at a resolution of 25 Ha. Despite limitations in spatial
resolution, CLC has become the primary spatial data source on land cover
at European level. It is widely used for indicator development,
environmental modelling and land cover/land use change analysis.

In EGMS, the different land-cover classes presented by the CORINE
database are used to check and compare for consistency the InSAR
measurement point densities resulting from the different processing
chains of the four different InSAR Processing Entities (IPE) over
differing land cover types. For example, urbanized classes yield higher
measurement point densities than rural areas, but the relative densities
across the four IPE processing chains must remain consistent (see
<a href="#fig-35" class="quarto-xref">Figure 35</a> below).

<div id="fig-35">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-31dd356ad177d674e2a00d5967330f2d.jpeg"
style="width:432pt"
data-fig-alt="Two side-by-side charts illustrating CORINE Land Cover (CLC) classes in Europe. The left chart is a line-based histogram showing CORINE landcover class distribution in Europe, with the X-axis representing CLC class (0 to 40) and the Y-axis representing percentage of area (% of area) ranging from 0.00 to 25.00%. The highest peak occurs at CLC class 12 with approximately 21.3% of the area, and a secondary prominent peak occurs at CLC class 24 with approximately 14.3% of the area. The right chart is a scatter plot showing Persistent Scatterer (PS) density in PS/km² (Y-axis, logarithmic scale from 100 to 10000) against CLC class (X-axis, 0 to 40). Annotated clusters circled in blue indicate the following land cover types and their PS/km² density ranges: Continuous urban fabric (around class 1, values near 10000 PS/km²); Discontinuous urban fabric and other anthropogenic classes (classes 2 to 9, values ranging from approximately 200 to 10000 PS/km²); Agriculture (classes 11 to 20, values ranging from approximately 50 to 3000 PS/km²); Forest and grasslands (classes 21 to 29, values ranging from approximately 50 to 3000 PS/km²); Bare soils and bedrock (classes 30 to 33, values ranging from approximately 100 to 5000 PS/km²); Wetlands (classes 34 to 38, values ranging from approximately 50 to 2000 PS/km²); and Water bodies (classes 39 to 44, values ranging from approximately 50 to 1000 PS/km²)."
alt="Two side-by-side charts illustrating CORINE Land Cover (CLC) classes in Europe. The left chart is a line-based histogram showing CORINE landcover class distribution in Europe, with the X-axis representing CLC class (0 to 40) and the Y-axis representing percentage of area (% of area) ranging from 0.00 to 25.00%. The highest peak occurs at CLC class 12 with approximately 21.3% of the area, and a secondary prominent peak occurs at CLC class 24 with approximately 14.3% of the area. The right chart is a scatter plot showing Persistent Scatterer (PS) density in PS/km² (Y-axis, logarithmic scale from 100 to 10000) against CLC class (X-axis, 0 to 40). Annotated clusters circled in blue indicate the following land cover types and their PS/km² density ranges: Continuous urban fabric (around class 1, values near 10000 PS/km²); Discontinuous urban fabric and other anthropogenic classes (classes 2 to 9, values ranging from approximately 200 to 10000 PS/km²); Agriculture (classes 11 to 20, values ranging from approximately 50 to 3000 PS/km²); Forest and grasslands (classes 21 to 29, values ranging from approximately 50 to 3000 PS/km²); Bare soils and bedrock (classes 30 to 33, values ranging from approximately 100 to 5000 PS/km²); Wetlands (classes 34 to 38, values ranging from approximately 50 to 2000 PS/km²); and Water bodies (classes 39 to 44, values ranging from approximately 50 to 1000 PS/km²)." />

Figure 35: InSAR measurement point density vs CORINE landcover classes:
Left panel: Distribution of CORINE landcover classes for landmasses in
Europe. Right panel: Measurement point density vs CORINE landcover class
for a number of representative tracks for a temporal coherence threshold
of 0.7. Black dots: Norway, Red dots: Netherlands and Belgium, Magenta
dots: Poland and Denmark.

</div>

Two side-by-side charts illustrating CORINE Land Cover (CLC) classes in
Europe. The left chart is a line-based histogram showing CORINE
landcover class distribution in Europe, with the X-axis representing CLC
class (0 to 40) and the Y-axis representing percentage of area (% of
area) ranging from 0.00 to 25.00%. The highest peak occurs at CLC class
12 with approximately 21.3% of the area, and a secondary prominent peak
occurs at CLC class 24 with approximately 14.3% of the area.

The right chart is a scatter plot showing Persistent Scatterer (PS)
density in PS/km² (Y-axis, logarithmic scale from 100 to 10000) against
CLC class (X-axis, 0 to 40). Annotated clusters circled in blue indicate
the following land cover types and their PS/km² density ranges:
Continuous urban fabric (around class 1, values near 10000 PS/km²);
Discontinuous urban fabric and other anthropogenic classes (classes 2 to
9, values ranging from approximately 200 to 10000 PS/km²); Agriculture
(classes 11 to 20, values ranging from approximately 50 to 3000 PS/km²);
Forest and grasslands (classes 21 to 29, values ranging from
approximately 50 to 3000 PS/km²); Bare soils and bedrock (classes 30 to
33, values ranging from approximately 100 to 5000 PS/km²); Wetlands
(classes 34 to 38, values ranging from approximately 50 to 2000 PS/km²);
and Water bodies (classes 39 to 44, values ranging from approximately 50
to 1000 PS/km²).

For more information on the CORINE program and resulting land-cover
databases that are freely available, please visit the Copernicus Land
Monitoring Service website[^4].

#### Earthquake Catalogue

There are limits to the rates of motion that InSAR can reliably measure.
The limits are based on the wavelength of the radar signal and the
notion of phase ambiguity, i.e., InSAR can only measure the angular
phase shift between corresponding signals, and not the number of phase
cycles from target to sensor, i.e., the absolute signal path length. For
this reason, any rapid or abrupt movements of the Earth’s surface, such
as those caused by earthquakes, can cause discontinuities in InSAR
measurement. Knowledge as to the spatial and temporal characteristics of
such events is therefore useful for accurate InSAR mapping.

The availability of a catalogue of European earthquakes enables the
selection of appropriate processing strategies to account for the
anomalies associated with strong seismic events. In particular,
processing and quality-control parameters can be adapted in areas
affected by significant earthquakes to accommodate larger ground
displacements and stronger non-linear deformation patterns. In the areas
most severely affected by an earthquake, where buildings and
infrastructure may have collapsed, a reduction in the number of reliable
measurement points may occur due to the loss of temporal coherence. This
expected reduction in measurement density will be taken into account in
the internal quality-control procedures.

An example of earthquake catalogue is the one provided by the United
States Geological Survey (USGS)[^5]. To be useful, various threshold
parameters need to be set such as magnitude and depth beneath which a
quake may not have ruptured the surface or left any residual
displacement.

2 shows a listing of some of the earthquake events that have occurred
during the epochs chosen for processing covering February 2015 to
November 2025. A map of these events and sample table is shown in
<a href="#fig-36" class="quarto-xref">Figure 36</a>.

<div id="tbl-2">

Table 1

Table 2 Listing of the earthquake events reported by the United States
Geological Survey (USGS) earthquake catalogue (in magnitude order).
Threshold: M5.5

</div>

| Time | Depth \[km\] | Magnitude | Place |
|----|----|----|----|
| 2015-04-16T18:07:43.610Z | 20 | 6 | 26 km SSW of Fry, Greece |
| 2015-11-17T07:10:07.300Z | 11 | 6.5 | 19 km SSW of Lefkada, Greece |
| 2016-08-24T01:36:32.870Z | 4 | 6.2 | 5 km WNW of Accumoli, Italy |
| 2016-08-24T02:33:29.450Z | 3 | 5.6 | 5 km S of Castelsantangelo sul Nera, Italy |
| 2016-10-15T20:14:49.730Z | 22 | 5.5 | 7 km WSW of Asprangeloi, Greece |
| 2016-10-26T17:10:37.210Z | 6 | 5.5 | 2 km SSE of Preci, Italy |
| 2016-10-26T19:18:08.430Z | 10 | 6.1 | 2 km NNW of Visso, Italy |
| 2016-10-30T06:40:18.670Z | 8 | 6.6 | 5 km ESE of Preci, Italy |
| 2017-01-18T10:14:10.980Z | 7 | 5.7 | 5 km ESE of Cittareale, Italy |
| 2017-01-18T10:25:25.490Z | 10 | 5.6 | 4 km SE of Cittareale, Italy |
| 2017-06-12T12:28:39.150Z | 12 | 6.3 | 5 km S of Plomari, Greece |
| 2017-07-20T22:31:11.260Z | 7 | 6.6 | 11 km ENE of Kos, Greece |
| 2018-06-25T05:14:44.990Z | 10 | 5.5 | 37 km WSW of Methani, Greece |
| 2018-10-25T22:54:52.630Z | 14 | 6.8 | 32 km SW of Lithakia, Greece |
| 2018-10-30T15:12:00.610Z | 11 | 5.7 | 36 km SW of Lithakia, Greece |
| 2020-03-21T00:49:51.370Z | 10 | 5.7 | 14 km NNE of Kanalaki, Greece |
| 2020-05-02T12:51:05.561Z | 10 | 6.5 | 91 km S of Nea Anchialos, Greece |
| 2020-05-18T23:22:35.162Z | 10 | 5.7 | 92 km S of Nea Anchialos, Greece |
| 2020-05-20T23:43:16.920Z | 13 | 5.7 | 224 km SW of Methoni, Greece |
| 2020-06-20T19:26:21.398Z | 10 | 5.7 | 15 km N of Siglufjörður, Iceland |
| 2020-06-21T19:07:54.833Z | 10 | 6 | 27 km NNE of Siglufjörður, Iceland |
| 2020-10-30T11:51:27.348Z | 21 | 7 | 13 km NNE of Néon Karlovásion, Greece |
| 2021-02-17T03:36:07.058Z | 5 | 5.5 | 11 km N of Kamari, Greece |
| 2021-03-03T10:16:09.755Z | 8 | 6.3 | 9 km W of Tyrnavos, Greece |
| 2021-03-04T18:38:19.386Z | 10 | 5.8 | 11 km E of Verdikoussa, Greece |
| 2021-03-04T19:23:51.987Z | 10 | 5.5 | 7 km S of Elassona, Greece |
| 2021-03-12T12:57:50.879Z | 7 | 5.6 | 8 km W of Elassona, Greece |
| 2021-03-27T13:47:55.267Z | 7 | 5.5 | 55 km N of Peschici, Italy |
| 2021-06-21T22:14:13.556Z | 9 | 5.5 | 20 km SSW of Mandraki, Greece |
| 2021-08-01T04:31:26.956Z | 10 | 5.6 | 26 km SSW of Mandraki, Greece |
| 2021-09-27T06:17:21.478Z | 6 | 6 | 6 km N of Thrapsano, Greece |
| 2021-10-12T09:24:05.099Z | 20 | 6.4 | 4 km SW of Palekastro, Greece |
| 2021-12-26T18:59:02.711Z | 10 | 5.6 | 25 km S of Fry, Greece |
| 2022-01-09T21:43:47.201Z | 13 | 5.5 | 5 km NNW of Florina, Greece |
| 2022-01-16T11:48:05.261Z | 7 | 5.5 | 25 km SSE of Karyes, Greece |
| 2022-05-20T12:35:49.576Z | 10 | 5.5 | Strait of Gibraltar |
| 2022-09-08T07:36:23.175Z | 10 | 5.5 | 45 km SW of Lixouri, Greece |
| 2022-11-09T06:07:26.657Z | 8 | 5.6 | central Italy |
| 2023-02-14T13:16:50.827Z | 10 | 5.6 | 0 km ESE of Lelesti, Romania |
| 2023-04-21T22:19:48.676Z | 14 | 5.5 | 108 km SE of Birzebbuga, Malta |
| 2025-07-25T01:29:02.957Z | 10 | 5.5 | Azores-Cape St. Vincent Ridge |

<div id="fig-36">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-4f4969b6e2d1ce40ac6085319ac91425.jpeg"
style="width:134pt"
data-fig-alt="Geographic map of Europe, Iceland, and parts of North Africa and the Middle East, displaying seismic event locations and tectonic plate boundaries. Labelled locations include Iceland, Norway, Sweden, Finland, United Kingdom, France (Paris, London), Spain (Madrid), Germany, Italy (Milan), Poland (Warsaw), and Ukraine. The map features continuous red lines indicating major tectonic plate boundaries, such as the Mid-Atlantic Ridge extending north past Iceland and the Eurasian-African plate boundary across the Mediterranean Basin. Grey circular markers represent earthquake epicentres, concentrated heavily in Southern Europe (Greece, Italy, the Balkans) and along the Mid-Atlantic Ridge near Iceland, with isolated markers in Scandinavia and the Western Mediterranean. The highest density of epicentres is visible in Greece and the surrounding Aegean region, corresponding with active seismic zones. No scale bar or coordinate grid is visible."
alt="Geographic map of Europe, Iceland, and parts of North Africa and the Middle East, displaying seismic event locations and tectonic plate boundaries. Labelled locations include Iceland, Norway, Sweden, Finland, United Kingdom, France (Paris, London), Spain (Madrid), Germany, Italy (Milan), Poland (Warsaw), and Ukraine. The map features continuous red lines indicating major tectonic plate boundaries, such as the Mid-Atlantic Ridge extending north past Iceland and the Eurasian-African plate boundary across the Mediterranean Basin. Grey circular markers represent earthquake epicentres, concentrated heavily in Southern Europe (Greece, Italy, the Balkans) and along the Mid-Atlantic Ridge near Iceland, with isolated markers in Scandinavia and the Western Mediterranean. The highest density of epicentres is visible in Greece and the surrounding Aegean region, corresponding with active seismic zones. No scale bar or coordinate grid is visible." />

Figure 36: Map of European earthquake \>M=5.5 occurring between Feb 2015
and Nov 2025

</div>

Geographic map of Europe, Iceland, and parts of North Africa and the
Middle East, displaying seismic event locations and tectonic plate
boundaries. Labelled locations include Iceland, Norway, Sweden, Finland,
United Kingdom, France (Paris, London), Spain (Madrid), Germany, Italy
(Milan), Poland (Warsaw), and Ukraine. The map features continuous red
lines indicating major tectonic plate boundaries, such as the
Mid-Atlantic Ridge extending north past Iceland and the Eurasian-African
plate boundary across the Mediterranean Basin. Grey circular markers
represent earthquake epicentres, concentrated heavily in Southern Europe
(Greece, Italy, the Balkans) and along the Mid-Atlantic Ridge near
Iceland, with isolated markers in Scandinavia and the Western
Mediterranean. The highest density of epicentres is visible in Greece
and the surrounding Aegean region, corresponding with active seismic
zones. No scale bar or coordinate grid is visible.

## Processing

In EGMS four different processing entities contribute to the generation
of the InSAR database, using four different processing chains. The
delivered results are comparable in terms of quality and densities
because the four IPEs were engaged in a harmonization effort that lasted
several weeks. During this period, the four IPEs implemented new
solutions and fine-tuned several parameters, which enabled all chains to
achieve compliance with the project’s quality requirements (please refer
to the Quality Assurance and Control report for details).

The most delicate parameter to be adjusted was the spatial density of
MPs. A high level of agreement was achieved thanks to the tuning of the
threshold on the maximum root mean square error allowed for each TS, and
some adjustments on the algorithms used for selecting the MP candidates.
The RMSE threshold is different for each IPE and the defined values
respect and reflect the differences between the 4 processing chains.

The following tables report the main peculiarities of the different
processing chain.

### e-GEOS

<div class="tbl-caption">

Table 3 Characteristics of E-Geos processing chain.

</div>

<table data-quarto-postprocess="true"
style="display: table; width: 100%; border-collapse: collapse;">
<colgroup>
<col style="width: 32%" />
<col style="width: 68%" />
</colgroup>
<thead>
<tr>
<th colspan="2" data-quarto-table-cell-role="th">e-GEOS</th>
</tr>
</thead>
<tbody>
<tr>
<td>Name of the algorithm</td>
<td>PSP-IFSAR</td>
</tr>
<tr>
<td>WAP strategy</td>
<td>Multiple bursts and multiple sub-swaths merged at interferogram
formation phase</td>
</tr>
<tr>
<td>Coregistration algorithm</td>
<td>A geometric coregistration approach similar to [1], and a version of
the original ESD algorithm [2] optimized for exploitation of long S1
data takes.</td>
</tr>
<tr>
<td>Redundancy (sidelobe) Reduction</td>
<td>Analysis of complex signal in order to discover side-lobes in each
co-registered image. Exploitation of the whole stack in order to improve
the discrimination capability. Exploitation of topographic phase
corrections, estimated through PSP-IFSAR, exhibiting specific patters in
case of side-lobes. Exploitation of amplitude information in order to
select the strongest signal.</td>
</tr>
<tr>
<td>Selection of the MP candidates</td>
<td>The used approach, named persistent scatterer pair (PSP) [3], [7],
[8] allows to identify PSs in series of full-resolution SAR images. PSs
are generally intended as scatterers that exhibit interferometric
coherence for the time period and baseline span of the acquisitions,
including both point-like and distributed scatterers. The PSP method
overcomes the problems due to the presence in the phase of atmospheric
and orbital artefacts (and, in general, disturbances slowly varying with
the position in the scene) by relying, for both identification and
analysis of PSs, only on the relative signal in pairs of points (hence
the name PSP) close enough to be affected by the same disturbance.
Therefore, the PSP technique is intrinsically robust to spatially
correlated disturbances and does not need a preliminary processing aimed
at compensating atmosphere and other spatially correlated contributions
to the signal. Moreover, deviations from the models of displacement
evolution typically used in PS techniques (e.g., due to strong nonlinear
evolutions) are mitigated in the PSP approach, because close points
likely have similar deviations.</td>
</tr>
<tr>
<td>Phase Unwrapping – Signal Model</td>
<td>3<sup>rd</sup> order polynomial model + seasonal pattern between
pair of points [3].</td>
</tr>
<tr>
<td>Phase Unwrapping – Algorithm</td>
<td>Phase unwrapping technique described in [4] and [5].</td>
</tr>
<tr>
<td>Atmospheric Estimation – Removal of linear phase component
(planes)</td>
<td>Removal of polynomial functions + stratified components after phase
unwrapping</td>
</tr>
<tr>
<td>Atmospheric Estimation Algorithm</td>
<td>Inverse distance weighting for turbulent components.</td>
</tr>
<tr>
<td>Exploitation of DS</td>
<td>The PSP method does not require explicitly the identification of DS,
as demonstrated in [3], [7], [8]. In fact, the PSP technique is capable
of extracting the coherent information even from low-intensity SAR
signals, even when strongly scattering structures are not present and
the sensed signal is low and the scattering distributed, as in the case
of rather smooth surfaces or natural terrains (provided they do not
change with time, due to cultivation works or dense vegetation). To this
purpose, the PSP algorithm does not rely on filtering that involve loss
of resolution as in the case of distributed scatterer techniques but
exploits the redundancy of the pair-of-point connections and keeps the
full resolution of the original SAR images.</td>
</tr>
<tr>
<td>Use of Numerical Weather Models</td>
<td>Not applied. Will be utilized if NWP are systematically available in
the future, e.g., ETAD layers [6].</td>
</tr>
<tr>
<td>Use of CORINE maps</td>
<td>Water body masks used. Some CLC18 classes will be used during the
post-processing phase, and quality control.</td>
</tr>
<tr>
<td>Use of Snow Cover Extent Products</td>
<td>Average snow free season estimated from Copernicus SCE products.
This is used to eliminate scenes with snow cover, on a burst-by-burst
basis on the North Europe areas. For Centre / South Europe all available
scenes will be used for the processing. The measurements points in
mountainous areas (for examples Alps, Apennine, etc.) typically
corresponds to manmade structures, rocks and so on, that are visible
also in case of snow coverage. The use of all the available scenes
allows to have displacement information also in the winter period with
an insignificant loss of MPs.</td>
</tr>
<tr>
<td>Peculiarities</td>
<td>Algorithms work with phase differences among nearby points in all
phases (from points selection to model estimation and phase unwrapping),
making it robust and effective to spatially correlated artefacts and
applicable to all geographic contests and all types of deformation
phenomena.</td>
</tr>
</tbody>
</table>

### TRE ALTAMIRA

<div class="tbl-caption">

Table 4 Characteristics of TRE ALTAMIRA processing chain.

</div>

<table data-quarto-postprocess="true"
style="display: table; width: 100%; border-collapse: collapse;">
<colgroup>
<col style="width: 32%" />
<col style="width: 68%" />
</colgroup>
<thead>
<tr>
<th colspan="2" data-quarto-table-cell-role="th">TRE ALTAMIRA</th>
</tr>
</thead>
<tbody>
<tr>
<td>Name of the algorithm</td>
<td>SqueeSAR®</td>
</tr>
<tr>
<td>WAP strategy</td>
<td>Multi-Burst analysis.</td>
</tr>
<tr>
<td>Coregistration algorithm</td>
<td>Based on satellite state vectors + DEM, cross-correlation analysis,
and a modified version of ESD for InSAR data-stacks</td>
</tr>
<tr>
<td>Redundancy (sidelobe) Reduction</td>
<td>Carried out using the whole data-stack (not on single SAR images).
Evaluation of phase variations between nearby pixels of all SAR images
of the data-stack (after resampling).</td>
</tr>
<tr>
<td>Selection of the MP candidates</td>
<td>Based on Amplitude Dispersion Index (PS) + Coherence analysis
(DS)</td>
</tr>
<tr>
<td>Phase Unwrapping – Signal Model</td>
<td>Piecewise Linear – Time variant (not imposing a constant velocity
model for the displacement)</td>
</tr>
<tr>
<td>Phase Unwrapping – Algorithm</td>
<td>L<sup>p</sup>-norm inversion of the connectivity matrix describing
pixels pairs where phase variations could be properly estimated.</td>
</tr>
<tr>
<td>Atmospheric Estimation – Removal of linear phase component
(planes)</td>
<td>Removal of linear components + stratified components after phase
unwrapping.</td>
</tr>
<tr>
<td>Atmospheric Estimation – Algorithm</td>
<td>Multi-burst analysis to limit edge effects. Low pass filter and
interpolation of the phase residues starting from the sparse grid of
pixels where phase unwrapping has been carried out. Motion components
are estimated via polynomial models using a model order selection (MOS)
algorithm.</td>
</tr>
<tr>
<td>Exploitation of DS</td>
<td>The algorithm jointly estimates both PS and DS. Final MPs can
correspond to both families of radar targets.</td>
</tr>
<tr>
<td>Use of Numerical Weather Models</td>
<td>Not applied. It will be utilized when NWP will be available, e.g.,
ETAD layers.</td>
</tr>
<tr>
<td>Use of CORINE maps</td>
<td>Not in the processing chain. They are used during the
post-processing and quality check phases.</td>
</tr>
<tr>
<td>Use of Snow Cover Extent Products</td>
<td>All the available images are used in the processing. In case of
severe difficulties to meet the project’s requirements in terms of MPs
density over mountainous areas, average snow free seasons are estimated
from Copernicus SCE products.</td>
</tr>
<tr>
<td>Peculiarities</td>
<td>Optimization of the phase values of all DS via computation of the
coherence matrix based on Statistically Homogeneous Pixels (SHP) and
estimation of the vector of “optimum phase values”. After phase
optimization, coherent DS are treated as PS. Automatic Quality Checks
for highlighting: (a) anomalies in data registration, (b) low-quality
data; (c) anomalies in MP distribution.</td>
</tr>
</tbody>
</table>

### NORCE

<div class="tbl-caption">

Table 5 Characteristics of NORCE processing chain.

</div>

<table data-quarto-postprocess="true"
style="display: table; width: 100%; border-collapse: collapse;">
<colgroup>
<col style="width: 32%" />
<col style="width: 68%" />
</colgroup>
<thead>
<tr>
<th colspan="2" data-quarto-table-cell-role="th">NORCE</th>
</tr>
</thead>
<tbody>
<tr>
<td>WAP strategy</td>
<td>Hybrid strategy with multiburst APS estimation, and single burst per
reference point after APS removal.</td>
</tr>
<tr>
<td>Coregistration algorithm</td>
<td>Geometric coregistration [1], and a version of the original ESD
algorithm [2] optimized for exploitation of long S1 data takes.</td>
</tr>
<tr>
<td>Redundancy (sidelobe) Reduction</td>
<td>Performed on average amplitude over the whole stack.
Signal-to-Clutter Ratio (SCR) to detect strong point like targets.
Analysis of phase variations between detected main peak and detected
Measurement Points in nearby pixels where sidelobes are expected.</td>
</tr>
<tr>
<td>Selection of the MP candidates</td>
<td>Initial preselection: All pixels are analyzed and tested, excluding
spatially significant water bodies, layover, shadow, and very low mean
amplitude (close to Noise Equivalent Sigma Zero.) Final selection: MP
selection based on thresholding achieved RMS deviation from a fitted
polynomial + seasonal model according to the specification, followed by
redundancy reduction.</td>
</tr>
<tr>
<td>Phase Unwrapping – Signal Model</td>
<td>Piecewise linear strategy, based on [4].</td>
</tr>
<tr>
<td>Phase Unwrapping – Algorithm</td>
<td>L1-norm inversion of the identified spatial primary network
[5].</td>
</tr>
<tr>
<td>Atmospheric Estimation – Removal of linear phase component
(planes)</td>
<td>Not performed for Basic. Calibration of linear components executed
when generating the Calibrated product.</td>
</tr>
<tr>
<td>Atmospheric Estimation – Algorithm</td>
<td>Kriging of the phase residuals of the identified primary
network.</td>
</tr>
<tr>
<td>Exploitation of DS</td>
<td>Mainly PS in urban or semi-urban areas. DS exploited where
necessary: criteria are assessed based on masking of identified point
like MP, as well as in areas with low spatial coherence and in land
cover classes where an interpretable DS signal is not expected
(wetlands/agriculture/forest). If there are still significant areas
present in a given processing unit after masking, DS analysis will be
carried out.</td>
</tr>
<tr>
<td>Use of Numerical Weather Models</td>
<td>Not applied. Will be utilized when / if easily accessible NWM based
products are systematically available in the future, e.g., ETAD layers
[6].</td>
</tr>
<tr>
<td>Use of CORINE maps</td>
<td>Water body masks. Other classes will be considered during the
post-processing phase and quality control; to identify and mask out MP
where nuisance phase components not due to ground motion are likely to
occur, e.g., wetlands and agriculture.</td>
</tr>
<tr>
<td>Use of Snow Cover Extent Products</td>
<td>Average snow free season estimated from Copernicus SCE products.
Where necessary (more than 1-2 months of seasonal snow cover), this is
used to eliminate scenes with snow cover, on a burst-by-burst
basis.</td>
</tr>
<tr>
<td>Peculiarities</td>
<td>Algorithm tuned to handle challenges in Scandinavia, for the <a
href="https://insar.ngu.no">InSAR Norway</a> service. See also [3].</td>
</tr>
</tbody>
</table>

### GAF/DLR

<div class="tbl-caption">

Table 6 Characteristics of GAF/DLR processing chain.

</div>

<table data-quarto-postprocess="true"
style="display: table; width: 100%; border-collapse: collapse;">
<colgroup>
<col style="width: 32%" />
<col style="width: 68%" />
</colgroup>
<thead>
<tr>
<th colspan="2" data-quarto-table-cell-role="th">GAF/DLR</th>
</tr>
</thead>
<tbody>
<tr>
<td>Name of algorithm</td>
<td>PSI (Persistent Scatterer Interferometry), performed with IWAP
(Integrated Wide Area Processor).</td>
</tr>
<tr>
<td>WAP strategy</td>
<td>Multi-Burst</td>
</tr>
<tr>
<td>Coregistration algorithm</td>
<td>Based on satellite state vectors and a DEM, cross-correlation
analysis and ESD.</td>
</tr>
<tr>
<td>Redundancy (sidelobe) Reduction</td>
<td>Carried out using an amplitude-based analysis of the stack.</td>
</tr>
<tr>
<td>Selection of the MP candidates</td>
<td>Based on SCR (Signal-to-Clutter Ratio) and ADI (Amplitude Dispersion
Index) at native Sentinel-1 resolution.</td>
</tr>
<tr>
<td>Phase Unwrapping – Signal Model</td>
<td>Linear plus seasonal over short arcs of the reference network.</td>
</tr>
<tr>
<td>Phase Unwrapping – Algorithm</td>
<td>Unwrapping over short arcs of the reference network using the LAMBDA
estimator, followed by L1 outlier rejection and L2 inversion for
integration of the signal model parameters including consistency checks
over closed cycles.</td>
</tr>
<tr>
<td>Atmospheric Estimation</td>
<td>Yes, both a priori using an external numerical weather model (ECMWF
ERA5 3 months latency) and a posteriori on the data after inversion of
the reference network.</td>
</tr>
<tr>
<td>Atmospheric Estimation – Algorithm</td>
<td>Adaptive from an estimate of the atmospheric variogram based on
phase unwrapping of the reference network.</td>
</tr>
<tr>
<td>Exploitation of DS</td>
<td>A sufficient number of PSs is achieved over the areas of interest.
DS will be exploited where and when necessary.</td>
</tr>
<tr>
<td>Use of CORINE maps</td>
<td>Not during processing. They are used during the post-processing and
quality check phases.</td>
</tr>
<tr>
<td>Peculiarities</td>
<td>Multiple checks of the coregistration using cross-correlation and
ESD. Correction of interferograms and PSs for: Tropospheric path delay
using ERA5 data from ECMWF; Ionospheric path delay using CODE data from
Uni. Bern; Solid Earth Tides using model parameters from the NASA NAIF
database. Adaptive data-driven rejection of poor-quality acquisitions
(e.g. due to snow-cover) during PSI. Although ionosphere and SET
corrections effects may be on the centimetres scale, they are very long
spatial wavelength effects (ionosphere model has a resolution of 500km,
the full amplitude of SETs is only seen over 1000-10000’s of km) and so
do not have a large impact on the relative nature of InSAR over
100km.</td>
</tr>
</tbody>
</table>

### Computational load and data storage

EGMS calls for the InSAR processing over very large areas (usually
referred to in the literature as Wide Area Processing - WAP).
Multi-interferogram processing is already computationally intense
without undertaking the processing for an entire continent.
Consequently, a key challenge for EGMS is the inherent computational
load. Each Sentinel-1 image, covering about 250x250 $\text{km}^2$, is
around 4 GB, and EGMS baseline production involving all data from 2015
to 2020 means the processing of up to 300 images, resulting in 1.2 TB of
data just as input before any processing starts.

During processing, which comprises several intermediary steps, a
processing chain must store and move around an additional amount of data
that is at least four times the size of the input data. In WAP, the
parallelisation of the algorithms used by the processing chain is a key
requirement. In fact, only the use of several hundred CPUs can speed up
the computational burden and limit the need for local storage and memory
resources. Cloud computing solutions and processing centres hosting
clusters of CPUs are used in EGMS. The exact way in which
parallelisation is performed depends heavily on the individual
algorithms and on the specific hardware architecture at hand. Quite
often the idea is to work at a burst block level, balancing the
processing time with the data transfer time.

### Single burst vs multi-burst approaches: Data mosaicking

Sentinel-1 InSAR products over wide areas are usually made by mosaicking
results from smaller areas. The inherent format of a Sentinel-1 image
acquired in IW mode is a set of satellite bursts. In terms of
efficiency, smaller areas ease parallel processing that in turn reduces
the amount of RAM and storage required. The disadvantage to this
processing methodology is that the merging together of all the resulting
partial products can be complex with suboptimal results unless a GNSS
reference network is used, as is the case for EGMS. When adjacent image
frames are processed independently, variations in local spatial
reference points and localized atmospheric filtering can introduce
artificial offsets and spatial inconsistencies across boundaries.

Usually, for wide area processing based on Sentinel-1 data, the ‘quantum
of computation’ is the burst, but some processing chains try to limit
the complexity of the mosaicking phase by adopting a multi-burst
approach, sometimes working even on a full Sentinel-1 image (27 bursts).

<div id="fig-37">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-5d05ec6ec2958c5dd11897e774f2e82f.jpeg"
style="width:432pt"
data-fig-alt="High-resolution satellite optical/radar composite image showing a mountainous terrain region divided into two horizontal overlapping processing rectangles labelled &#39;Burst A&#39; (upper rectangle) and &#39;Burst B&#39; (lower rectangle), illustrating a Multi-Burst strategy used in Persistent Scatterer Interferometry (PSI) processing for the European Ground Motion Service (EGMS). The underlying landscape consists of steep alpine valleys, ridges, and a river valley running north-south through the right-centre portion of the scene. Inside the upper rectangle (Burst A), three valley locations are marked from left to right as &#39;v1&#39;, &#39;v2&#39;, and &#39;v3&#39;. A reference point symbol with the label &#39;P₀&#39; is located near a valley floor settlement feature on the right side within Burst A. The white rectangular bounding boxes delineate individual Sentinel-1 Interferometric Wide Swath (IW) radar bursts. The image demonstrates spatial partitioning for coregistration and phase unwrapping over short arcs in multi-burst interferometric stacking."
alt="High-resolution satellite optical/radar composite image showing a mountainous terrain region divided into two horizontal overlapping processing rectangles labelled &#39;Burst A&#39; (upper rectangle) and &#39;Burst B&#39; (lower rectangle), illustrating a Multi-Burst strategy used in Persistent Scatterer Interferometry (PSI) processing for the European Ground Motion Service (EGMS). The underlying landscape consists of steep alpine valleys, ridges, and a river valley running north-south through the right-centre portion of the scene. Inside the upper rectangle (Burst A), three valley locations are marked from left to right as &#39;v1&#39;, &#39;v2&#39;, and &#39;v3&#39;. A reference point symbol with the label &#39;P₀&#39; is located near a valley floor settlement feature on the right side within Burst A. The white rectangular bounding boxes delineate individual Sentinel-1 Interferometric Wide Swath (IW) radar bursts. The image demonstrates spatial partitioning for coregistration and phase unwrapping over short arcs in multi-burst interferometric stacking." />

Figure 37: Single vs multi-burst analysis. By processing a single
satellite burst (for instance, ‘Burst A’ in the picture), memory
requirements and computational times will be reduced compared to a
multi-burst approach, jointly processing Burst A and B. However, the
phase unwrapping of pixels in valleys v1, v2, and v3 with respect to the
reference point P0 (the white triangle in the picture) would be
extremely challenging as the density of coherent points would be quite
low over the mountains.

</div>

High-resolution satellite optical/radar composite image showing a
mountainous terrain region divided into two horizontal overlapping
processing rectangles labelled “Burst A” (upper rectangle) and “Burst B”
(lower rectangle), illustrating a Multi-Burst strategy used in
Persistent Scatterer Interferometry (PSI) processing for the European
Ground Motion Service (EGMS).

The underlying landscape consists of steep alpine valleys, ridges, and a
river valley running north-south through the right-centre portion of the
scene. Inside the upper rectangle (Burst A), three valley locations are
marked from left to right as “v1”, “v2”, and “v3”. A reference point
symbol with the label “P₀” is located near a valley floor settlement
feature on the right side within Burst A. The white rectangular bounding
boxes delineate individual Sentinel-1 Interferometric Wide Swath (IW)
radar bursts. The image demonstrates spatial partitioning for
coregistration and phase unwrapping over short arcs in multi-burst
interferometric stacking.

Mosaicking separately generated InSAR products presents certain
challenges in terms of making the data precisely continuous from the
edge of one frame to the next (edge-matching). More precisely:

- There is normally some overlap between contiguous satellite bursts.
  Intuitively, this should be useful for ‘self-validation’ of the
  separate sets of InSAR measurement points, but due to the differing
  look-angles over the overlapping portion inherent from two contiguous
  bursts, two non-identical arrays of InSAR measurement points may
  result.
- Each InSAR analysis is based on a certain local spatial reference.
  Mosaicking is never trivial when the number of tiles (blocks) to be
  merged is considerable. The objective of the mosaicking phase is to
  identify anomalies and align adjacent blocks, thereby overcoming the
  limitations of independent local spatial references.
- In fact, small image blocks, although easier to manage, are not always
  easier to process. For instance, working on a small portion of the
  area of interest can make phase unwrapping more challenging, since the
  number of paths that can be used to unwrap the phase values of a
  certain pixel $P$ are limited. This can imply the introduction of
  multiple local spatial references within a processing block, which
  would further complicate the mosaicking phase.

In general, the optimisation of the size of the ‘basic block’ for
processing is not easy, as it is not only dependent on the hardware and
software associated with the processing chain used for WAP but is also a
problem strongly dependent on data. In EGMS, both single burst and
multi-burst WAP strategies are adopted, also because all points raised
above can be properly addressed by using prior information about
low-frequency components of the displacement field obtained by GNSS
data, as it is the case for EGMS.

### Processing of complex areas

The European Ground Motion Service (EGMS) acknowledges that a uniform,
wide-area processing approach, while a necessity for its vast spatial
coverage, may not optimally address the specific geophysical
characteristics and resulting ground motion complexities present in
certain, specific regions. Consequently, EGMS allows for tailored, ad
hoc processing in specific complex regions to account for non-standard
deformation regimes. This signifies a departure from standardized
parameters, enabling the application of tailored processing designed to
capture and analyze ground deformation patterns unique to these ‘complex
areas’.

To ensure that users can interpret the data with the appropriate
context, information regarding these ‘complex areas’ will be clearly
communicated in the form of accompanying documentation detailing the
rationale behind the specialized processing and its potential
implications for data interpretation. By providing this crucial
information, the EGMS empowers users – including scientists, engineers,
and policymakers – to understand the inherent complexities of ground
motion in these regions and to utilize the data more effectively in
their analyses, risk assessments, and decision-making processes.

## Output products

### Basic Products

The generation of the Basic products requires applying the processing
steps described in <a href="#sec-methodology-and-workflow"
class="quarto-xref">Section 3.1</a> and in the workflows presented in
<a href="#sec-processing" class="quarto-xref">Section 3.4</a>.

#### Trade-offs for Wide Area Processing

Different IPEs use different strategies to select the maximum
coverage/data-volume for each of their individual InSAR processes that
are then mosaicked. Each approach needs to respect the algorithmic and
architectural characteristics at the core of each different processing
chain. The results, however, are homogeneous, and the different
strategies do not affect the spectral or spatial resolution of the data
(e.g., the maximum spatial scale at which deformation phenomena are
identified).

As explained in
<a href="#sec-data-mosaicking" class="quarto-xref">Section 3.4.6</a>,
EGMS maps are made from individual, smaller InSAR maps mosaicked
together to form the Basic (L2a) product and further enhanced by
anchoring to a GNSS model at a continental scale for the Calibrated
(L2b) product. In the uncalibrated state, InSAR observations resolve
deformation phenomena only at spatial scales shorter than the GNSS
network grid spacing. Broader regional trends (e.g., tectonic tilting)
are explicitly restored using the GNSS velocity model.

#### Internal cross-checks at borders

Data redundancy, originating from the spatial overlap of satellite
swaths, is key to increasing data reliability. It is possible to compare
two independent results obtained over the same area using slightly
different incidence angles (with $<10^\circ$ variance). Although the
acquisition dates differ, the temporal window covered by the two
datasets is similar, thus allowing InSAR specialists at the four IPEs to
run internal crosscheck procedures.

Since the measurement points identified in different data-stacks are, in
general, different, the comparison is carried out on a set of
“Pseudo-PS” (see <a href="#fig-38" class="quarto-xref">Figure 38</a>).

<div id="fig-38">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-44f53e534fe3edfc0ed00514f631b369.jpeg"
style="width:285pt"
data-fig-alt="Satellite imagery background with an overlaid orange grid representing spatial blocks or processing tiles. Two distinct sets of Interferometric Synthetic Aperture Radar (InSAR) measurement points are distributed across the grid over a target area, illustrating the discrepancy between contiguous satellite bursts with differing look-angles. Blue triangles represent measurement points from dataset 1. Yellow circles represent measurement points from dataset 2. The spatial distribution shows non-identical arrays of points falling within the same grid cells, highlighting the challenges of mosaicking independent local spatial references and processing blocks in the European Ground Motion Service (EGMS)."
alt="Satellite imagery background with an overlaid orange grid representing spatial blocks or processing tiles. Two distinct sets of Interferometric Synthetic Aperture Radar (InSAR) measurement points are distributed across the grid over a target area, illustrating the discrepancy between contiguous satellite bursts with differing look-angles. Blue triangles represent measurement points from dataset 1. Yellow circles represent measurement points from dataset 2. The spatial distribution shows non-identical arrays of points falling within the same grid cells, highlighting the challenges of mosaicking independent local spatial references and processing blocks in the European Ground Motion Service (EGMS)." />

Figure 38: Example of grid of Pseudo-PS and two sets of measurement
points coming from two InSAR data-stacks.

</div>

Satellite imagery background with an overlaid orange grid representing
spatial blocks or processing tiles. Two distinct sets of Interferometric
Synthetic Aperture Radar (InSAR) measurement points are distributed
across the grid over a target area, illustrating the discrepancy between
contiguous satellite bursts with differing look-angles. Blue triangles
represent measurement points from dataset 1. Yellow circles represent
measurement points from dataset 2. The spatial distribution shows
non-identical arrays of points falling within the same grid cells,
highlighting the challenges of mosaicking independent local spatial
references and processing blocks in the European Ground Motion Service
(EGMS).

The area of interest is divided into small patches of terrain (100 m x
100 m wide), all measurement points belonging to the same patch (usually
referred to as Pseudo-PS) and to the same acquisition geometry are
averaged and, for each pseudo-PS, results from overlapping tracks are
compared.

To make a Europe-wide, homogenous InSAR map requires rigorous quality
control at the borders of processing to ensure accurate edge-matching.
For more information on quality controls of this aspect, please see the
document Quality assurance and control report.

### Calibrated Products

The EGMS Calibrated product comprises satellite line-of-sight
measurements in two discrete geometries (ascending and descending) as
does the Basic product but is anchored to a European GNSS-derived
reference frame to make InSAR measurements ‘absolute’ with overall
reference to the Earth’s centre of mass. InSAR measurements are
relatively dense and precise on a local scale (up to tens of km), where
GNSS measurements are relatively sparse but accurate on a large scale
(measurement stations typically 50-50 km apart).

EGMS Basic InSAR product contains relative motion measurements between
pairs of points occurring between two acquisition dates. Measurements,
therefore, cannot be easily compared with other geodetic measurements.
By anchoring the InSAR measurements to a GNSS-derived framework, they
can be more easily incorporated into other systems. Also, in InSAR
processing, low frequency displacements, such as those caused by
tectonic deformation, can be misinterpreted as phase-trend artefacts.
Incorporation of a GNSS framework, where such displacements can be
validated, means that all low-frequency trends observed in the InSAR
results can be safely removed, while the real displacements are
reintroduced from the GNSS data.

The GNSS reference frame used for generation of Calibrated products are
based on the European Terrestrial Reference System 89 (ETRS89), and its
most current widely used version is the European Terrestrial Reference
Frame 2000 (ETRF2000). The ETRS89 product is made and maintained by the
EUREF Permanent Network, a voluntary federation of more than 100
publicly funded organisations in more than 30 countries, and is the
standardised, Europe-wide, coordinate system adopted by the European
Commission. Newer versions of the current ETRF2000 will be used as
released and in common use.

The EUREF Permanent Network Densification program augments the ~300 EPN
stations with thousands of others operated by a variety of different
organisations. Currently the number of EPND stations usable for EGMS
calibration is around 2,600. EPND data are available from the EUREF
Permanent Network[^6].

The calibration is based on the EGMS Augmented EPND (A-EPND) gridded
model. The model is distributed as a separate EGMS product. A-EPND is a
low-resolution (50 km) 3D velocity field in the ETRF2000 realization of
the ETRS89 reference frame.

For more details on the GNSS calibration of EGMS products and the
generation of the A-EPND model, see EGMS document GNSS Calibration
Report.

#### Inputs

The main input for the Calibrated product is the EGMS Basic products
(both ascending and descending datasets). For the calibration work, two
main GNSS products are used, as well as one alternative, as follows:

- **Primary source:** EPND: Output from the ~2,600 EPND GNSS stations.
- **Secondary source:** NGL: Output from the Nevada Geodetic Laboratory
  (NGL) who currently process GNSS data from a global network of about
  17,000 stations. These data lack a robust quality control, plus the
  time series for a significant number of measurements are quite short.
- **Alternative source:** EUDV: Based on EUREF’s Working Group on
  European Dense Velocities. These data are used as a supplement to EPND
  and NGL in areas with sparse coverage. However, homogenisation is not
  performed, and time series data are not provided. Although not a
  complete solution, EUDV data are useful as auxiliary information for
  generation of the A-EPND grid in areas where no reliable GNSS
  information from other sources are available, e.g., Switzerland.

#### Calibration process

GNSS and SAR systems show great complementarity, as they perform best at
different but contiguous spatial scales. SAR easily retrieves
deformation patterns at a few tens of kilometres scale, while GNSS is
capable of capturing very slow and regional-scale displacements. The
characteristics of the two systems explain why the calibration of SAR
results using GNSS modelling is quite a common task, which allows to
“hook” SAR local deformation phenomena to an absolute reference system.

The Calibrated product is obtained referencing the Basic product to the
ETRF2000 frame, by calibration of its lower-frequency phase trends using
the EPND model.

<div id="fig-39">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-c48bd1b0d074312a8d4ac30754f8b5c1.jpeg"
data-fig-alt="Conceptual and spatial diagram of the European Ground Motion Service (EGMS) calibration architecture, divided into three sub-figures labelled (a), (b), and (c). Sub-figure (a) displays a geographic map of Europe with country boundaries outlined in yellow, overlaid with a dense grid of red dots representing Global Navigation Satellite System (GNSS) reference stations or measurement points distributed across the continent at approximately 50 km spacing. Sub-figure (b) illustrates the observation geometry between spaceborne assets and ground infrastructure, showing a SAR Platform (Synthetic Aperture Radar satellite) and a GNSS Platform (satellite) both transmitting signals to a ground-based GNSS Station, linking relative Interferometric Synthetic Aperture Radar (InSAR) measurements to an absolute reference frame. Sub-figure (c) depicts a 3D geometric network configuration on a reference plane, showing four perimeter GNSS stations linked via dashed orange lines of sight to a central target point (marked by a green ellipse and purple directional arrows), demonstrating the spatial anchoring and network adjustment used to remove low-frequency phase-trend artefacts and tectonic trends from EGMS Calibrated products."
alt="Conceptual and spatial diagram of the European Ground Motion Service (EGMS) calibration architecture, divided into three sub-figures labelled (a), (b), and (c). Sub-figure (a) displays a geographic map of Europe with country boundaries outlined in yellow, overlaid with a dense grid of red dots representing Global Navigation Satellite System (GNSS) reference stations or measurement points distributed across the continent at approximately 50 km spacing. Sub-figure (b) illustrates the observation geometry between spaceborne assets and ground infrastructure, showing a SAR Platform (Synthetic Aperture Radar satellite) and a GNSS Platform (satellite) both transmitting signals to a ground-based GNSS Station, linking relative Interferometric Synthetic Aperture Radar (InSAR) measurements to an absolute reference frame. Sub-figure (c) depicts a 3D geometric network configuration on a reference plane, showing four perimeter GNSS stations linked via dashed orange lines of sight to a central target point (marked by a green ellipse and purple directional arrows), demonstrating the spatial anchoring and network adjustment used to remove low-frequency phase-trend artefacts and tectonic trends from EGMS Calibrated products." />

Figure 39: (a) A part of the EPND model on a regular grid used for data
calibration. (b) Interpolation of all the deformation components (N, E,
Up) of the regular grid GNSS model at the location of each MP. (c) The
GNSS retrieved deformation signal is projected on to the InSAR
line-of-sight, for both ascending and descending geometries. The image
is a qualitative graphic representation for demonstration purposes only.

</div>

Conceptual and spatial diagram of the European Ground Motion Service
(EGMS) calibration architecture, divided into three sub-figures labelled
(a), (b), and (c).

Sub-figure (a) displays a geographic map of Europe with country
boundaries outlined in yellow, overlaid with a dense grid of red dots
representing Global Navigation Satellite System (GNSS) reference
stations or measurement points distributed across the continent at
approximately 50 km spacing.

Sub-figure (b) illustrates the observation geometry between spaceborne
assets and ground infrastructure, showing a SAR Platform (Synthetic
Aperture Radar satellite) and a GNSS Platform (satellite) both
transmitting signals to a ground-based GNSS Station, linking relative
Interferometric Synthetic Aperture Radar (InSAR) measurements to an
absolute reference frame.

Sub-figure (c) depicts a 3D geometric network configuration on a
reference plane, showing four perimeter GNSS stations linked via dashed
orange lines of sight to a central target point (marked by a green
ellipse and purple directional arrows), demonstrating the spatial
anchoring and network adjustment used to remove low-frequency
phase-trend artefacts and tectonic trends from EGMS Calibrated products.

The calibration process is described in
<a href="#fig-40" class="quarto-xref">Figure 40</a>.

<div id="fig-40">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-24c60790b530f10f0e38f70edc14a34f.png"
style="width:274pt"
data-fig-alt="European Ground Motion Service (EGMS) Calibrated product processing workflow diagram detailing the sequential integration of Global Navigation Satellite System (GNSS) models with Synthetic Aperture Radar (SAR) Interferometric Synthetic Aperture Radar (InSAR) measurements. The actors and entities involved include the GNSS Model, L2a Products, L2b Products, and L3 Products databases, alongside processing blocks for interpolation, projection, referencing, compensation, and decomposition. The sequential process operates as follows: 1. The GNSS Model splits into two parallel processing branches: - Branch A feeds into &#39;GNSS Model Interpolation&#39;, followed by &#39;Interpolated Model Projection&#39;, and then &#39;SAR/GNSS Referencing&#39;. L2a Products are introduced here, feeding directly into the &#39;Compensation&#39; step alongside the SAR/GNSS Referencing output. This step produces L2b Products. - Branch B routes the &#39;GNSS N/S Component in SAR LOS&#39; directly into a secondary &#39;Compensation&#39; step. 2. The output from the secondary &#39;Compensation&#39; step (which combines L2b Products and the GNSS N/S Component in SAR LOS) proceeds to &#39;Decomposition&#39;. 3. The process ends with the generation of L3 Products."
alt="European Ground Motion Service (EGMS) Calibrated product processing workflow diagram detailing the sequential integration of Global Navigation Satellite System (GNSS) models with Synthetic Aperture Radar (SAR) Interferometric Synthetic Aperture Radar (InSAR) measurements. The actors and entities involved include the GNSS Model, L2a Products, L2b Products, and L3 Products databases, alongside processing blocks for interpolation, projection, referencing, compensation, and decomposition. The sequential process operates as follows: 1. The GNSS Model splits into two parallel processing branches: - Branch A feeds into &#39;GNSS Model Interpolation&#39;, followed by &#39;Interpolated Model Projection&#39;, and then &#39;SAR/GNSS Referencing&#39;. L2a Products are introduced here, feeding directly into the &#39;Compensation&#39; step alongside the SAR/GNSS Referencing output. This step produces L2b Products. - Branch B routes the &#39;GNSS N/S Component in SAR LOS&#39; directly into a secondary &#39;Compensation&#39; step. 2. The output from the secondary &#39;Compensation&#39; step (which combines L2b Products and the GNSS N/S Component in SAR LOS) proceeds to &#39;Decomposition&#39;. 3. The process ends with the generation of L3 Products." />

Figure 40: Calibrated products calibration process.

</div>

European Ground Motion Service (EGMS) Calibrated product processing
workflow diagram detailing the sequential integration of Global
Navigation Satellite System (GNSS) models with Synthetic Aperture Radar
(SAR) Interferometric Synthetic Aperture Radar (InSAR) measurements. The
actors and entities involved include the GNSS Model, L2a Products, L2b
Products, and L3 Products databases, alongside processing blocks for
interpolation, projection, referencing, compensation, and decomposition.

The sequential process operates as follows: 1. The GNSS Model splits
into two parallel processing branches: - Branch A feeds into “GNSS Model
Interpolation”, followed by “Interpolated Model Projection”, and then
“SAR/GNSS Referencing”. L2a Products are introduced here, feeding
directly into the “Compensation” step alongside the SAR/GNSS Referencing
output. This step produces L2b Products. - Branch B routes the “GNSS N/S
Component in SAR LOS” directly into a secondary “Compensation” step. 2.
The output from the secondary “Compensation” step (which combines L2b
Products and the GNSS N/S Component in SAR LOS) proceeds to
“Decomposition”. 3. The process ends with the generation of L3 Products.

##### GNSS Model interpolation

The first step to be performed is the interpolation of all the
deformation components (N, E, Up) of the regular grid GNSS model at the
location of each MP, both for ascending and descending geometries, as in
<a href="#fig-39" class="quarto-xref">Figure 39</a>, part (b). Since the
EPND model show evident low-pass characteristics, simple linear
interpolation operators can be safely applied, without introducing
artifacts and maintaining consistency.

##### Interpolated Model Projection

To achieve consistency, the GNSS model interpolated components have to
be projected onto the SAR line of sight at the specific location of each
MP, both for ascending and descending geometries, as in
<a href="#fig-39" class="quarto-xref">Figure 39</a>, part (c). The
projection cosines must be estimated at each MP position, since even
small changes in the viewing angle can negatively impact on the result.

##### SAR/GNSS Referencing

The interpolated and projected GNSS displacement field is subtracted
from the SAR displacement field at each measurement point location. The
resulting difference, containing the low frequency tectonic components,
is modelled with a low-pass (i.e. slowly varying) surface.

##### Compensation

The estimated low-pass surface is subtracted from all MP time series.
The motion of the local InSAR reference point is subsequently
re-estimated and anchored to the ETRF2000 reference frame, yielding the
Calibrated (L2b) product.

### Ortho Products

The EGMS Ortho (L3) product differs from the Calibrated (L2b) product in
that it provides estimates of the Vertical and East-West displacement
components rather than displacement along the satellite LOS. An InSAR
observation represents the displacement of the radar targets
contributing to that observation projected along a specific LOS.
Observations from different acquisition geometries (that is, different
acquisition directions and/or relative orbits or tracks) therefore
generally have different LOS sensitivities and may also represent
different target populations, spatial supports or local displacement
regimes (<a href="#fig-41" class="quarto-xref">Figure 41</a>). They
cannot be interpreted directly as observations of the same displacement
component.

The Ortho decomposition assumes that the geometry-specific observations
aggregated within a grid cell can be represented by a common cell-scale
displacement field; where this approximation is valid, combining
multiple acquisition geometries allows the Vertical and East-West
components to be estimated. A Vertical displacement estimate can be
inferred from a single LOS observation by accounting for its Vertical
sensitivity, provided that the horizontal LOS contribution is negligible
or otherwise known.

<div id="fig-41">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-781af5ea0853e65b9c88ec22db0c1b95.png"
style="width:432pt"
data-fig-alt="Conceptual two-part diagram illustrating the geometric projection of deformation vectors and cell-scale approximation for European Ground Motion Service (EGMS) data calibration. Part (a) shows an idealised East-Up (E-U) section for geometric projection. The axes represent East (E) and Up (U). A deformation vector d is projected onto the line-of-sight vectors for ascending geometry ($\ell_A$) and descending geometry ($\ell_D$), represented by dashed arrows with projected points. The mathematical formula given is $d_{\text{LOS},i} = \ell_i^T \mathbf{d}$. Part (b) illustrates cell-scale approximation within a bounding box representing a grid cell, labelled &#39;Different target populations&#39;. It depicts two types of radar targets: hollow circles representing Geometry A and solid triangles representing Geometry D, grouped in grey shaded sub-regions. The caption states: &#39;A common cell-scale field is an approximation, not an assumption of identical radar targets.&#39;"
alt="Conceptual two-part diagram illustrating the geometric projection of deformation vectors and cell-scale approximation for European Ground Motion Service (EGMS) data calibration. Part (a) shows an idealised East-Up (E-U) section for geometric projection. The axes represent East (E) and Up (U). A deformation vector d is projected onto the line-of-sight vectors for ascending geometry ($\ell_A$) and descending geometry ($\ell_D$), represented by dashed arrows with projected points. The mathematical formula given is $d_{\text{LOS},i} = \ell_i^T \mathbf{d}$. Part (b) illustrates cell-scale approximation within a bounding box representing a grid cell, labelled &#39;Different target populations&#39;. It depicts two types of radar targets: hollow circles representing Geometry A and solid triangles representing Geometry D, grouped in grey shaded sub-regions. The caption states: &#39;A common cell-scale field is an approximation, not an assumption of identical radar targets.&#39;" />

Figure 41: . (a) Idealised LOS projections in the East-Up plane for one
ascending (A) and one descending (D) geometry. (b) Different geometries
may provide information on different radar targets; a common cell-scale
displacement field is a modelling approximation. Schematic; not to
scale.

</div>

Conceptual two-part diagram illustrating the geometric projection of
deformation vectors and cell-scale approximation for European Ground
Motion Service (EGMS) data calibration. Part (a) shows an idealised
East-Up (E-U) section for geometric projection. The axes represent East
(E) and Up (U). A deformation vector d is projected onto the
line-of-sight vectors for ascending geometry ($\ell_A$) and descending
geometry ($\ell_D$), represented by dashed arrows with projected points.
The mathematical formula given is
$d_{\text{LOS},i} = \ell_i^T \mathbf{d}$. Part (b) illustrates
cell-scale approximation within a bounding box representing a grid cell,
labelled “Different target populations”. It depicts two types of radar
targets: hollow circles representing Geometry A and solid triangles
representing Geometry D, grouped in grey shaded sub-regions. The caption
states: “A common cell-scale field is an approximation, not an
assumption of identical radar targets.”

Sentinel-1 follows a near-polar orbit, and its right-looking SAR
geometry provides limited sensitivity to North-South displacement. In
the absence of independent information on this component, a conventional
ascending/descending decomposition therefore estimates only the
East-West and Vertical components while assuming that the unresolved
North-South contribution is negligible.

In EGMS, the EPND GNSS model does provide a priori information on
North-South motion. The modelled North-South component is projected
along the LOS of each eligible acquisition geometry and removed from the
corresponding Calibrated observations used as input to Ortho
(<a href="#fig-42" class="quarto-xref">Figure 42</a>). The corrected
observations are then combined to estimate the Vertical and East-West
components using the adopted estimation approach. The number of
contributing acquisition geometries may exceed six at high latitudes
because of the increasing overlap between adjacent Sentinel-1 swaths.

<div id="fig-42">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-dbdbf6923ab6b25b6a093ff7a3be3889.png"
style="width:432pt"
data-fig-alt="Processing workflow diagram detailing the calibration process for Level-3 (L3) calibrated products using Global Navigation Satellite System (GNSS) models for each acquisition geometry $i$ and temporal sample $t$. The process follows these steps: 1. The input starts with the EPND North-South (N-S) model and the Level-2b (L2b) Line of Sight (LOS) input data $d_{i,t}$. 2. The EPND N-S model undergoes LOS projection, resulting in the projected component $C_{i,t}^{NS}$. 3. The projected GNSS component $C_{i,t}^{NS}$ is subtracted from the L2b LOS input $d_{i,t}$ using the mathematical operation $d_{i,t}^c = d_{i,t} - C_{i,t}^{NS}$. 4. The output of this subtraction yields the Corrected LOS product $d_{i,t}^c$. The diagram notes that the correction is applied to the L3 inputs, and the subsequent inversion estimates East and Up components only."
alt="Processing workflow diagram detailing the calibration process for Level-3 (L3) calibrated products using Global Navigation Satellite System (GNSS) models for each acquisition geometry $i$ and temporal sample $t$. The process follows these steps: 1. The input starts with the EPND North-South (N-S) model and the Level-2b (L2b) Line of Sight (LOS) input data $d_{i,t}$. 2. The EPND N-S model undergoes LOS projection, resulting in the projected component $C_{i,t}^{NS}$. 3. The projected GNSS component $C_{i,t}^{NS}$ is subtracted from the L2b LOS input $d_{i,t}$ using the mathematical operation $d_{i,t}^c = d_{i,t} - C_{i,t}^{NS}$. 4. The output of this subtraction yields the Corrected LOS product $d_{i,t}^c$. The diagram notes that the correction is applied to the L3 inputs, and the subsequent inversion estimates East and Up components only." />

Figure 42: EPND-derived North-South correction for each contributing
acquisition geometry. The LOS-projected correction is subtracted from
the Calibrated observation supplied to Ortho; North is not an additional
unknown in the subsequent two-component inversion. See Section “System
inversion and quality control” for parameters explanation.

</div>

Processing workflow diagram detailing the calibration process for
Level-3 (L3) calibrated products using Global Navigation Satellite
System (GNSS) models for each acquisition geometry $i$ and temporal
sample $t$. The process follows these steps: 1. The input starts with
the EPND North-South (N-S) model and the Level-2b (L2b) Line of Sight
(LOS) input data $d_{i,t}$. 2. The EPND N-S model undergoes LOS
projection, resulting in the projected component $C_{i,t}^{NS}$. 3. The
projected GNSS component $C_{i,t}^{NS}$ is subtracted from the L2b LOS
input $d_{i,t}$ using the mathematical operation
$d_{i,t}^c = d_{i,t} - C_{i,t}^{NS}$. 4. The output of this subtraction
yields the Corrected LOS product $d_{i,t}^c$. The diagram notes that the
correction is applied to the L3 inputs, and the subsequent inversion
estimates East and Up components only.

#### Geometric basis

Let $X$, $Y$ and $Z$ denote the local East, North and Up axes, with unit
vectors $\mathbf{u}_x$, $\mathbf{u}_y$ and $\mathbf{u}_z$. For a radar
target, the displacement vector over the considered temporal interval is
expressed as:

$$\mathbf{d} = d_x \mathbf{u}_x + d_y \mathbf{u}_y + d_z \mathbf{u}_z$$

For acquisition geometry $i$, let $\boldsymbol{\ell}_i$ denote the LOS
unit vector. The LOS displacement is the scalar projection of the
displacement vector along this direction
(<a href="#fig-42" class="quarto-xref">Figure 42</a>):

$$d_{\text{LOS}, i} = \boldsymbol{\ell}_i^\mathsf{T} \mathbf{d}$$

In principle, a 3D ground displacement vector can be estimated for any
radar target that remains coherent across at least three distinct
acquisition geometries. However, for Sentinel-1, the limited North–South
sensitivity inherent to sun-synchronous orbits leads to a poorly
conditioned three-component inversion—even when more than three
geometries are available. To overcome this, EGMS incorporates the
GNSS-derived EPND Velocity Model to constrain North–South motion,
allowing direct estimation of the East–West and vertical components from
the LOS observations.

#### Inputs

- Eligible Calibrated (L2b) displacement time series from ascending and
  descending acquisition geometries, including the associated LOS
  geometry information.
- EPND North-South model. See “GNSS Calibration Report” for model
  description and the applicable EGMS quality-control documentation for
  quality requirements.

#### Decomposition rationale

The EGMS Ortho product decomposes Calibrated (L2b) Line-of-Sight (LOS)
observations into two geospatial layers, representing estimated vertical
and East–West displacement components on a unified 100 m grid. The grid
layout and resolution are specifically aligned with other Copernicus
datasets (Peifer, 2011).

As already mentioned, due to Sentinel-1’s orbital inclination and
viewing geometry, its sensitivity to North–South motion is severely
limited. To account for this, the North–South velocity component from
the EPND model is projected into the Line-of-Sight (LOS) of each
contributing acquisition geometry and subtracted from the Calibrated
observations prior to the two-component (L3) decomposition.

The resulting displacement-component estimates are expressed in the
common EGMS reference frame.

#### Decomposition process

Before decomposition, the North-South component derived from the EPND
model is projected into the LOS of each contributing acquisition
geometry and subtracted from the corresponding Calibrated (L2b)
observations used as input to Ortho.

Eligible Calibrated (L2b) measurement points are then assigned to the
common 100 x 100 m grid. Within each grid cell, eligible
measurement-point time series are aggregated separately for each
acquisition geometry
(<a href="#fig-43" class="quarto-xref">Figure 43</a>). Each contributing
acquisition geometry therefore provides one cell-averaged LOS time
series, assigned to the centre of the grid cell, to the subsequent
decomposition.

<div id="fig-43">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-5fdd3e8b03304973f324c1240bbea7cb.png"
style="width:432pt"
data-fig-alt="Diagram illustrating the separate aggregation workflow for North-South-corrected radar displacement time series inputs across four distinct acquisition geometries (A1, A2, D1, D2) within a 100 m by 100 m spatial grid cell. The diagram features four square spatial units representing individual acquisition geometries: 1. Geometry A1 (ascending geometry variant 1), containing 5 open circular markers distributed across the 100 m cell, which aggregates downward into the time series output $d_{A1}^c(t)$. 2. Geometry A2 (ascending geometry variant 2), containing 6 solid circular markers distributed across the 100 m cell, which aggregates downward into the time series output $d_{A2}^c(t)$. 3. Geometry D1 (descending geometry variant 1), containing 5 open triangular markers distributed across the 100 m cell, which aggregates downward into the time series output $d_{D1}^c(t)$. 4. Geometry D2 (descending geometry variant 2), containing 6 solid triangular markers distributed across the 100 m cell, which aggregates downward into the time series output $d_{D2}^c(t)$. A vertical scale bar on the left indicates a spatial dimension of 100 m. Each geometry independently aggregates its respective scatter points to produce a distinct calibrated and North-South-corrected displacement time series $d^c(t)$ for that specific acquisition geometry."
alt="Diagram illustrating the separate aggregation workflow for North-South-corrected radar displacement time series inputs across four distinct acquisition geometries (A1, A2, D1, D2) within a 100 m by 100 m spatial grid cell. The diagram features four square spatial units representing individual acquisition geometries: 1. Geometry A1 (ascending geometry variant 1), containing 5 open circular markers distributed across the 100 m cell, which aggregates downward into the time series output $d_{A1}^c(t)$. 2. Geometry A2 (ascending geometry variant 2), containing 6 solid circular markers distributed across the 100 m cell, which aggregates downward into the time series output $d_{A2}^c(t)$. 3. Geometry D1 (descending geometry variant 1), containing 5 open triangular markers distributed across the 100 m cell, which aggregates downward into the time series output $d_{D1}^c(t)$. 4. Geometry D2 (descending geometry variant 2), containing 6 solid triangular markers distributed across the 100 m cell, which aggregates downward into the time series output $d_{D2}^c(t)$. A vertical scale bar on the left indicates a spatial dimension of 100 m. Each geometry independently aggregates its respective scatter points to produce a distinct calibrated and North-South-corrected displacement time series $d^c(t)$ for that specific acquisition geometry." />

Figure 43: . Separate aggregation of North-South-corrected inputs for
each eligible geometry in the same 100 x 100 m cell. In the example
above, the same area is illuminated by four different acquisition
geometries: two ascending (A1, A2) and two descending (D1, D2) with four
different sets of radar targets.

</div>

Diagram illustrating the separate aggregation workflow for
North-South-corrected radar displacement time series inputs across four
distinct acquisition geometries (A1, A2, D1, D2) within a 100 m by 100 m
spatial grid cell.

The diagram features four square spatial units representing individual
acquisition geometries: 1. Geometry A1 (ascending geometry variant 1),
containing 5 open circular markers distributed across the 100 m cell,
which aggregates downward into the time series output $d_{A1}^c(t)$. 2.
Geometry A2 (ascending geometry variant 2), containing 6 solid circular
markers distributed across the 100 m cell, which aggregates downward
into the time series output $d_{A2}^c(t)$. 3. Geometry D1 (descending
geometry variant 1), containing 5 open triangular markers distributed
across the 100 m cell, which aggregates downward into the time series
output $d_{D1}^c(t)$. 4. Geometry D2 (descending geometry variant 2),
containing 6 solid triangular markers distributed across the 100 m cell,
which aggregates downward into the time series output $d_{D2}^c(t)$.

A vertical scale bar on the left indicates a spatial dimension of 100 m.
Each geometry independently aggregates its respective scatter points to
produce a distinct calibrated and North-South-corrected displacement
time series $d^c(t)$ for that specific acquisition geometry.

Only grid cells satisfying the applicable Ortho input-availability and
quality-control criteria are retained for decomposition. These criteria
include the availability of eligible observations from at least one
ascending and one descending acquisition geometry and a minimum number
of measurement points in each measurement cell.

For each retained grid cell, the geometry-specific averaged time series
are interpolated onto the common six-day temporal grid
(<a href="#fig-44" class="quarto-xref">Figure 44</a>). The common
temporal support is restricted to the period covered by the contributing
observations, and no extrapolation beyond the available input coverage
is performed.

<div id="fig-44">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-85e912ee44dd6aa3863600784de940c6.png"
style="width:432pt"
data-fig-alt="Temporal support and input coverage diagram illustrating the alignment of acquisition geometries and output product timelines. The X-axis represents illustrative time in days, with marked intervals at 6, 12, 18, 24, 30, 36, 42, and 48 days. A shaded central region spans from day 6 to day 48, designated as &#39;Common temporal support&#39; with the annotation &#39;No extrapolation beyond common input coverage&#39;. Five horizontal tracks represent different data series and acquisition tracks: 1. Track A1: Shows observation points marked as white circles extending from before day 6 through days 12, 24, 36, to past day 48. 2. Track A2: Shows observation points marked as white circles starting after day 0, spanning through days 16, 28, 40, and extending past day 48. 3. Track D1: Shows observation points marked as white circles starting near day 3, spanning through days 14, 26, 38, and extending past day 48. 4. Track D2: Shows observation points marked as white circles starting exactly at day 6, spanning through days 18, 30, 42, and extending past day 48. 5. Track L3: Shows regular sampling points marked as dark squares aligned strictly with the 6-day intervals from day 6 to day 48, representing the harmonised output timeline. The logic encodes that output data generation (L3) is restricted entirely to the overlapping temporal window (days 6 to 48) defined by the common input coverage of the individual ascending and descending tracks (A1, A2, D1, D2), preventing temporal extrapolation outside the shared observation period."
alt="Temporal support and input coverage diagram illustrating the alignment of acquisition geometries and output product timelines. The X-axis represents illustrative time in days, with marked intervals at 6, 12, 18, 24, 30, 36, 42, and 48 days. A shaded central region spans from day 6 to day 48, designated as &#39;Common temporal support&#39; with the annotation &#39;No extrapolation beyond common input coverage&#39;. Five horizontal tracks represent different data series and acquisition tracks: 1. Track A1: Shows observation points marked as white circles extending from before day 6 through days 12, 24, 36, to past day 48. 2. Track A2: Shows observation points marked as white circles starting after day 0, spanning through days 16, 28, 40, and extending past day 48. 3. Track D1: Shows observation points marked as white circles starting near day 3, spanning through days 14, 26, 38, and extending past day 48. 4. Track D2: Shows observation points marked as white circles starting exactly at day 6, spanning through days 18, 30, 42, and extending past day 48. 5. Track L3: Shows regular sampling points marked as dark squares aligned strictly with the 6-day intervals from day 6 to day 48, representing the harmonised output timeline. The logic encodes that output data generation (L3) is restricted entirely to the overlapping temporal window (days 6 to 48) defined by the common input coverage of the individual ascending and descending tracks (A1, A2, D1, D2), preventing temporal extrapolation outside the shared observation period." />

Figure 44: Common six-day temporal grid within the overlapping coverage
of the four geometries illustrated in Figure 43. Circles denote native
acquisition times; squares denote common Ortho epochs. Displacement
amplitudes are omitted.

</div>

Temporal support and input coverage diagram illustrating the alignment
of acquisition geometries and output product timelines. The X-axis
represents illustrative time in days, with marked intervals at 6, 12,
18, 24, 30, 36, 42, and 48 days. A shaded central region spans from day
6 to day 48, designated as “Common temporal support” with the annotation
“No extrapolation beyond common input coverage”.

Five horizontal tracks represent different data series and acquisition
tracks: 1. Track A1: Shows observation points marked as white circles
extending from before day 6 through days 12, 24, 36, to past day 48. 2.
Track A2: Shows observation points marked as white circles starting
after day 0, spanning through days 16, 28, 40, and extending past day
48. 3. Track D1: Shows observation points marked as white circles
starting near day 3, spanning through days 14, 26, 38, and extending
past day 48. 4. Track D2: Shows observation points marked as white
circles starting exactly at day 6, spanning through days 18, 30, 42, and
extending past day 48. 5. Track L3: Shows regular sampling points marked
as dark squares aligned strictly with the 6-day intervals from day 6 to
day 48, representing the harmonised output timeline.

The logic encodes that output data generation (L3) is restricted
entirely to the overlapping temporal window (days 6 to 48) defined by
the common input coverage of the individual ascending and descending
tracks (A1, A2, D1, D2), preventing temporal extrapolation outside the
shared observation period.

Following removal of the EPND-derived North-South LOS contribution, the
East-West and Vertical displacement components are estimated at each
common temporal sample. Any residual North-South contribution is not
resolved by the two-component Ortho inversion.

#### System inversion and quality control

The mathematical formulation below applies following the spatial
aggregation and temporal harmonization of the Calibrated (L2b) data.
Here, an acquisition geometry refers to an independently processed
Calibrated dataset tied to a specific track and viewing direction. For
each valid $100 \times 100\text{ m}$ grid cell and six-day epoch, the
inversion input comprises a single cell-averaged Line-of-Sight (LOS)
displacement value for every eligible acquisition geometry.

##### Observation model

Let $d_{i,t}$ denote the cell-averaged LOS displacement for acquisition
geometry $i$ at epoch $t$ prior to North-South correction. The
corresponding LOS unit vector in the local East–North–Up (ENU)
coordinate frame is:

$$\boldsymbol{\ell}_i = \begin{bmatrix} \ell_{i,E} & \ell_{i,N} & \ell_{i,U} \end{bmatrix}^\mathsf{T}$$

All LOS observations and North–South corrections adhere to the standard
EGMS LOS sign convention and share a common temporal reference frame.

Letting $c_{i,t}^{\text{NS}}$ represent the LOS-projected North–South
correction derived from the EPND model in the preceding step, the
corrected LOS observation used in the inversion is:

$$d_{i,t}^c = d_{i,t} - c_{i,t}^{\text{NS}}$$

(Note: This explicitly references the correction step described above
rather than an additional subtraction.)

The two-component observation equation for geometry $i$ is

$$d_{i,t}^c = \ell_{i,E} e_t + \ell_{i,U} u_t + \varepsilon_{i,t}$$

where $e_t$ and $u_t$ are the East-West and Vertical displacement
components, respectively, and $\varepsilon_{i,t}$ accounts for
measurement noise and residual model error.

For $m_t$ available acquisition geometries available at epoch $t$, the
equations are assembled as

$$\mathbf{d}_t^c = \mathbf{G}_t \mathbf{x}_t + \boldsymbol{\varepsilon}_t, \qquad \mathbf{x}_t = \begin{bmatrix} e_t \\ u_t \end{bmatrix}$$

where row $i$ of the design matrix $\mathbf{G}_t$ is
$[\ell_{i,E} \; \ell_{i,U}]$.

The observation vector contains all geometry-specific observations that
meet the cell and epoch eligibility criteria. For EGMS Ortho processing,
eligibility requires at least one ascending and one descending
acquisition geometry, and the system must satisfy rank condition:

$$\operatorname{rank}(\mathbf{G}_t) = 2$$

Because the EPND model has significantly coarser spatial resolution than
the Ortho grid, its uncertainty may be incorporated into the stochastic
model or quality-control framework; however, in EGMS, no specific
cell-scale covariance construction is prescribed for this correction.

##### Solvability and redundancy

When $m_t = 2$ and $\operatorname{rank}(\mathbf{G}_t) = 2$, the system
is exactly determined. The model fits both observations with zero
residual, leaving no redundancy to identify inconsistent inputs.

When $m_t > 2$, the system becomes overdetermined
(<a href="#fig-45" class="quarto-xref">Figure 45</a>) with $m_t - 2$
degrees of freedom for a full-rank design matrix. These additional
observations provide the redundancy needed to assess the internal
consistency of the LOS measurements against the two-component model.
However, positive redundancy alone does not isolate which acquisition
geometry, if any, contains an error. Additionally, the numerical
conditioning of $\mathbf{G}_t$ must be evaluated, as a solvable yet
poorly conditioned system can lead to unstable East–West and vertical
displacement estimates.

<div id="fig-45">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-3ed7a4e7e2e3b40a75cc7fd1d8526841.png"
style="width:432pt"
data-fig-alt="System architecture and data processing workflow diagram illustrating the European Ground Motion Service (EGMS) two-component observation system and quality-control context. The process flows through the following sequential steps: 1. Input data consists of Corrected Line-of-Sight observations denoted as $\mathbf{d}_t^c$. 2. The observations feed into the two-component observation equation matrix system defined as $\mathbf{d}_t^c = \mathbf{G}_t\mathbf{x}_t + \boldsymbol{\varepsilon}_t$. 3. From this matrix equation, the process branches into two conditional paths based on the number of available acquisition geometries $m_t$ at epoch $t$: - IF $m_t = 2$ AND $\operatorname{rank}(\mathbf{G}_t) = 2$, THEN there is no residual redundancy. - IF $m_t &gt; 2$ AND $\operatorname{rank}(\mathbf{G}_t) = 2$, THEN residual consistency can be assessed. 4. Concurrently or subsequently, the system proceeds to estimate the East-West and Vertical displacement components ($\hat{e}_t, \hat{u}_t$) using an adopted estimator."
alt="System architecture and data processing workflow diagram illustrating the European Ground Motion Service (EGMS) two-component observation system and quality-control context. The process flows through the following sequential steps: 1. Input data consists of Corrected Line-of-Sight observations denoted as $\mathbf{d}_t^c$. 2. The observations feed into the two-component observation equation matrix system defined as $\mathbf{d}_t^c = \mathbf{G}_t\mathbf{x}_t + \boldsymbol{\varepsilon}_t$. 3. From this matrix equation, the process branches into two conditional paths based on the number of available acquisition geometries $m_t$ at epoch $t$: - IF $m_t = 2$ AND $\operatorname{rank}(\mathbf{G}_t) = 2$, THEN there is no residual redundancy. - IF $m_t &gt; 2$ AND $\operatorname{rank}(\mathbf{G}_t) = 2$, THEN residual consistency can be assessed. 4. Concurrently or subsequently, the system proceeds to estimate the East-West and Vertical displacement components ($\hat{e}_t, \hat{u}_t$) using an adopted estimator." />

Figure 45: , Two-component observation system and quality-control
context.

</div>

System architecture and data processing workflow diagram illustrating
the European Ground Motion Service (EGMS) two-component observation
system and quality-control context. The process flows through the
following sequential steps: 1. Input data consists of Corrected
Line-of-Sight observations denoted as $\mathbf{d}_t^c$. 2. The
observations feed into the two-component observation equation matrix
system defined as
$\mathbf{d}_t^c = \mathbf{G}_t\mathbf{x}_t + \boldsymbol{\varepsilon}_t$.
3. From this matrix equation, the process branches into two conditional
paths based on the number of available acquisition geometries $m_t$ at
epoch $t$: - IF $m_t = 2$ AND $\operatorname{rank}(\mathbf{G}_t) = 2$,
THEN there is no residual redundancy. - IF $m_t > 2$ AND
$\operatorname{rank}(\mathbf{G}_t) = 2$, THEN residual consistency can
be assessed. 4. Concurrently or subsequently, the system proceeds to
estimate the East-West and Vertical displacement components
($\hat{e}_t, \hat{u}_t$) using an adopted estimator.

##### Estimation model

Let

$$\mathbf{r}_t(\mathbf{x}) = \mathbf{d}_t^c - \mathbf{G}_t \mathbf{x}$$

be the residual vector. A weighted least-squares estimate is obtained
via

$$\hat{\mathbf{x}}_t = \arg\min_{\mathbf{x}} \, \mathbf{r}_t(\mathbf{x})^\mathsf{T} \mathbf{P}_t \mathbf{r}_t(\mathbf{x})$$

where $\mathbf{P}_t$ is a symmetric positive-definite observation weight
matrix. Setting $\mathbf{P}_t = \mathbf{I}$ yields the unweighted
solution. When a priori weighting is applied, $\mathbf{P}_t$ encodes the
expected relative precision, or inverse covariance, of the
geometry-specific input observations, independently of the post-fit
residuals. The detailed construction of an optional weight or covariance
model is implementation-specific and is not prescribed in this section.

For overdetermined cases, a robust residual loss may be applied to
reduce sensitivity to isolated gross errors. One component-wise, scaled
formulation is

$$\hat{\mathbf{x}}_t = \arg\min_{\mathbf{x}} \sum_{i=1}^{m_t} \rho\left(\frac{r_{i,t}(\mathbf{x})}{s_{i,t}}\right)$$

where $\rho(\cdot)$ denotes the selected loss function and $s_{i,t} > 0$
is the adopted scale or uncertainty normalisation, expressed in the same
units as the LOS residuals. For a power-loss formulation with $p > 0$,

$$\rho(z) = |z|^p$$

The estimator class, its applicable parameters (including $p$ for an
$L_p$ norm formulation) and the residual normalisation scheme may vary
depending on data sources and available prior noise statistics.

In EGMS, two possible strategies have been chosen for the component-wise
formulation above:

- **$p = 2$ - Diagonal Weighted Least Squares:** Weights are set
  inversely proportional to the estimated noise variance
  ($s_{i,t}^{-2} = \sigma_{i,t}^{-2}$);
- **$p = 1$ - Least Absolute Deviations:** Employs a weighted mean
  absolute error formulation. This $L_1$ norm offers greater robustness
  than $L_2$, providing better resilience against potential gross errors
  such as phase unwrapping anomalies in input datasets.

It should be noted that, although the solution is not implemented
identically across all four EGMS processing chains, estimates derived
from $L_1$-norm and $L_2$-norm formulations are virtually identical
whenever measurement errors are nearly Gaussian.

##### Quality control

Quality control (QC) for the decomposition evaluates the availability of
required ascending and descending observations, the rank and
conditioning of the geometry matrix, and the consistency of contributing
Line-of-Sight (LOS) observations in overdetermined systems.

The post-fit residual vector is defined as

$$\hat{\mathbf{r}}_t = \mathbf{d}_t^c - \mathbf{G}_t \hat{\mathbf{x}}_t$$

Regardless of whether an $L_1$ or $L_2$ norm is used for estimation,
residual magnitudes are evaluated against the adopted observation
precision (or residual scale) and standard QC criteria. A large residual
does not automatically imply an erroneous Calibrated measurement.
However, such behaviour is flagged as a potential input, processing, or
model inconsistency under the applicable EGMS QC procedure.

Small, uncorrelated residuals generally indicate high internal
consistency among the input geometries and successful decomposition.
Conversely, persistent or spatially coherent clusters of large residuals
typically point to physical or modelling limitations—such as unmodeled
North–South deformation, localized phase unwrapping errors, or
atmospheric phase screen (APS) residuals in one of the contributing
tracks.

Following data inversion, both the estimated components
and—crucially—their post-fit residuals undergo standard QC evaluation.
If a processing error is identified, the affected Calibrated input must
be corrected at the source and re-propagated to the dependent Ortho
product. Ultimately, all resulting Ortho deliverables must strictly
conform to the EGMS product definition and satisfy all agreed quality
requirements and acceptance thresholds.

### Updates

While multiple theoretically sound strategies exist for updating InSAR
datasets, selecting the EGMS methodology was guided by user needs and
practical utility rather than absolute theoretical superiority.
Consequently, this section focuses specifically on the EGMS update
workflow rather than general updating methodologies.

Given the unprecedented scale of EGMS, periodic updates introduce unique
technical challenges that require tailored solutions.

#### Update of Basic products

The update procedure for EGMS Basic data is driven by three primary
operational requirements:

- **Enabling Rapid Detection of Recent Motion:** Shorter time series
  provide higher sensitivity to recent, short-term ground deformation,
  whereas longer time series tend to smooth out localized temporal
  transients while providing higher long-term velocity precision.
- **Maintaining High Measurement Point (MP) Density:** Few scattering
  points maintain temporal coherence over extended multi-year periods.
- **Identifying Newly Coherent MPs:** Conversely, points that become
  coherent only recently may fail quality thresholds if their historical
  incoherent phase history is averaged into the dataset.

To balance these requirements, a 5-year sliding temporal window is
applied for all EGMS updates
(<a href="#fig-46" class="quarto-xref">Figure 46</a>). For each annual
update, images from the oldest year of the previous processing window
are dropped, and images from the most recent year are added.

MP are identified independently for each update. Consequently, new MPs
can enter the database, while existing MPs from previous releases may be
removed if their time series no longer meet quality criteria. Notably,
MPs removed in a given release can be re-established in future updates
while retaining their unique persistent identifiers.

All time-series parameters, spatial reference frames, and virtual
temporal reference points are re-evaluated for each new update window.
The complete list of acquisition images used for displacement estimation
is recorded in the XML metadata file associated with each deliverable.

<div id="fig-46">

<img
src="European_Ground_Motion_Service_Algorithm_Theoretical_Basis_Document_v5-media/img-d81369fe02186ab158f06293111d4ede.png"
style="width:430pt"
data-fig-alt="Conceptual process diagram illustrating dataset updating strategies for European Ground Motion Service (EGMS) Interferometric Synthetic Aperture Radar (InSAR) time-series data. The diagram shows a temporal axis (horizontal green arrow) and a data value axis (vertical green arrow) with a sequence of green triangular data points representing temporal measurements or observation epochs. Four sequential, overlapping update periods are represented by coloured rectangular bounding boxes and corresponding double-ended horizontal block arrows: 1. Update #1 (green box and arrow) covers the initial segment of the time series, encompassing the first major group of observation epochs. 2. Update #2 (blue box and arrow) shifts forward in time, partially overlapping with the second half of Update #1. 3. Update #3 (yellow box and arrow) shifts further forward, overlapping with Update #2. 4. Update #4 (purple box and arrow) covers the final temporal segment, overlapping with the latter portion of Update #3. The logic of the diagram encodes that dataset updates in the EGMS processing chain are executed using rolling or overlapping temporal windows. If an update cycle is performed, data points within the designated update window (e.g., Update #1, #2, #3, or #4) are re-processed or jointly inverted, while ensuring temporal continuity across the overlapping boundaries between consecutive update intervals."
alt="Conceptual process diagram illustrating dataset updating strategies for European Ground Motion Service (EGMS) Interferometric Synthetic Aperture Radar (InSAR) time-series data. The diagram shows a temporal axis (horizontal green arrow) and a data value axis (vertical green arrow) with a sequence of green triangular data points representing temporal measurements or observation epochs. Four sequential, overlapping update periods are represented by coloured rectangular bounding boxes and corresponding double-ended horizontal block arrows: 1. Update #1 (green box and arrow) covers the initial segment of the time series, encompassing the first major group of observation epochs. 2. Update #2 (blue box and arrow) shifts forward in time, partially overlapping with the second half of Update #1. 3. Update #3 (yellow box and arrow) shifts further forward, overlapping with Update #2. 4. Update #4 (purple box and arrow) covers the final temporal segment, overlapping with the latter portion of Update #3. The logic of the diagram encodes that dataset updates in the EGMS processing chain are executed using rolling or overlapping temporal windows. If an update cycle is performed, data points within the designated update window (e.g., Update #1, #2, #3, or #4) are re-processed or jointly inverted, while ensuring temporal continuity across the overlapping boundaries between consecutive update intervals." />

Figure 46: Basic data. Updates policy. A 5-year sliding window is used
to select the data.

</div>

Conceptual process diagram illustrating dataset updating strategies for
European Ground Motion Service (EGMS) Interferometric Synthetic Aperture
Radar (InSAR) time-series data. The diagram shows a temporal axis
(horizontal green arrow) and a data value axis (vertical green arrow)
with a sequence of green triangular data points representing temporal
measurements or observation epochs.

Four sequential, overlapping update periods are represented by coloured
rectangular bounding boxes and corresponding double-ended horizontal
block arrows: 1. Update \#1 (green box and arrow) covers the initial
segment of the time series, encompassing the first major group of
observation epochs. 2. Update \#2 (blue box and arrow) shifts forward in
time, partially overlapping with the second half of Update \#1. 3.
Update \#3 (yellow box and arrow) shifts further forward, overlapping
with Update \#2. 4. Update \#4 (purple box and arrow) covers the final
temporal segment, overlapping with the latter portion of Update \#3.

The logic of the diagram encodes that dataset updates in the EGMS
processing chain are executed using rolling or overlapping temporal
windows. If an update cycle is performed, data points within the
designated update window (e.g., Update \#1, \#2, \#3, or \#4) are
re-processed or jointly inverted, while ensuring temporal continuity
across the overlapping boundaries between consecutive update intervals.

#### Update of Calibrated and Ortho products

Calibrated (L2b) products are derived from Basic (L2a) datasets by
applying a calibration model that affects neither the set of SAR images
used for displacement estimation nor the length of the time series. As a
result, the update schedule and 5-year sliding window for Calibrated
products strictly track those of the underlying Basic data.

Ortho (L3) products are subsequently generated from Calibrated
observations using the two-component decomposition method described in
<a href="#sec-ortho-products" class="quarto-xref">Section 3.5.3</a>.
Consequently, Ortho updates do not require independent temporal
filtering; they cascade automatically from each new release of Basic and
Calibrated data. This hierarchical dependency ensures complete temporal
and spatial consistency across all EGMS product levels.

# Quality control and production verification

> [!NOTE]
>
> Quality checks, product harmonisation, and quality management
> protocols are subjects belonging to other EGMS documents that are
> dedicated to the subject. For more information, the reader is referred
> to the Quality Assurance and Control report.

# Recognized technical issues

This section synthesizes the primary technical challenges encountered
during EGMS data generation. Processing scientific data at this scale
exposed key systemic vulnerabilities across four core domains: data
management, algorithmic robustness, computational scalability, and
quality assurance.

Documenting these challenges provides valuable lessons for deploying and
maintaining continental-scale scientific data pipelines:

- **Continental-Scale InSAR Processing as a Systemic Stress Test:**
  Running Interferometric Synthetic Aperture Radar (InSAR) workflows
  across an entire continent subjects processing pipelines to extreme
  demands, requiring highly scalable compute infrastructure and robust
  data management to handle massive data volumes.
- **The Inevitability of Low-Probability Defects in Large-Scale
  Processing:** In large-scale processing, even ultra-rare edge cases
  (e.g., a 0.1% defect rate) inevitably manifest across thousands of
  deliverables, impacting vast geographic areas. Thorough
  testing—including comprehensive backward-compatibility checks—is
  essential to mitigate these systemic risks.
- **Maintaining Processing Chain Stability for Enhanced Reliability:**
  System stability is paramount to producing reliable results.
  Minimizing pipeline changes reduces unnecessary variability and
  ensures consistent long-term continental analysis.
- **Prioritizing Operational Robustness Over Experimental Approaches:**
  Operational production pipelines must prioritize stability over
  experimental techniques. Decoupling R&D from live production prevents
  non-deterministic behaviour, reduces risk, and maintains delivery
  schedules.
- **Emphasis on Comprehensive Quality Control Procedures:**
  Comprehensive and automated QC measures are indispensable for
  identifying and rectifying data anomalies before delivery, ensuring
  high accuracy and user trust.
- **Facilitating Data Dissemination and User Education for Optimal Data
  Utilization:** Given the inherent complexity of InSAR products,
  delivering clear documentation, tutorials, and support resources is
  critical to prevent misinterpretation and help end-users avoid common
  pitfalls.

# Terms of use and product technical support

## Terms of use

The Terms of Use for the product(s) described in this document,
acknowledge that:

“Free, full and open access to the products and services of the
Copernicus Land Monitoring Service is made on the conditions that:

1.  When distributing or communicating Copernicus Land Monitoring
    Service products and services (data, software scripts, web services,
    user and methodological documentation and similar) to the public,
    users shall inform the public of the source of these products and
    services and shall acknowledge that the Copernicus Land Monitoring
    Service products and services were produced “with funding by the
    European Union”.
2.  Where the Copernicus Land Monitoring Service products and services
    have been adapted or modified by the user, the user shall clearly
    state this.
3.  Users shall make sure not to convey the impression to the public
    that the user’s activities are officially endorsed by the European
    Union.

The user has all intellectual property rights to the products he/she has
created based on the Copernicus Land Monitoring Service products and
services.” [^7]

## Citation

When planning to publish a publication (scientific, commercial, etc.),
it shall explicitly mention:

“This publication has been prepared using European Union’s Copernicus
Land Monitoring Service information; \<insert all relevant DOI links
here, if applicable\>”[^8]

When developing a product or service using the products or services of
the Copernicus Land Monitoring Service, it shall explicitly mention:

“Generated using European Union’s Copernicus Land Monitoring Service
information; \<insert all relevant DOI links here, if applicable\>”[^9]

When redistributing a part of the Copernicus Land Monitoring Service
(product, dataset, documentation, picture, web service, etc.), it shall
explicitly mention:

“European Union’s Copernicus Land Monitoring Service information;
\<insert all relevant DOI links here, if applicable\>”[^10]

## Product technical support

Product technical support is provided by the product custodian through
[Copernicus Land Monitoring Service
desk](https://land.copernicus.eu/en/contact-service-helpdesk). Product
technical support does not include software specific user support or
general GIS or remote sensing support.

More information on the products can be found on the Copernicus Land
Monitoring Service website[^11].

# List of abbreviations & acronyms

<div class="tbl-caption">

Table 7 List of acronyms

</div>

| Acronym | Definition |
|----|----|
| AOI | Area Of Interest |
| APS | Atmospheric Phase Screen |
| CLC | CORINE Land Cover |
| CORINE | Coordination of Information on the Environment |
| CPU | Central Processing Unit |
| CRS | Coordinate Reference System |
| DEM | Digital Elevation Model |
| DInSAR | Differential Interferometric Synthetic Aperture Radar |
| DS | Distributed Scatterer |
| ECMWF | European Centre for Medium-Range Weather Forecasts |
| EEA | European Environment Agency |
| EGMS | European Ground Motion Service |
| EPN | EUREF Permanent Network |
| EPND | EUREF Permanent Network Densification |
| ERA5 | Fifth Generation ECMWF Atmospheric Reanalysis |
| ESD | Enhanced Spectral Diversity |
| ETRF2000 | European Terrestrial Reference Frame 2000 |
| ETRS89 | European Terrestrial Reference System 1989 |
| EUDV | European Dense Velocities |
| EUREF | Reference Frame Sub-Commission for Europe |
| GNSS | Global Navigation Satellite System |
| GRD | Ground Range Detected |
| HH, VV, HV, VH | Horizontal-Horizontal, Vertical-Vertical, Horizontal-Vertical, Vertical-Horizontal |
| InSAR | Interferometric Synthetic Aperture Radar |
| IPE | InSAR Processing Entity |
| IRF | Impulse Response Function |
| IW | Interferometric Wide Swath |
| LAEA | Lambert Azimuthal Equal Area projection |
| LOS | Line Of Sight |
| MODIS | Moderate Resolution Imaging Spectrometer |
| MP | Measurement Point |
| NGL | Nevada Geodetic Laboratory |
| NWM | Numerical Weather Model |
| PDGS | Payload Data Ground Segment |
| POD | Precise Orbit Determination |
| PRF | Pulse Repetition Frequency |
| PS | Persistent Scatterer |
| PSC | Persistent Scatterer Candidate |
| PSI | Persistent Scatterer Interferometry |
| RADAR | Radio Detection And Ranging |
| RMSE | Root Mean Square Error |
| SAR | Synthetic Aperture Radar |
| SBAS | Small Baseline Subset |
| SCE | Snow Cover Extent |
| SCR | Signal to Clutter Ratio |
| SLC | Single Look Complex |
| SNR | Signal to Noise Ratio |
| TOPS | Terrain Observation with Progressive Scan |
| USGS | United States Geological Survey |
| WAP | Wide Area Processing |
| WGS84 | World Geodetic System 1984 |

# Glossary of terms

<div class="tbl-caption">

Table 8 Glossary of terms

</div>

| Term | Definition |
|----|----|
| Orbit state vectors | Orbit state vectors are used to describe a satellite's location in its orbit, in space. They are made up of Cartesian vectors of position and velocity which uniquely determine the position and the trajectory of the spacecraft at a specific moment. |
| Phase unwrapping | In SAR interferometry, it is the process of 'unravelling' the correct number of 360-degree phase cycles to arrive at a precise estimation of the real displacement of the target (in the line of sight). |
| Point scatterer | Objects that behave as pointwise radar targets. Typically, point scatterers exhibit a strong phase stability, persisting throughout nearly all images in a multi-temporal dataset (e.g., urban areas, anthropic activities). |
| Pulse | A short burst of electromagnetic radiation transmitted by the radar. Also described as a group of waves with a distribution confined to a short interval of time. The resolution that may be achieved by a radar sensor in range direction is determined by the bandwidth of the original pulse, rather than its duration, thanks to compression techniques. |
| Pulse repetition frequency | Rate of recurrence of the pulses transmitted by a radar, directly affects the resolution in azimuth direction. |
| Range | Range is the line-of-sight distance between the radar and each illuminated scatterer (target). In SAR usage, the term is applied to the dimension of an image perpendicular to the line of flight of the radar (azimuth). |
| Range resolution | Resolution characteristic of the range dimension (orthogonal to azimuth), usually applied to the image domain, either in the slant range plane or in the ground range plane. Range resolution is fundamentally determined by the system bandwidth. |
| Reference frame | A coordinate-based system used to locate geographical entities and involving a specific Earth model. In EGMS, the coordinate reference system is ETRS89-LAEA Europe. |
| Revisiting time | The interval of time in which it is capable to acquire an image of the same area with the same geometric configuration (and hence the same electromagnetic properties). The revisiting time is dependent by the orbits followed by the SAR system, and it may vary from a few days to a few weeks. |
| Signal noise | Any unwanted or contaminating signal competing with the desired signal (e.g., thermal noise, quantization noise, etc.). The relative amount of additive noise is described by the signal-to-noise ratio (SNR), equal to the ratio of the power of signal and the power of the noise. |
| Single Look Complex | Single Look Complex (SLC) image data are low-level SAR data where both amplitude and phase are preserved. SLC format SAR data are the basic input for InSAR processing. Contrary to multi-look SAR images, no spatial or temporal averaging or smoothing is performed, and data are provided at the highest resolution compatible with the radar system at hand. |
| Spatial resolution | The minimum-size feature that can be discerned by the system. In practice, this is determined by the radar bandwidth in range and the antenna pattern in azimuth. For Sentinel-1 IW swath images, the resolution is ~20 m in azimuth by ~5 m in ground-range, while pixel spacing is ~14 m in azimuth by ~3.5 m in ground range. |
| Speckle | A granular interference that inherently exists in any coherent sensor, originating from the coherent sum of the radar returns associated with the elementary scattering centers within a resolution cell. |
| Swath | The width of an imaged scene in the range dimension, measured in either ground range or slant range. |
| Synthetic Aperture Radar (SAR) | A 'Synthetic Aperture Radar' is a coherent system that uses the motion of the sensor, in our case an orbiting satellite, to synthesize a large antenna, and thus improve spatial resolution in the flight direction (azimuth) to a useful degree. A SAR system emits pulses of microwave energy and records both the amplitude and phase of the echoed signal, hence recovering information about the target reflectivity and changes in its distance from the sensor (to within integer multiples of the system wavelength). |
| Temporal baseline | The time in days separating the two SAR acquisitions used to make an interferogram. |
| Temporal distribution (of SAR data acquisitions) | The total number, and distribution over time, of the SAR acquisitions processed to produce the InSAR result under analysis. A regular and dense distribution of acquisitions is preferred for higher quality results. Note that Sentinel-1 data are nominally acquired every six days over Europe. |
| Temporal resolution / acquisition-rate / sampling | Temporal resolution relates to the rate at which the Sentinel-1 mission, with two satellites flying 180 degrees apart, re-acquires imagery over the same place. Each satellite acquires repeat data every 12 days, and so together, acquisitions over the same place are made every 6 days. |
| Time series data | A time series is a series of data points indexed in time order. An InSAR time series relates to a single measurement point and shows the displacement of that point over time according to each SAR image, and with respect to a spatio-temporal reference (InSAR data are relative). The reference in space can be represented by a selected measurement point in the dataset, or by a virtual reference point, whose time series is obtained performing specific statistical analysis on the data. The average velocity of each measurement point can be easily derived from the time series of measurements for each point. Time series data are useful in revealing deviations from the average velocity, e.g., accelerations, and assist in understanding motion trends and evolution. |

# References

## Methodology

- Ferretti, A., Monti-Guarnieri A., Prati, C., Rocca, F., Massonnet, D.
  (2007a). InSAR Principles: Guidelines for SAR Interferometry
  Processing and Interpretation. ESA Publications, TM-19. ISBN
  92-9092-233-8. Available at:
  http://www.esa.int/About_Us/ESA_Publications
- Ferretti, A. (2014), Satellite InSAR Data, EAGE Publications, ISBN
  9073834716.
- Cumming I.G. and Wong, F.H. (2005). Digital Processing of Synthetic
  Aperture Radar Data: Algorithms and Implementation. Artech House
  Remote Sensing Library. ISBN 1-58053-058-3
- Curlander, J.C., and McDonough, R.N. (1991). Synthetic Aperture Radar:
  Systems and Signal Processing Wiley Series in Remote Sensing and Image
  Processing. ISBN 0-471-85770-X
- NASA Earth Data tutorial
- Alaska SAR Facility tutorial
- SAR Journal tutorial

## Methodology and Workflow

- Ferretti, A., Prati, C. and Rocca, F., 2001. Permanent scatterers in
  SAR interferometry. IEEE Transactions on geoscience and remote
  sensing, 39(1), pp.8-20.
- Ferretti, A., Fumagalli, A., Novali, F., Prati, C., Rocca, F. and
  Rucci, A., 2011. A new algorithm for processing interferometric
  data-stacks: SqueeSAR. IEEE transactions on geoscience and remote
  sensing, 49(9), pp.3460-3470.
- Kampes, B.M. (2006). Radar Interferometry – Persistent Scatterer
  Technique. Springer. ISBN-10 1-4020-4576-X (HB).
- Costantini, M., Falco, S., Malvarosa, F., Minati, F. and Trillo F.
  (2009). Method of persistent scatterer pairs (PSP). and
  high-resolution SAR interferometry. Proc. IEEE International
  Geoscience and Remote Sensing Symposium, Cape Town, South Africa, III,
  904-907.
- Adam, N., Kampes, B. and Eineder, M. (2004). Development of a
  scientific permanent scatterer system: modifications for mixed
  ERS/ENVISAT time series. Proceedings of the 2004 Envisat & ERS
  Symposium, Salzburg, Austria 6-10 September 2004 (ESA SP-572).
- Raucoules D., Bourgine B., de Michele M., Le Cozanet G., Closset L.,
  Bremmer C., Veldkamp, H., Tragheim D., Bateson L., Crosetto M., Agudo
  M., 2007, Persistent Scatterers Interferometry Independent Validation
  and Intercomparison of Results – Final Report, BRGM/RP-55649-FR.
- Werner, C., Wegmuller, U., Strozzi, T. and Wiesmann, A. (2003).
  Interferometric point target analysis for deformation mapping. Proc.
  IEEE International Geoscience and Remote Sensing Symposium, Toulouse,
  FranceBerardino, G. Fornaro, R. Lanari, and E. Sansosti, “A new
  algorithm for surface deformation monitoring based on small baseline
  differential interferograms,” IEEE Transactions on Geoscience and
  Remote Sensing, Vol. 40, No. 11, pp. 2375–2383, 2002.
- H. Ansari, F. De Zan and A. Parizzi, “Study of Systematic Bias in
  Measuring Surface Deformation with SAR Interferometry,” in IEEE
  Transactions on Geoscience and Remote Sensing, vol. 59, no. 2,
  pp. 1285-1301, Feb. 2021, doi: 10.1109/TGRS.2020.3003421
- Crosetto, M., Monserrat, O., Cuevas-González, M., Devanthéry, N. and
  Crippa, B., 2016. Persistent scatterer interferometry: A review. ISPRS
  Journal of Photogrammetry and Remote Sensing, 115, pp.78-89.

## Interferometric phase components

- Bamler, R. and Hartl P. (1998). Synthetic Aperture Radar
  Interferometry. Inverse Problems, 14, R1-R54.
- Dzurisin, D. (2006). Volcano Deformation. Springer. ISBN 3-540-42642-6
- Ferretti, A., Monti-Guarnieri A., Prati, C., Rocca, F., Massonnet, D.
  (2007a). InSAR Principles: Guidelines for SAR Interferometry
  Processing and Interpretation. ESA Publications, TM-19. ISBN
  92-9092-233-8. Available at:
  http://www.esa.int/About_Us/ESA_Publications
- Ferretti, A. (2014), Satellite InSAR Data, EAGE Publications, ISBN
  9073834716.
- Hanssen, R.F. (2001). Radar Interferometry: Data Interpretation and
  Error Analysis. Kluwer Academic Publishers. ISBN 0-7923-6945-9
- Rosen, P., Hensley S., Joughin I., Li F., Madsen S.N., Rodriguez E.,
  Goldstein R. (2000). Synthetic Aperture Radar Interferometry.
  Proceedings of the IEEE, 88(3), 333-382

## Pointwise and Distributed Scatterers

- Perissin D. and Ferretti A. (2007). Urban-Target Recognition by Means
  of Repeated Spaceborne SAR Images. IEEE Transactions on Geoscience and
  Remote Sensing, 45(12), pp. 4043-4058.
- H. Ansari, F. De Zan and A. Parizzi (2021), “Study of Systematic Bias
  in Measuring Surface Deformation with SAR Interferometry,” in IEEE
  Transactions on Geoscience and Remote Sensing, vol. 59, no. 2,
  pp. 1285-1301, Feb. 2021, doi: 10.1109/TGRS.2020.3003421.
- Hooper, A. (2008). A multi-temporal InSAR method incorporating both
  persistent scatterer and small baseline approaches. Geophysical
  Research Letters, 35, p. L16 302. doi:10.1029/2008GL03465
- Ferretti, A., Fumagalli, A., Novali, F., Prati, C., Rocca, F. and
  Rucci, A., 2011. A new algorithm for processing interferometric
  data-stacks: SqueeSAR. IEEE transactions on geoscience and remote
  sensing, 49(9), pp.3460-3470.

## A Generic Multi-Interferogram InSAR Processor

- Adam, N. (2019). Methodology of a Troposphere Effect Mitigation
  Processor for SAR Interferometry. IEEE Journal of Selected Topics in
  Applied Earth Observations and Remote Sensing, 12(12), 5334-5344.
- Bamler, R., & Eineder, M. (2005). Accuracy of differential shift
  estimation by correlation and split-bandwidth interferometry for
  wideband and delta-k SAR systems. IEEE Geoscience and Remote Sensing
  Letters, 2(2), 151-155.
- P. Prats-Iraola, R. Scheiber, L. Marotti et al., “TOPS Interferometry
  with TerraSAR-X,” IEEE Transactions on Geoscience and Remote Sensing,
  vol. 50, no. 8, pp. 3179–3188, Aug 2012.
- R. Scheiber and A. Moreira, “Coregistration of interferometric SAR
  images using spectral diversity,” IEEE Transactions on Geoscience and
  Remote Sensing, , vol. 38, no. 5, pp. 2179–2191, Sep 2000.
- F. De Zan, “Coherent Shift Estimation for Stacks of SAR Images,” IEEE
  Geoscience and Remote Sensing Letters, vol. 8, no. 6, pp. 1095–1099,
  Nov 2011.
- H. Fattahi, P. Agram, and M. Simons, “A Network-Based Enhanced
  Spectral Diversity Approach for TOPS Time series Analysis,” IEEE
  Transactions on Geoscience and Remote Sensing, vol. 55, no. 2,
  pp.777–786, Feb 2017.

## PS and DS

- Ferretti, A. (2014), Satellite InSAR Data, EAGE Publications, ISBN
  9073834716.
- Ferretti, A., Fumagalli, A., Novali, F., Prati, C., Rocca, F. and
  Rucci, A., 2011. A new algorithm for processing interferometric
  data-stacks: SqueeSAR. IEEE transactions on geoscience and remote
  sensing, 49(9), pp.3460-3470.
- Hooper, A., 2008. A multi‐temporal InSAR method incorporating both
  persistent scatterer and small baseline approaches. Geophysical
  Research Letters, 35(16).
- Berardino, P., Fornaro, G., Lanari, R. and Sansosti, E., 2002. A new
  algorithm for surface deformation monitoring based on small baseline
  differential SAR interferograms. IEEE Transactions on geoscience and
  remote sensing, 40(11), pp.2375-2383.

## Side Lobes Reduction Techniques

- CEOS SAR Calibration Workshop, ESTEC, Noordwijk, Netherlands,
  September 1993.
- Adam, N., Kampes, B. and Eineder, M., 2005, April. Development of a
  scientific permanent scatterer system: Modifications for mixed
  ERS/ENVISAT time series. In Envisat & ERS Symposium (Vol. 572).
- Ferretti, A., Prati, C. and Rocca, F., 2001. Permanent scatterers in
  SAR interferometry. IEEE Transactions on geoscience and remote
  sensing, 39(1), pp.8-20.
- Ferretti, A., Fumagalli, A., Novali, F., Prati, C., Rocca, F. and
  Rucci, A. (2011). A new algorithm for processing interferometric
  data-stacks: SqueeSAR. IEEE Transactions on Geoscience and Remote
  Sensing, 49(9), 3460-3470.
- R. Iglesias and J. J. Mallorqui, (2013), “Side-lobe cancelation in
  DInSAR pixel selection with SVA,” IEEE Geoscience and Remote Sensing
  Letters, vol. 10, no. 4, pp. 667–671.
- Perissin, D., & Rocca, F. (2006). High-accuracy urban DEM using
  permanent scatterers. IEEE Transactions on Geoscience and Remote
  Sensing, 44(11), 3338-3347.
- Hooper, A., Zebker, H., Segall, P. and Kampes, B. (2004). A new method
  for measuring deformation on volcanoes and other natural terrains
  using InSAR persistent scatterers. Geophysical Research Letters, 31,
  L23611, doi:10.1029/2004GL021737

## Generation of differential interferograms

- ESA Manual, 2007 -
  https://earth.esa.int/eogateway/documents/20142/37627/InSAR-Principles-Guidelines-for-SAR-Interferometry-Processing-and-Interpretation.pdf
- Ferretti, A. (2014), Satellite InSAR Data, EAGE Publications, ISBN
  9073834716.
- Hanssen, R.F. (2001). Radar Interferometry: Data Interpretation and
  Error Analysis. Kluwer Academic Publishers. ISBN 0-7923-6945-9
- Kampes, B.M. (2006). Radar Interferometry – Persistent Scatterer
  Technique. Springer. ISBN-10 1-4020-4576-X (HB).

## Phase Unwrapping

- Monti Guarnieri, A. (2003). Using Topography Statistics to Help Phase
  Unwrapping. IEE Proceedings of Radar, Sonar and Navigation, 150(3),
  144-151.
- Chen, C.W. and Zebker, H.A., (2001). Two-dimensional phase unwrapping
  with use of statistical models for cost functions in nonlinear
  optimization. JOSA A, 18(2), pp.338-351.
- Ferretti, A., Monti-Guarnieri A., Prati, C., Rocca, F., Massonnet, D.
  (2007). InSAR Principles: Guidelines for SAR Interferometry Processing
  and Interpretation. ESA Publications, TM-19. ISBN 92-9092-233-8.
  Available at: http://www.esa.int/About_Us/ESA_Publications
- Ghiglia, D.C. and Pritt, M.D. (1998). Two-Dimensional Phase
  Unwrapping: Theory, Algorithms, and Software. John Wiley and Sons.
  ISBN 0-471-24935-1
- Costantini, M. (1998). A novel phase unwrapping method based on
  network programming. Transactions on Geoscience and Remote Sensing,
  36(3), 813-821.

## Atmospheric Denoising

- Zimmerman, D., Pavlik, C., Ruggles, A., & Armstrong, M. P. (1999). An
  experimental comparison of ordinary and universal kriging and inverse
  distance weighting. Mathematical Geology, 31(4), 375-390.

## Generation of Displacement Time Series for Each MP

- Colesanti, C., Ferretti, A., Novali, F., Prati, C. and Rocca, F.
  (2003a). SAR monitoring of progressive and seasonal ground deformation
  using the permanent scatterers technique. IEEE Transactions on
  Geoscience and Remote Sensing, 41(7), 1685-1701.
- Crosetto, M., Monserrat, O., Iglesias, R., & Crippa, B. (2010).
  Persistent scatterer interferometry. Photogrammetric Engineering &
  Remote Sensing, 76(9), 1061-1069.
- Ferretti, A., Prati, C. and Rocca, F. (2000). Nonlinear subsidence
  rate estimation using permanent scatterers in differential SAR
  interferometry. IEEE Transactions on Geoscience and Remote Sensing,
  38(5), 2202-2212.
- Ferretti, A., Prati, C. and Rocca, F. (2001). Permanent Scatterers in
  SAR Interferometry, IEEE Transactions on Geoscience and Remote
  Sensing, 39(1), 8 -20.

## Geocoding

- Small D. and Schubert A., (2019), Guide to Sentinel-1 Geocoding,
  University of Zurich.
- Eineder, M., Minet, C., Steigenberger, P., Cong, X., & Fritz, T.
  (2010). Imaging geodesy— Toward centimetre-level ranging accuracy with
  TerraSAR-X. IEEE Transactions on Geoscience and Remote Sensing, 49(2),
  661-671.
- Ferretti, A., Monti-Guarnieri A., Prati, C., Rocca, F., Massonnet, D.
  (2007). InSAR Principles: Guidelines for SAR Interferometry Processing
  and Interpretation. ESA Publications, TM-19. ISBN 92-9092-233-8.
  Available at: http://www.esa.int/About_Us/ESA_Publications

## Earthquake Catalogue

- Dawson, J., Tregoning, P., (2007) “Uncertainty analysis of earthquake
  source parameters determined from InSAR: A simulation study”. Journal
  of Geophysical Research. Available at:
  https://doi.org/10.1029/2007JB005209

## Processing e-GEOS

- \[1\] Sansosti et al (2006). Geometrical SAR image registration, IEEE
  TGRS, vol. 44, no. 10, pp. 2861-2870, Oct. 2006, doi:
  10.1109/TGRS.2006.875787.
- \[2\] Prats-Iraola et al (2012). TOPS Interferometry with TerraSAR-X,
  IEEE TGRS, vol. 50, no. 8, pp. 3179-3188, Aug. 2012, doi:
  10.1109/TGRS.2011.2178247.
- \[3\] M. Costantini, S. Falco, F. Malvarosa, F. Minati, “A new method
  for identification and analysis of persistent scatterers in series of
  SAR images,” in Proceedings of the IEEE International Geoscience and
  Remote Sensing Symposium (IGARSS ’08), Boston, Ma, USA, 6-11 July
  2008.
- \[4\] M. Costantini, F. Malvarosa, F, Minati, “A general formulation
  for robust and efficient integration of finite differences and phase
  unwrapping on sparse multidimensional domains,” in Proceedings of the
  ESA International Fringe 2009 Workshop, Frascati, Italy,
  Nov.-Dec. 2009.
- \[5\] Costantini et al (2012). A General Formulation for Redundant
  Integration of Finite Differences and Phase Unwrapping on a Sparse
  Multidimensional Domain, IEEE TGRS, vol. 50, no. 3, pp. 758-768, March
  2012, doi: 10.1109/TGRS.2011.2162630.
- \[6\] Gisinger et al (2021). Evaluation of ESA’s Enhanced Timing
  Annotation Dataset (ETAD) for Sentinel-1 – First Results for Ice
  Velocity Monitoring and InSAR Applications in Greenland, Iceland and
  Norway, ESA FRINGE 2021, online event, May 31 - Jun 4, 2021.
- \[7\] M. Costantini, F. Minati, F. Trillo, F. Vecchioli, “Enhanced PSP
  SAR interferometry for analysis of weak scatterers and high definition
  monitoring of deformations over structures and natural terrains,”
  Proc. Int. Geoscience Remote Sensing Symp. (IGARSS), Melbourne,
  Australia, pp. 876 - 879, July 2013.
- \[8\] M. Costantini, S. Falco, F. Malvarosa, F. Minati, F. Trillo, F.
  Vecchioli, “Persistent scatterer pair interferometry: approach and
  application to COSMO-SkyMed SAR data,” IEEE Journal of Selected Topics
  in Applied Earth Observations and Remote Sensing, vol. 7, no. 7,
  pp. 2869-2879, July 2014.

## Processing TRE ALTAMIRA

- Ferretti, A., Prati, C. and Rocca, F. (2001). Permanent Scatterers in
  SAR Interferometry, IEEE Transactions on Geoscience and Remote
  Sensing, 39(1), 8 -20.
- Ferretti, A., Fumagalli, A., Novali, F., Prati, C., Rocca, F. and
  Rucci, A. (2011). A new algorithm for processing interferometric
  data-stacks: SqueeSAR. IEEE Transactions on Geoscience and Remote
  Sensing, 49(9), 3460-3470.
- Ferretti, A., Prati, C. and Rocca, F. (2000). Nonlinear subsidence
  rate estimation using permanent scatterers in differential SAR
  interferometry. IEEE Transactions on Geoscience and Remote Sensing,
  38(5), 2202-2212.
- Ferretti, A., Monti-Guarnieri A., Prati, C., Rocca, F., Massonnet, D.
  (2007a). InSAR Principles: Guidelines for SAR Interferometry
  Processing and Interpretation. ESA Publications, TM-19. ISBN
  92-9092-233-8. Available at:
  http://www.esa.int/About_Us/ESA_Publications

## Processing NORCE

- \[1\] Sansosti et al (2006). Geometrical SAR image registration, IEEE
  TGRS, vol. 44, no. 10, pp. 2861-2870, Oct. 2006, doi:
  10.1109/TGRS.2006.875787.
- \[2\] Prats-Iraola et al (2012). TOPS Interferometry With TerraSAR-X,
  IEEE TGRS, vol. 50, no. 8, pp. 3179-3188, Aug. 2012, doi:
  10.1109/TGRS.2011.2178247.
- \[3\] Marinkovic and Larsen (2017). Building Blocks for Large-Scale
  InSAR Deformation Monitoring, ESA FRINGE 10th International Workshop
  on Advances in the Science and Applications of SAR Interferometry and
  Sentinel-1 InSAR, Helsinki, Jun 5-9, 2017.
- \[4\] Ferretti et al (2001). Permanent Scatterers in SAR
  Interferometry, IEEE TGRS, 39(1), 8 -20.
- \[5\] Costantini et al (2012). A General Formulation for Redundant
  Integration of Finite Differences and Phase Unwrapping on a Sparse
  Multidimensional Domain, IEEE TGRS, vol. 50, no. 3, pp. 758-768, March
  2012, doi: 10.1109/TGRS.2011.2162630.
- \[6\] Gisinger et al (2021). Evaluation of ESA’s Enhanced Timing
  Annotation Dataset (ETAD) for Sentinel-1 – First Results for Ice
  Velocity Monitoring and InSAR Applications in Greenland, Iceland and
  Norway, ESA FRINGE 2021, online event, May 31 - Jun 4, 2021.

## Processing GAF/DLR

- \[Eineder2003\] M. Eineder, “Efficient simulation of SAR
  interferograms of large areas and of rugged terrain,” in IEEE
  Transactions on Geoscience and Remote Sensing, vol. 41, no. 6,
  pp. 1415-1427, June 2003. doi:10.1109/TGRS.2003.811692.
- \[Yague2016\] Yague-Martinez, Nestor and Prats-Iraola, Pau and
  Rodriguez Gonzalez, Fernando and Brcic, Ramon and Shau, Robert and
  Geudtner, Dirk and Eineder, Michael and Bamler, Richard.
  “Interferometric Processing of Sentinel-1 TOPS Data” IEEE Transactions
  on Geoscience and Remote Sensing, 54(04), pp. 2220-2234. IEEE -
  Institute of Electrical and Electronics Engineers.
  doi:10.1109/TGRS.2015.2497902 ISSN 0196-2892, 2016.
- F. De Zan, P. Prats-Iraola and M. Rodriguez-Cassola, “On the
  Dependence of Delta-k Efficiency on Multilooking,” in IEEE Geoscience
  and Remote Sensing Letters, vol. 12, no. 8, pp. 1745-1749, Aug. 2015,
  doi:10.1109/LGRS.2015.2424272.
- Ferretti, A., Prati, C. and Rocca, F. (2001). Permanent Scatterers in
  SAR Interferometry, IEEE Transactions on Geoscience and Remote
  Sensing, 39(1), 8 -20.
- \[Kampes2005\] B. Kampes, “Displacement Parameter Estimation using
  Permanent Scatterer Interferometry. Dissertation,” DLR Research
  Report, doctoral thesis, 2005.
- \[Cong2018\] Cong, Xiaoying and Balss, Ulrich and Rodriguez Gonzalez,
  Fernando and Eineder, Michael (2018) Mitigation of tropospheric delay
  in SAR and InSAR using NWP data: its validation and application
  examples. Remote Sensing, 10(10), Pages 1515-1535. Multidisciplinary
  Digital Publishing Institute (MDPI). doi:10.3390/rs10101515 ISSN
  2072-4292.
- \[Gisinger2020\] C. Gisinger et al., “In-Depth Verification of
  Sentinel-1 and TerraSAR-X Geolocation Accuracy Using the Australian
  Corner Reflector Array,” in IEEE Transactions on Geoscience and Remote
  Sensing, doi:10.1109/TGRS.2019.2961248.
- ECMWF ERA5 Reanalysis dataset:
  https://www.ecmwf.int/en/forecasts/datasets/reanalysis-datasets/era5.
- University of Bern CODE database:
  https://www.aiub.unibe.ch/research/code\_\_\_analysis_center.

## Peculiarities Associated with Wide Area Processing

- De Zan, F., & Guarnieri, A. M. (2006). TOPSAR: Terrain Observation by
  Progressive Scans. Geoscience and Remote Sensing, IEEE Transactions
  on, 44(9), 2352-2360. doi:10.1109/TGRS.2006.873853
- Adam, N., Gonzalez, F.R., Parizzi, A. and Liebhart, W., (2011). Wide
  Area Persistent Scatterer Interferometry. In 2011 IEEE International
  Geoscience and Remote Sensing Symposium (pp. 1481-1484).
- Lanari et al. (2020) Automatic Generation of Sentinel-1 Continental
  Scale DInSAR Deformation Time Series through an Extended P-SBAS
  Processing Pipeline in a Cloud Computing Environment - Remote Sens.
  2020, 12(18), 2961; https://doi.org/10.3390/rs12182961

## Calibration Process

- Farolfi, G., Bianchini, S., & Casagli, N. (2018). Integration of GNSS
  and satellite InSAR data: derivation of fine-scale vertical surface
  motion maps of Po Plain, Northern Apennines, and Southern Alps, Italy.
  IEEE Transactions on Geoscience and Remote Sensing, 57(1), 319-328.
- Del Soldato, M., Confuorto, P., Bianchini, S., Sbarra, P., &
  Casagli, N. (2021). Review of Works Combining GNSS and InSAR in
  Europe. Remote Sensing, 13(9), 1684.
- Parizzi, A., Rodriguez Gonzalez, F., & Brcic, R. (2020). A
  covariance-based approach to merging InSAR and GNSS displacement rate
  measurements. Remote Sensing, 12(2), 300.

## Decomposition Rationale

- Hermann Peifer (2011), About the EEA reference grid – available at
  [EEA Reference
  grid](https://www.eea.europa.eu/en/datahub/datahubitem-view/3c362237-daa4-45e2-8c16-aaadfb1a003b).

[^1]: Sentinel-1 Interferometric Wide Swath (IW) mode:
    <https://sentiwiki.copernicus.eu/web/s1-mission#S1-Mission-Interferometric-Wide-Swath>

[^2]: Copernicus DEM (COP-DEM):
    <https://dataspace.copernicus.eu/explore-data/data-collections/copernicus-contributing-missions/collections-description/COP-DEM>

[^3]: Copernicus Snow Cover Extent (SCE):
    <https://land.copernicus.eu/global/products/sce>

[^4]: CORINE Land Cover 2018 (CLC2018):
    <https://land.copernicus.eu/pan-european/corine-land-cover/clc2018>

[^5]: USGS Earthquake Catalog:
    <https://earthquake.usgs.gov/earthquakes/search/>

[^6]: EUREF Permanent Network Densification (EPND):
    <https://epnd.sgo-penc.hu/>

[^7]: [Copernicus Land Monitoring Service - Data
    policy](https://land.copernicus.eu/en/data-policy)

[^8]: [Copernicus Land Monitoring Service - Data
    policy](https://land.copernicus.eu/en/data-policy)

[^9]: [Copernicus Land Monitoring Service - Data
    policy](https://land.copernicus.eu/en/data-policy)

[^10]: [Copernicus Land Monitoring Service - Data
    policy](https://land.copernicus.eu/en/data-policy)

[^11]: Copernicus Land Monitoring Service: <https://land.copernicus.eu/>
