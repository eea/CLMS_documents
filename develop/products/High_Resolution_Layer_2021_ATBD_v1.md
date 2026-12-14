# High Resolution Layer Imperviousness 2021 - Algorithm Theoretical Basis Document

2025-07-30

- [<span class="toc-section-number">1</span> Executive
  Summary](#executive-summary)
- [<span class="toc-section-number">2</span> Background of the
  document](#background-of-the-document)
  - [<span class="toc-section-number">2.1</span> Scope](#scope)
  - [<span class="toc-section-number">2.2</span> Content and
    structure](#content-and-structure)
- [<span class="toc-section-number">3</span> Project
  Overview](#project-overview)
- [<span class="toc-section-number">4</span> Product Methodology and
  Workflow](#product-methodology-and-workflow)
  - [<span class="toc-section-number">4.1</span> Input data collection
    and pre-processing](#input-data-collection-and-pre-processing)
    - [<span class="toc-section-number">4.1.1</span> Satellite input
      data](#satellite-input-data)
    - [<span class="toc-section-number">4.1.2</span> Sentinel-2-based
      input features](#sentinel-2-based-input-features)
    - [<span class="toc-section-number">4.1.3</span> VHR
      data](#vhr-data)
    - [<span class="toc-section-number">4.1.4</span> Reference
      databases](#reference-databases)
    - [<span class="toc-section-number">4.1.5</span> Other ancillary
      data](#other-ancillary-data)
  - [<span class="toc-section-number">4.2</span> General methods used in
    production](#general-methods-used-in-production)
    - [<span class="toc-section-number">4.2.1</span>
      Pre-processing](#pre-processing)
    - [<span class="toc-section-number">4.2.2</span> Root mean squared
      deviation](#root-mean-squared-deviation)
    - [<span class="toc-section-number">4.2.3</span> Deep
      learning](#deep-learning)
    - [<span class="toc-section-number">4.2.4</span> Aggregation
      methods](#aggregation-methods)
    - [<span class="toc-section-number">4.2.5</span> Intermediate layer:
      Change mask (CHM)](#intermediate-layer-change-mask-chm)
  - [<span class="toc-section-number">4.3</span> Production of the
    Imperviousness Density
    (IMD)](#production-of-the-imperviousness-density-imd)
    - [<span class="toc-section-number">4.3.1</span> Method selection,
      training, and
      prediction](#method-selection-training-and-prediction)
    - [<span class="toc-section-number">4.3.2</span> Mapping of
      Imperviousness Density](#mapping-of-imperviousness-density)
    - [<span class="toc-section-number">4.3.3</span> Mapping of United
      Kingdom in HRL Imperviousness
      2021](#mapping-of-united-kingdom-in-hrl-imperviousness-2021)
  - [<span class="toc-section-number">4.4</span> Production of the
    Impervious Built-Up
    (IBU)](#production-of-the-impervious-built-up-ibu)
    - [<span class="toc-section-number">4.4.1</span> Model training and
      prediction](#model-training-and-prediction)
    - [<span class="toc-section-number">4.4.2</span>
      Post-processing](#post-processing)
  - [<span class="toc-section-number">4.5</span> Change layer
    generation](#change-layer-generation)
    - [<span class="toc-section-number">4.5.1</span> Generation of
      continuous change layers](#generation-of-continuous-change-layers)
    - [<span class="toc-section-number">4.5.2</span> Generation of the
      classified change
      layers](#generation-of-the-classified-change-layers)
    - [<span class="toc-section-number">4.5.3</span> Imperviousness
      Change (IMDC) and Imperviousness Density Change Classified
      (IMCC)](#imperviousness-change-imdc-and-imperviousness-density-change-classified-imcc)
    - [<span class="toc-section-number">4.5.4</span> Impervious Built-Up
      Change (IBUC)](#impervious-built-up-change-ibuc)
  - [<span class="toc-section-number">4.6</span> Derived layers based on
    aggregation](#derived-layers-based-on-aggregation)
    - [<span class="toc-section-number">4.6.1</span> Generation of the
      100m status layers (IMD 2021, SBU
      2021)](#generation-of-the-100m-status-layers-imd-2021-sbu-2021)
    - [<span class="toc-section-number">4.6.2</span> Generation of 100m
      change layers (IMDC 1821, SBUC
      1821)](#generation-of-100m-change-layers-imdc-1821-sbuc-1821)
  - [<span class="toc-section-number">4.7</span> Confidence
    layers](#confidence-layers)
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
- [<span class="toc-section-number">8</span> References](#references)
- [<span class="toc-section-number">9</span> Annex 1 - Cloud mask
  weighting](#annex-1---cloud-mask-weighting)

# Executive Summary

Copernicus is the Earth Observation component of the European Union’s
Space Program. It offers space-based Earth observation and in situ
(non-space) data as well as thematic data products. Copernicus data and
products are freely and openly accessible to its users and six thematic
Copernicus services (atmosphere monitoring, marine environment
monitoring, land monitoring, climate change, emergency management and
security) offer various operational thematic data products and services.

The Copernicus Land Monitoring Service (CLMS) provides geographical
information on land cover and its changes, land use, vegetation state,
water cycle and earth surface energy variables to a broad range of users
in Europe and across the world for various domains and applications.
CLMS is jointly implemented by the European Environment Agency (EEA) and
the European Commission’s Directorate-General Joint Research Centre
(JRC).

The High-Resolution Layer (HRL) Imperviousness is part of the
pan-European CLMS portfolio that currently covers the EEA38+UK
countries. It consists of two products: Imperviousness and Impervious
Built-Up, along with their derived and supporting layers.

All layers contained here are derived from high-resolution optical
satellite image time series (Sentinel-2) via automatic image processing
methods and provide dedicated information on Impervious and Built-Up
surfaces during the reference year 2021 (i.e. status) and detected
dynamics between 2018 and 2021 (i.e. change). The aim of these layers is
to provide reliable status and updates on artificial sealing
characteristics across Europe to facilitate environmental monitoring
applications, regional and transnational analyses and, generally, to
support decision-making that is based on spatial evidence.

This Algorithm Theoretical Basis Document (ATBD) describes and justifies
the algorithms used to generate the HRL Imperviousness 2021 by
describing each element of the processing, allowing users to understand
the details of the products.

# Background of the document

## Scope

The Algorithm Theoretical Basis Document (ATBD) provides in-depth
technical insights and explanations of the underlying methodologies of
HRL Imperviousness 2021. It is intended for users such as data
scientists, developers, and researchers who need a detailed technical
understanding. It does not serve general informational purposes like
describing product characteristics, usage, or support details, these are
covered in the Product User Manual (PUM) instead.

## Content and structure

The document is structured as follows:

- Chapter 3 gives an overview of the project
- Chapter 4 specifies production methodology and its workflows
- Chapter 5 summarizes the recognized technical changes
- Chapter 6 lists the relevant references

# Project Overview

The aim of this HRL Imperviousness 2021 production is the update and
continuity of HRL Imperviousness, the contained Impervious Built-Up and
their respective derived layers for the reference year 2021. A
generalized overview of the products and layers from this production is
given in Figure 1 below. The workflow encompasses data pre-processing,
classification, and postprocessing to ensure the information remains
accurate and relevant.

The technical aspects of the data processing and algorithmic
methodologies used in this project are discussed in detail in the
following chapters. These sections provide comprehensive insights into
the scientific foundations, the computational steps involved, and the
measures taken to maintain robustness and improve the accuracy of the
production of the 2021 reference year.

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-bddc7bfb4adbf4b494fcffc2fe8e56b3.jpeg"
data-fig-alt="Processing workflow and product generation diagram for the Copernicus Land Monitoring Service (CLMS) High-Resolution Layer (HRL) Imperviousness 2021. The workflow consists of four main sequential phases: Input Data, Pre-Processing and Intermediate Layer, Production, and HRL Imperviousness Products. 1. Input Data phase: Utilises multispectral satellite images from Sentinel-2. 2. Pre-Processing and Intermediate Layer phase: Incorporates High-Resolution Layer Imperviousness Density (HRL IMD) 2018 and CORINE Land Cover plus (CLC+) Base Boundaries (BB) 2018/2021, Harmonised Landsat and Sentinel-2 harmonics, auxiliary Building Footprints, and Maximum Normalised Difference Vegetation Index (NDVI) layers. 3. Production phase: Feeds all inputs into core processing modules including machine learning algorithms. 4. HRL Imperviousness Products phase: Generates three main product streams, each with status and change layers: - Impervious Density stream: Produces Impervious Density (ranging from 1% to 100% density in red shading), Impervious Change and Change Support (showing impervious decrease and increase), and Impervious Change Classified and Support (categorised into unchanged non-impervious areas, new cover, loss of cover, unchanged impervious areas, increased impervious density, and decreased impervious density). - Impervious Built-Up stream: Produces Impervious Built-Up (non-built-up vs. built-up in yellow shading), Impervious Built-Up Change and Change Support (showing decrease and increase), and change classification (unchanged non-built-up areas, new cover, loss of cover, unchanged built-up areas, increased built-up density, and decreased built-up density). - Share of Built-Up (SBU) stream: Produces Share of Built-Up (ranging from 1% to 100% in yellow-orange shading), Share of Built-Up Change and Change Support (SBUC decrease vs. SBUC increase), and Share of Built-Up Change Classified and Support (categorised into unchanged non-built-up areas, new cover, loss of cover, unchanged built-up areas, increased built-up density, and decreased built-up density)."
alt="Figure 1: High-level overview of the input-data and final products and layers of HRL Imperviousness 2021" />

Processing workflow and product generation diagram for the Copernicus
Land Monitoring Service (CLMS) High-Resolution Layer (HRL)
Imperviousness 2021. The workflow consists of four main sequential
phases: Input Data, Pre-Processing and Intermediate Layer, Production,
and HRL Imperviousness Products.

1.  Input Data phase: Utilises multispectral satellite images from
    Sentinel-2.
2.  Pre-Processing and Intermediate Layer phase: Incorporates
    High-Resolution Layer Imperviousness Density (HRL IMD) 2018 and
    CORINE Land Cover plus (CLC+) Base Boundaries (BB) 2018/2021,
    Harmonised Landsat and Sentinel-2 harmonics, auxiliary Building
    Footprints, and Maximum Normalised Difference Vegetation Index
    (NDVI) layers.
3.  Production phase: Feeds all inputs into core processing modules
    including machine learning algorithms.
4.  HRL Imperviousness Products phase: Generates three main product
    streams, each with status and change layers:
    - Impervious Density stream: Produces Impervious Density (ranging
      from 1% to 100% density in red shading), Impervious Change and
      Change Support (showing impervious decrease and increase), and
      Impervious Change Classified and Support (categorised into
      unchanged non-impervious areas, new cover, loss of cover,
      unchanged impervious areas, increased impervious density, and
      decreased impervious density).
    - Impervious Built-Up stream: Produces Impervious Built-Up
      (non-built-up vs. built-up in yellow shading), Impervious Built-Up
      Change and Change Support (showing decrease and increase), and
      change classification (unchanged non-built-up areas, new cover,
      loss of cover, unchanged built-up areas, increased built-up
      density, and decreased built-up density).
    - Share of Built-Up (SBU) stream: Produces Share of Built-Up
      (ranging from 1% to 100% in yellow-orange shading), Share of
      Built-Up Change and Change Support (SBUC decrease vs. SBUC
      increase), and Share of Built-Up Change Classified and Support
      (categorised into unchanged non-built-up areas, new cover, loss of
      cover, unchanged built-up areas, increased built-up density, and
      decreased built-up density).

# Product Methodology and Workflow

This chapter describes the applied approaches to derive the HRL
Imperviousness 2021 products in detail. The production of HRL
Imperviousness 2021 combines state-of-the-art image and time-series
analysis techniques to leverage the full potential of the dense
Sentinel-2 time series. While the overall generic production workflow is
based on the process applied in 2018, notable methodological
improvements have been introduced. These enhancements include a refined
approach to classify sealing outlines and built-up areas, distinguishing
this production from the previous HRL Imperviousness 2018 workflow.
Figure 2 below provides a schematic representation of the workflow,
which is further detailed in the subsequent chapters. It effectively
illustrates the full dependency tree of the project. Each component of
the workflow has been carefully designed to maximize the accuracy and
reliability of the derived layers while maintaining a clear topological
order of all processing steps. Subgraphs for target products are
provided and explained in the respective chapters of this document. All
abbreviations used in Figure 2 are described in Table 1 below.

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-bc669753388b389a7d7632ad70129bbe.png"
data-fig-alt="Processing workflow diagram for the High Resolution Layer (HRL) Imperviousness 2021 production, detailing the data inputs, machine learning models, calibration steps, and derived change layers. The sequential process and operational logic are structured as follows: 1. Initial inputs are loaded: IMD_18 (Imperviousness Density 2018), CLCP_18 (CORINE Land Cover Plus / CLC+ 2018), PP_18 (Production Processing/Predictors 2018), and IBUD_21_ref (Impervious Built-Up 2021 reference). 2. Masking and Calibration: - IF IMD_18 AND CLCP_18 are processed through a mask operation, THEN IMD_MSK_18 is generated. - IF IMD_MSK_18 is combined with NDVI_p0_18 (Normalised Difference Vegetation Index) and IMD_18, THEN IMD_calibration is executed to produce calibration parameters. 3. Machine Learning Training and Prediction: - IF PP_18 and IMD_model are processed via UNet training, THEN model predictions generate RIMD_21 (Raw Imperviousness Density 2021) and RIMD_21_sd (Standard Deviation). - IF RIMD_21_sd is normalized with min=0 and max=50, THEN IMDCL is produced. - IF IBUD_21_ref and UNet training inputs (PP_21) are processed, THEN IBUD_model generates RIBUD_21 and RIBUD_21_sd. - IF RIBUD_21 is rescaled with min=10 and max=90, THEN IBUD_21 is produced. IF threshold th=0 is applied to IBUD_21, THEN IBU_21 (Impervious Built-Up 2021) is generated. 4. Canopy Height Model (CHM) Processing: - IF RMSD_18_21 (Root Mean Square Difference) and NDVI_p0_21 are processed, THEN CHM_raw is generated. IF thresholding is applied where lower_th=97 and upper_th=99, and a sieve operation with n=8 is executed, THEN CHM is produced. 5. Final Product Generation and Application of Calibration: - IF RIMD_21, CLCP_21, IMD_MSK_21, and IMD_calibration are processed, THEN apply_calibration generates IMD_21 (Imperviousness Density 2021). 6. Aggregation and Resampling: - IMD_18, IMD_21, CHM, and IBU_21 undergo aggregate_mean with resolution=r to produce IMD_18_resampled, IMD_21_resampled, CHM_resampled, and IBU_21_mean. - IBU_21 undergoes aggregate_mean with resolution=100 to produce SBU_21 (Small Built-Up). - IBU_21 undergoes aggregate_max with th=0 to produce IBU_21_resampled. 7. Continuous Change and Support Change Analysis: - IF IMD_18_resampled, IMD_21_resampled, and CHM_resampled are processed, THEN change_continuous generates IMDC (Imperviousness Density Change). - IF IMD_18_resampled, IMD_21_resampled, CHM_resampled, and IBU_18_mean/IBU_21_mean are processed, THEN change_continuous_support generates IMDCS (Imperviousness Density Change Support). - IF IBU_18_mean, IBU_21_mean, and CHM_resampled are processed, THEN change_continuous generates IBUDC (Impervious Built-Up Density Change) and change_continuous_support generates IBUDCS. 8. Final Classification and Sub-Products: - IMDC produces IMCC (Imperviousness Mean Change Classification) and IMCC_resampled via classify_change. - IMDCS produces IMCCS and IMCCS_resampled via classify_change. - IBUDC produces IBUC via classify_change. - IBUDCS produces SBUC (aggregate mean change with resolution=100) and IBUCS (classify_change). SBUC leads to SBCC via classify_change. IBUCS leads to SBUCS (aggregate mean change with resolution=100) which leads to SBUCCS via classify_change."
alt="Figure 2: The HRL Imperviousness 2021 processing graph including all interim and final layers created during the processing" />

Processing workflow diagram for the High Resolution Layer (HRL)
Imperviousness 2021 production, detailing the data inputs, machine
learning models, calibration steps, and derived change layers.

The sequential process and operational logic are structured as
follows: 1. Initial inputs are loaded: IMD_18 (Imperviousness Density
2018), CLCP_18 (CORINE Land Cover Plus / CLC+ 2018), PP_18 (Production
Processing/Predictors 2018), and IBUD_21_ref (Impervious Built-Up 2021
reference). 2. Masking and Calibration: - IF IMD_18 AND CLCP_18 are
processed through a mask operation, THEN IMD_MSK_18 is generated. - IF
IMD_MSK_18 is combined with NDVI_p0_18 (Normalised Difference Vegetation
Index) and IMD_18, THEN IMD_calibration is executed to produce
calibration parameters. 3. Machine Learning Training and Prediction: -
IF PP_18 and IMD_model are processed via UNet training, THEN model
predictions generate RIMD_21 (Raw Imperviousness Density 2021) and
RIMD_21_sd (Standard Deviation). - IF RIMD_21_sd is normalized with
min=0 and max=50, THEN IMDCL is produced. - IF IBUD_21_ref and UNet
training inputs (PP_21) are processed, THEN IBUD_model generates
RIBUD_21 and RIBUD_21_sd. - IF RIBUD_21 is rescaled with min=10 and
max=90, THEN IBUD_21 is produced. IF threshold th=0 is applied to
IBUD_21, THEN IBU_21 (Impervious Built-Up 2021) is generated. 4. Canopy
Height Model (CHM) Processing: - IF RMSD_18_21 (Root Mean Square
Difference) and NDVI_p0_21 are processed, THEN CHM_raw is generated. IF
thresholding is applied where lower_th=97 and upper_th=99, and a sieve
operation with n=8 is executed, THEN CHM is produced. 5. Final Product
Generation and Application of Calibration: - IF RIMD_21, CLCP_21,
IMD_MSK_21, and IMD_calibration are processed, THEN apply_calibration
generates IMD_21 (Imperviousness Density 2021). 6. Aggregation and
Resampling: - IMD_18, IMD_21, CHM, and IBU_21 undergo aggregate_mean
with resolution=r to produce IMD_18_resampled, IMD_21_resampled,
CHM_resampled, and IBU_21_mean. - IBU_21 undergoes aggregate_mean with
resolution=100 to produce SBU_21 (Small Built-Up). - IBU_21 undergoes
aggregate_max with th=0 to produce IBU_21_resampled. 7. Continuous
Change and Support Change Analysis: - IF IMD_18_resampled,
IMD_21_resampled, and CHM_resampled are processed, THEN
change_continuous generates IMDC (Imperviousness Density Change). - IF
IMD_18_resampled, IMD_21_resampled, CHM_resampled, and
IBU_18_mean/IBU_21_mean are processed, THEN change_continuous_support
generates IMDCS (Imperviousness Density Change Support). - IF
IBU_18_mean, IBU_21_mean, and CHM_resampled are processed, THEN
change_continuous generates IBUDC (Impervious Built-Up Density Change)
and change_continuous_support generates IBUDCS. 8. Final Classification
and Sub-Products: - IMDC produces IMCC (Imperviousness Mean Change
Classification) and IMCC_resampled via classify_change. - IMDCS produces
IMCCS and IMCCS_resampled via classify_change. - IBUDC produces IBUC via
classify_change. - IBUDCS produces SBUC (aggregate mean change with
resolution=100) and IBUCS (classify_change). SBUC leads to SBCC via
classify_change. IBUCS leads to SBUCS (aggregate mean change with
resolution=100) which leads to SBUCCS via classify_change.

<div class="tbl-caption">

Table 1: Abbreviations and short description of all interim and final
layers

</div>

|  |  |  |
|----|----|----|
| Abbreviation | Description | Type |
| CHM | Refined change mask with sieving applied | Change detection input |
| CHM_raw | Threshold RMSD_18_21 to create a change mask | Change detection (interim) |
| CHM_resampled | Aggregated version of the change mask (mean | Change detection input |
|  | aggregation) |  |
| CLCP_18 | CLCplus Backbone 2018 | Reference |
| CLCP_21 | CLCplus Backbone 2021 | Reference |
| IBU_18 | 2018 built-up (binary) | Reference |
| IBU_18_mean | Aggregated version of the binary built-up 2018 | Reference |
|  | (mean) |  |
| IBU_21 | Impervious Built-Up | Status, final output (10m) |
| IBU_21_mean | Mean aggregation of IBU_21 to lower resolution | Interim layer |
| IBUC | Impervious Built-Up Change | Classified change, final output |
|  |  | (20m) |
| IBUCL | Confidence layer for Impervious Built-Up | Confidence, final output (10m) |
| IBUCS | Impervious Built-Up Change Support layer | Classified change, final output |
|  |  | (20m) |
| IBUD_21 | Calibrated built-up-densities derived from raw | Interim layer |
|  | predictions |  |
| IBUD_21_ref | Reference built-up density | Reference |
| IBUD_21_resampled | Aggregate mean of IBUD to lower resolution | Interim layer |
| IBUD_model | Model coefficients for the U-NET model used to | Model coefficients |
|  | predict built-up degree |  |
| IBUDC | Continuous change of built-up degrees | Continuous change |
| IBUDC_resampled | Aggregate mean of IBUDC to lower resolution | Continuous change |
| IBUDCS | Continuous change support of built-up degrees | Continuous change |
| IBUDCS_resampled | Aggregate mean of IBUDCS to lower resolution | Continuous change |
| IMCC | Imperviousness Change Classified | Final output (20m) |
| IMCC_resampled | Classify change using IMDC_resampled | Change using |
| IMCCS | Imperviousness Change Classified Support layer | Final output (20m |
| IMCCS_resampled | Classify change support using IMDCS_resampled | Change support |
| IMD_18 | 2018 Imperviousness Density | Reference |
| IMD_21 | Imperviousness Density | Status, final output (10m) |
| IMD_21_resampled | Imperviousness Density, 100m | Status, final output (100m) |
| IMD_MSK_18 | Mask IMD_18 and CLCP_18 for 2021 | Binary mask |
|  | imperviousness density calibration |  |
| IMD_MSK_21 | Mask RIMD_21 and CLCP_21 for 2021 | Binary mask |
|  | imperviousness density calibration |  |
| IMD_calibration | Calibration coefficients to map NDVI to IMD | Calibration Coefficients (NDVI |
|  |  | vs IMD) |
| IMD_model | Model coefficients for the U-NET model used to | Model coefficients |
|  | predict imperviousness density |  |
| IMDC | Calculate continuous change of imperviousness | Continuous change |
|  | density |  |
| IMDC_resampled | Imperviousness Change | Continuous change, final |
|  |  | output (20m, 100m) |
| IMDCL | Confidence layer for Imperviousness Density | Confidence, final output (10m) |
| IMDCS | Calculate continuous change support of | Continuous change, final |
|  | imperviousness density | output (20m, 100m) |

## Input data collection and pre-processing

The mapping and processing of HRL Imperviousness 2021 primary products
heavily rely on high-resolution time series Earth Observation (EO) data
from the Copernicus Sentinel missions. This section outlines the role of
Sentinel-2 imagery, the challenges associated with optical data, and the
rationale behind the chosen methodologies for product generation.

### Satellite input data

High-Resolution time series EO data from the Copernicus Sentinel
missions form the core for the mapping and processing of the HRL
Imperviousness 2021 primary products. Sentinel-2 is nowadays a
well-established source of optical time-series imagery. The combined
dataset of the twin-satellite constellations provides a 5-day revisit
time at the equator with even shorter revisit times towards the Poles.
Clouds (and cloud shadows) remain a significant drawback for optical
sensors, reducing the number of clear sky observations. Although a
combination with high-resolution Synthetic Aperture Radar (SAR) data
from the Sentinel-1 satellite constellation – specifically the
Interferometric Wide (IW) swath Ground Range Detected (GRD) products –
is possible when applying the processing methodology, only optical data
was considered for the production. The reason for this is that the
optical data already leads to highly accurate output products, reducing
dependencies on the overall production workflow.

The HRL Imperviousness 2021 products were generated using Sentinel-2
Level-2A (L2A) data, which provides Bottom-Of-Atmosphere (BOA)
reflectance images. The classification process utilized data from the
reference period of January 1, 2021, to December 31, 2021, while
training was conducted using data from the same period in 2018. The full
annual time series for 2018/2021 was used, with all scenes downloaded
from the Amazon Web Services (AWS) cloud platform. The L2A data was used
directly as provided on AWS.

|  |  |  |
|----|----|----|
| IMDCS_resampled | Imperviousness Change Support layer | Mean of IMDCS |
| NDVI_p0_18 | NDVI reference for 2018 (extracted from PP_18) | Timeseries parametrization |
| NDVI_p0_21 | NDVI reference for 2021 (extracted from PP_21) | Timeseries parametrization |
| PP_18 | Sentinel-2 pre-processing: Harmonic coefficients | Timeseries parametrization |
|  | and quantiles for 2018 |  |
| PP_21 | Sentinel-2 pre-processing: Harmonic coefficients | Timeseries parametrization |
|  | and quantiles for 2021 |  |
| RIBUD_21 | Direct predictions from the U-NET model for 2021 | Raw prediction |
|  | (built-up) |  |
| RIBUD_21_sd | Standard deviations of RIBUD | Standard deviation |
| RIMD_21 | Direct predictions from the U-NET model for 2021 | Raw prediction |
|  | (imperviousness) |  |
| RIMD_21_sd | Standard deviations of RIMD | Standard deviation |
| RMSD_18_21 | Root mean squared deviation between 2018 and | Change detection (interim) |
|  | 2021 (Harmonics) |  |
| SBCC | Share of Built-Up Change Classified | Classified change, final output |
|  |  | (100m) |
| SBCCS | Share of Built-Up Change Classified Support layer | Classified change, final output |
|  |  | (100m) |
| SBU_21 | Share of Built-Up | Status, final output (100m) |
| SBUC | Share of Built-Up Change | Continuous change, final |
|  |  | output (100m) |
| SBUCS | Share of Built-Up Change Support layer | Continuous change, final |
|  |  | output (100m) |

The L2A product is derived from the associated Level-1C (L1C) products
using the Sen2Cor processor \[1\]. Sen2Cor has undergone several
improvements over time, which are reflected in different processor
versions and documented through corresponding Processing Baselines
(PBs). As a result, the L2A dataset used in this production spans
multiple Sen2Cor processing baselines. The reflectance value shift
introduced with Processing Baseline 04.00 \[2\] was consistently
accounted for by adjusting the affected data to align with the value
range of pre-shift versions, thereby ensuring continuity across the time
series.

Recently, ESA started a reprocessing campaign to create a harmonized L2A
time series (Collection-1 Processing Baseline); however, this harmonized
input product was not available at the time of production. Succeeding
data reduction is done using statistical and time-series
parameterization-based methodologies and described below in Section
4.1.2.

### Sentinel-2-based input features

The dense optical time series offered through the Sentinel-2 satellite
constellation delivers unprecedented observation capacity. However, this
also requires performant data reduction procedures to efficiently
extract the relevant features associated with impervious areas. Two main
approaches can be considered for data reduction: (1) extracting temporal
statistics based on seasonal to annual data (this also refers to a
cloud-free best-pixel image composite), and (2) applying a time-series
modelling approach to reduce the information content into a pre-defined
set of model coefficients.

For this HRL Imperviousness production, features derived from both
approaches were used in combination. This dual strategy was adopted to
take advantage of the complementary information provided by each method.
Specifically, statistical features, such as band quantiles, were
computed for the 10 m resolution input bands (i.e., B02, B03, B04, B08)
and for B12 over the defined reference period, to capture spectral
characteristics of the surface. Concurrently, the temporal behavior of
the landscape was characterized by using a modelling approach based on a
combination of polynomial and harmonic functions fitted to the time
series of the Normalized Difference Vegetation Index (NDVI). This
modeling captures the temporal dynamics of vegetation and phenology,
which can be critical in distinguishing between impervious and
non-impervious surfaces over time.

The features generated from both the statistical and time series
modelling approaches were jointly fed into the classifier. This
integrated feature set enhances the classification process by providing
both robust spectral summaries and detailed temporal signatures,
improving the overall accuracy and stability of the impervious surface
classification.

### VHR data

The ESA Copernicus Space Component Data Access (CSCDA) dataset
VHR_IMAGE_2021 was mainly used for quality control and product
verification. This dataset consists of one cloud-free Very-High
Resolution (VHR) optical coverage of EEA38+UK territory (including all
islands and French Overseas Departments) acquired within the vegetation
seasons in 2020-2021-2022. This dataset is the result of VHR acquisition
from several contributing missions:

- Primary satellite missions: Pleiades1A/1B, SuperView-1, WorldView-2,
  WorldView-3, Kompsat3/3/GeoEye-1
- Back-up satellite missions: SPOT-6/7 (TrueSharp), TripleSat, Geosat-2,
  Vision1

The dataset is available in two processing levels: Level 1 and Level 3
(ortho-rectified) provided in European projection (ETRS-89, EPSG:3035)
except for French Overseas Department (Local UTM projections) at 2-4m
spatial resolution for four spectral bands (blue, green, red,
near-infrared) \[3\]. For this activity, Level 3 data was used.

### Reference databases

The **reference database**, (see Product User Manual 2015 \[11\] for
more information) as used for the absolute calibration of the
Imperviousness Densities 2015 and 2018 layers, was not updated and used
to produce the 2021 layer.

However, the **product verification database**, which was set up
independently for the 2015 and 2018 production, has been updated and
used for the thematic assessment of HRL Imperviousness 2021 layers.

### Other ancillary data

In the production of HRL Imperviousness 2021, most dependencies on
various in-situ datasets were successfully reduced. For the Impervious
Built-Up, only building footprints (such as OSM, Microsoft buildings,
and Google building footprints) are required, streamlining the process
while maintaining high quality.

Similarly, for the Imperviousness layers, reliance is solely on the HRL
Imperviousness 2018 and CLCplus Backbone 2018 for classifier training as
well as CLCplus Backbone 2021 for IMD calibration (see 4.3.2). In
addition, the same building footprints as used for the Impervious
Built-Up production serve as input for calibration to retrieve samples
of 100% IMD.

This refinement has simplified the workflow and increased efficiency
without compromising the quality of the output products. All datasets
used in production are summarized in Table 2.

<div class="tbl-caption">

Table 2: List of ancillary data used for the production of HRL
Imperviousness 2021

</div>

|  |  |  |
|----|----|----|
| Name | Type | Source/Reference |
| OSM buildings | Building footprints | OSM, (from Geofabrik, accessed 12/2023) |
| MSB buildings | Building footprints | MSB (processing date 25.04.2023) |
| Google open buildings | Building footprints | Open-buildings v3 |
| CLCplus Backbone 2018 (Class 1) | Imperviousness reference | CLCplus |
| Imperviousness Density (IMD) 2018 | Imperviousness reference | HRL Imperviousness |
| CLCplus Backbone 2021 (Class 1) | Imperviousness calibration | CLCplus |
| Impervious Built-Up (IBU) 2018 | Imperviousness calibration | HRL Imperviousness |

## General methods used in production

In the following chapters, detailed descriptions of the general
processes required to derive all HRL Imperviousness 2021 products are
provided. The overall production workflow, illustrated in Figure 2,
presents an overview that employs generalized algorithms, which are
described here in depth. The graph nodes contain the names of specific
algorithms, which primarily include aggregation methods, U-Net training,
and prediction. All methods are explained below and further elaborated
in the subsequent subchapters. Following this, derivations for
individual products are presented.

### Pre-processing

During satellite data pre-processing, quantiles and harmonic
coefficients are calculated to support subsequent model training and
prediction (as described below). The entire set of these features is
utilized comprehensively in the modelling process. The pre-processed
feature sets are referred to as **PP_18** and **PP_21**, depending on
the respective year in the following description.

Pre-processing of a specific year includes the following
parametrizations (Table 3).

<div class="tbl-caption">

Table 3: Overview of parameterizations used to create a specific
reference year

</div>

|  |  |
|----|----|
| Pre-processing Outputs | Details |
| Quantiles | q20\* of bands B02, B03, B04, B05, B06, B07, B08, B8A, B11, B12; q90 |
|  | of NDVI |
| Harmonics | NDVI, degree 3 (see Calculation of harmonic coefficients) |

\* Lower quantiles effectively reduce the remaining influence of clouds
from imperfect cloud masks, while still preserving key spectral
information.

#### Calculation of quantiles

As part of the pre-processing, quantiles are calculated in a weighted
manner using a specific band from all available scenes, with weights
based on the Sentinel-2 L2A Scene Classification Layer (SCL) mask (see
Table 6 in Annex).

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-97a9a7c7248da7bd8977f0bfcfe844cf.jpeg"
style="width:207pt"
data-fig-alt="Quantile calculation workflow diagram featuring satellite data inputs, processing logic, and output generation. Key entities involved are a Sentinel-2 satellite image timeseries, a corresponding cloud mask layer (Scene Classification Layer / SCL), a quantile parameter input (N), a central quantile processing operator (Q), and the resulting output layer (QN). The processing sequence operates as follows: 1. Input data is provided via two parallel data streams: a Timeseries of spectral bands or vegetation indices denoted as f(t), and a Cloud Mask layer denoted as MSK. 2. Both streams feed into a central processing operator denoted by a large triangle containing the letter Q. 3. A secondary input parameter N, representing the specific quantile percentage to calculate, is fed into the top of the Q operator. 4. The Q operator computes the weighted quantile using the timeseries values filtered by the cloud mask weights. 5. Process ends with the generation of the final output layer labeled QN (representing the specific calculated percentile, such as Q20)."
alt="Figure 3: Simplified workflow for the calculation of quantiles" />

Quantile calculation workflow diagram featuring satellite data inputs,
processing logic, and output generation. Key entities involved are a
Sentinel-2 satellite image timeseries, a corresponding cloud mask layer
(Scene Classification Layer / SCL), a quantile parameter input (N), a
central quantile processing operator (Q), and the resulting output layer
(QN).

The processing sequence operates as follows: 1. Input data is provided
via two parallel data streams: a Timeseries of spectral bands or
vegetation indices denoted as f(t), and a Cloud Mask layer denoted as
MSK. 2. Both streams feed into a central processing operator denoted by
a large triangle containing the letter Q. 3. A secondary input parameter
N, representing the specific quantile percentage to calculate, is fed
into the top of the Q operator. 4. The Q operator computes the weighted
quantile using the timeseries values filtered by the cloud mask weights.
5. Process ends with the generation of the final output layer labeled QN
(representing the specific calculated percentile, such as Q20).

The process involves using a time series of a specific band or index,
along with the corresponding cloud masks (SCL). This method ensures that
only relevant data points, unaffected by clouds, contribute to the
quantile calculation. The quantile number, N, indicates the specific
quantile being calculated. For example, if N is set to 20%, the
resulting output layer will be labeled as “Q20”. This layer represents
the 20th percentile of the data, providing a clear representation of the
distribution of the values within the selected band (see Figure 3).

#### Calculation of harmonic coefficients

This pre-processing step transforms a variable number of input
observations into a fixed set of model curve coefficients. This is done
by fitting the following function to the input time series to retrieve
the model curve coefficients $p_0$ and $a_k$ (for a function of order
N):

$$f(t) = p_0 + \sum_{k=0}^{N} a_k \sin(k\omega t + \phi_k)$$

This fitting process can be applied to any input band; in the context of
HRL Imperviousness 2021, it is specifically applied to the NDVI time
series. The coefficients are subsequently used for various operations in
the process. The calculation requires input like those needed for
quantile calculation. In this context, the number N represents the order
of the harmonic series, with a default value of N=3. The model
coefficients serve to approximate the full time series of a certain band
or index. These coefficients are calculated using a weighted ordinary
least squares approach. The output consists of a set of 3N+1
coefficients, which includes coefficients for the amplitude and phase of
each mode, plus a constant term. This set of coefficients is abbreviated
as “CA$\phi$” (Constant, Amplitude, Phase) (see Figure 4).

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-f95205962acc0040b04a32a500194e55.jpeg"
style="width:219pt"
data-fig-alt="Data processing flowchart for calculating quantiles in satellite image time series pre-processing. The process takes two primary multi-temporal inputs: a &#39;Timeseries&#39; stack providing the signal values $f(t)$, and a &#39;Cloud Mask&#39; stack (derived from the Sentinel-2 L2A Scene Classification Layer SCL) providing the mask values MSK. Both inputs flow into a central processing node that applies a mathematical function incorporating a summation formula: $$\sum_{k=0}^{N} C_k \sin(k\omega t + \phi)$$ where $N$ represents the quantile number. The operation processes the time series data using weighted values based on the cloud mask to reduce the influence of clouds while preserving spectral information. The output of this processing step yields the resulting layer denoted as &#39;CA$\Phi$&#39;."
alt="Figure 4: Simplified workflow for the calculation of harmonic coefficients" />

Data processing flowchart for calculating quantiles in satellite image
time series pre-processing. The process takes two primary multi-temporal
inputs: a “Timeseries” stack providing the signal values $f(t)$, and a
“Cloud Mask” stack (derived from the Sentinel-2 L2A Scene Classification
Layer SCL) providing the mask values MSK. Both inputs flow into a
central processing node that applies a mathematical function
incorporating a summation formula:
$$\sum_{k=0}^{N} C_k \sin(k\omega t + \phi)$$ where $N$ represents the
quantile number. The operation processes the time series data using
weighted values based on the cloud mask to reduce the influence of
clouds while preserving spectral information. The output of this
processing step yields the resulting layer denoted as “CA$\Phi$”.

### Root mean squared deviation

The first derived interim layer is obtained by calculating the Root Mean
Squared Deviation (RMSD) using the harmonic coefficients of the NDVI
from two distinct years. This RMSD serves as a proxy for detecting
possible land-cover changes and is used to derive a change mask which is
consistently used throughout the production of every change layer
provided with HRL Imperviousness 2021.

Figure 5 below shows the dependencies for the RMSD calculation from the
pre-processed data: The pre-processed data of 2018 and 2021 (PP18 and
PP21) is used to derive the RMSD of the NDVI time series of two years.

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-fc2e48c887bc2e9fc74c173205549bf7.jpeg"
style="width:129pt"
data-fig-alt="Data processing workflow diagram consisting of sequential steps for calculating spatial metrics. The process begins with two parallel inputs entering retrieval nodes: 1. Input node &#39;get&#39; retrieving &#39;PP_18&#39;, and 2. Input node &#39;get&#39; retrieving &#39;PP_21&#39;. Both outputs flow into a processing node named &#39;RMSD_18_21&#39;, which computes the Root Mean Square Difference between PP_18 and PP_21. The output of this processing step flows into an aggregation node labeled &#39;aggregate_mean: resolution=r&#39;, which produces the final output layer named &#39;RMSD_18_21_resampled&#39;."
alt="Figure 5: Subgraph showing the dependencies for the Root Mean Squared Deviation (RMSD) calculation from the pre-processed data" />

Data processing workflow diagram consisting of sequential steps for
calculating spatial metrics. The process begins with two parallel inputs
entering retrieval nodes: 1. Input node “get” retrieving “PP_18”, and 2.
Input node “get” retrieving “PP_21”. Both outputs flow into a processing
node named “RMSD_18_21”, which computes the Root Mean Square Difference
between PP_18 and PP_21. The output of this processing step flows into
an aggregation node labeled “aggregate_mean: resolution=r”, which
produces the final output layer named “RMSD_18_21_resampled”.

For identifying changes in built-up and impervious areas, the NDVI time
series is particularly sensitive and effective.

The RMSD is mathematically represented as follows:

$$RMSD^2 = \frac{1}{T} \int_{0}^{T} (f_1(t) - f_2(t))^2 dt \propto \sum_{k=0}^{N} (C_{k,1} - C_{k,2})^2$$

By using the harmonic model coefficients ($C_k$) as input, this
calculation simplifies determining the Euclidean distance between the
coefficients of the two years. This simplification allows for a fast and
efficient computation of an independent change indicator (see Figure 6).

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-d5efcc39486cb20e7571aa5a699b858c.jpeg"
style="width:191pt"
data-fig-alt="Data processing flowchart for calculating the Root Mean Square Difference (RMSD) between two temporal datasets. The process involves two input nodes labelled CAI 18 (NDVI) and CAI 21, representing Normalised Difference Vegetation Index time series or harmonic coefficient sets for different reference years. Input CAI 18 feeds into the central RMSD calculation engine via data flow Y1, while input CAI 21 feeds into it via data flow Y2. The central RMSD processing block computes the difference between the two inputs. The process outputs a final product labelled RMSD 18-21."
alt="Figure 6: Calculation of the Root Mean Squared Deviation (RMSD) from the harmonic coefficients" />

Data processing flowchart for calculating the Root Mean Square
Difference (RMSD) between two temporal datasets. The process involves
two input nodes labelled CAI 18 (NDVI) and CAI 21, representing
Normalised Difference Vegetation Index time series or harmonic
coefficient sets for different reference years. Input CAI 18 feeds into
the central RMSD calculation engine via data flow Y1, while input CAI 21
feeds into it via data flow Y2. The central RMSD processing block
computes the difference between the two inputs. The process outputs a
final product labelled RMSD 18-21.

### Deep learning

Deep learning techniques are employed to develop models for classifying
the fractional coverage of built-up and impervious pixels using a U-Net
architecture.

#### Training Data

The models are trained using high-quality built-up vector footprints and
imperviousness outlines (see Chapter 4.1.5):

- **Built-up vector footprints** are sourced from OpenStreetMap (OSM),
  Microsoft buildings, and Google building footprints.
- **Imperviousness outlines** come from the 2018 datasets of CLCplus
  Backbone and IMD.

#### Data and Model Transferability

All models are trained exclusively with information from Sentinel-2
satellite images. No additional data is needed for making raw
predictions. It has been verified that these models are transferable
between years. For instance, a model trained with 2018 image data can be
applied to reliably and accurately predict IBU and IMD for the 2021
reference year.

#### Input Features

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-7a7550dc024e407be4f23e4edcc9261e.jpeg"
style="width:240pt"
data-fig-alt="System architecture diagram showing the input data dependencies and dual U-Net deep learning models used for processing Copernicus Sentinel-2 satellite imagery to derive fractional built-up (RIBUD) and fractional imperviousness density (RIMD) products. The input data block (enclosed in a dashed border on the left) contains twelve raster bands and indices processed at 20-metre resolution: 1. Sentinel-2 spectral bands: Q20 B02 (Blue), Q20 B03 (Green), Q20 B04 (Red), Q20 B08 (NIR), Q20 B05, Q20 B06, Q20 B07, Q20 B8A, Q20 B11 (SWIR1), and Q20 B12 (SWIR2). 2. Vegetation and temporal indices: CAφ NDVI and Q90 NDVI. The inputs are fed into two parallel U-Net architecture deep learning models: 1. Top U-Net model: Governed by the parameter input &#39;IBUD_model&#39; (yellow box), this model processes the inputs to generate the output &#39;RIBUD&#39; (yellow-orange box), representing fractional built-up areas. 2. Bottom U-Net model: Governed by the parameter input &#39;IMD_model&#39; (pink box), this model processes the inputs to generate the output &#39;RIMD&#39; (pink box), representing fractional Imperviousness Density (IMD)."
alt="Figure 7: Overview of the inputs used for the U-Net prediction" />

System architecture diagram showing the input data dependencies and dual
U-Net deep learning models used for processing Copernicus Sentinel-2
satellite imagery to derive fractional built-up (RIBUD) and fractional
imperviousness density (RIMD) products.

The input data block (enclosed in a dashed border on the left) contains
twelve raster bands and indices processed at 20-metre resolution: 1.
Sentinel-2 spectral bands: Q20 B02 (Blue), Q20 B03 (Green), Q20 B04
(Red), Q20 B08 (NIR), Q20 B05, Q20 B06, Q20 B07, Q20 B8A, Q20 B11
(SWIR1), and Q20 B12 (SWIR2). 2. Vegetation and temporal indices: CAφ
NDVI and Q90 NDVI.

The inputs are fed into two parallel U-Net architecture deep learning
models: 1. Top U-Net model: Governed by the parameter input ‘IBUD_model’
(yellow box), this model processes the inputs to generate the output
‘RIBUD’ (yellow-orange box), representing fractional built-up areas. 2.
Bottom U-Net model: Governed by the parameter input ‘IMD_model’ (pink
box), this model processes the inputs to generate the output ‘RIMD’
(pink box), representing fractional Imperviousness Density (IMD).

All inputs are generated using data that has been pre-processed by the
Quantiles or Harmonics approach. An overview of these inputs is shown in
Figure 7 and the according methodology for these calculations is
outlined in the previous section (Chapter 4.2.1).

The harmonic coefficients and quantiles of specific bands and indices
are used as input features:

- **10 m harmonic coefficients:** NDVI
- **10 m quantiles (20%):** B02, B03, B04, B08
- **10 m quantiles (90%):** NDVI
- **20 m quantiles (20%):** B05, B06, B07, B08, B8A, B11, B12

#### Model Outputs

Depending on the training data, the models produce the outputs
summarized in Table 4.

<div class="tbl-caption">

Table 4: Overview of the model predictions

</div>

| Name                            | Trained on          | Symbol/Abbreviation |
|---------------------------------|---------------------|---------------------|
| RAW Impervious Built-Up density | building footprints | RIBUD               |
| RAW Imperviousness density      | CLCplus 18, IMD 18  | RIMD                |

### Aggregation methods

The following methods are used for specific steps in the production
process where a reduction of the resolution is required. This is, for
example, necessary to produce the change layers in a resolution of 20m,
or to generate 100m aggregated products.

#### Mean status aggregation

Denoted as “**aggregate_mean**” in the processing graph (Figure 2). This
type of aggregation calculates the mean value of all valid pixels
contributing to a lower resolution pixel and is implemented in the
following way:

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-89d4012ea496193477fe00d2eb720907.jpeg"
style="width:429pt"
data-fig-alt="Processing graph workflow diagram detailing the Mean Status Aggregation method. On the left, an &#39;Aggregate MEAN&#39; node with a resolution input parameter (R) is equated to a multi-step sub-process enclosed in a dashed border. The sub-process operates on a &#39;Status&#39; input and proceeds as follows: 1. The Status input branches into two parallel paths. 2. In the upper path, the Status data and a &#39;Resolution&#39; parameter (R) enter an &#39;Aggregate SUM&#39; process to produce output A. 3. In the lower path, the Status data passes through a &#39;Valid Pixel Mask&#39;, then combines with the Resolution parameter (R) in a second &#39;Aggregate SUM&#39; process to produce output B. 4. Outputs A and B enter a division block (A/B) which incorporates the Resolution parameter. 5. The final output of the division block produces the &#39;Mean Aggregation&#39; result."
alt="Figure 8: General approach for the mean status aggregation to lower resolutions (R)" />

Processing graph workflow diagram detailing the Mean Status Aggregation
method. On the left, an “Aggregate MEAN” node with a resolution input
parameter (R) is equated to a multi-step sub-process enclosed in a
dashed border. The sub-process operates on a “Status” input and proceeds
as follows: 1. The Status input branches into two parallel paths. 2. In
the upper path, the Status data and a “Resolution” parameter (R) enter
an “Aggregate SUM” process to produce output A. 3. In the lower path,
the Status data passes through a “Valid Pixel Mask”, then combines with
the Resolution parameter (R) in a second “Aggregate SUM” process to
produce output B. 4. Outputs A and B enter a division block (A/B) which
incorporates the Resolution parameter. 5. The final output of the
division block produces the “Mean Aggregation” result.

Note that the mean value is only calculated using valid pixels. Valid
pixels are all values other than the no data value (see Figure 8).

#### Mean change aggregation

Denoted as “**aggregate_mean_change**” in the processing graph (see
Figure 2).

In principle, change layers can be aggregated using the mean aggregation
on valid pixels as described above (even though the value range is
shifted from \[-100, 100\] to \[0,200\]). However, there is a “special
case” in the change layers, which makes the aggregation more complex.
This case is denoted by the pixel value 201, marking pixels without
change where IMD=0 in both contributing status layers (i.e., no
imperviousness in both years) (see Figure 9):

- These pixels are first reset to the no change value (100)
- Then, the mean aggregation is applied
- Afterwards, aggregated pixels which had a 201 in all contributing 10m
  pixels are re-set to 201

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-76b0cd26abbc055fff4f5140113f60c4.jpeg"
style="width:435pt"
data-fig-alt="Processing graph diagram illustrating the workflow for &#39;Aggregate CHANGE&#39; aggregation (denoted as aggregate_mean_change in processing graphs) used to reduce spatial resolution of land cover change layers. The process takes an input &#39;Change&#39; layer and an input resolution parameter &#39;R&#39;, and routes them through conditional masking, sum aggregation, mean aggregation, and value-setting operations. Step-by-step logic and sequence: 1. The input &#39;Change&#39; layer enters the workflow and branches into two parallel pathways. 2. Upper branch (Masking &amp; Sum Aggregation): - A conditional filter checks if &#39;Both Years = 0&#39; and applies &#39;Mask (201)&#39;. - The data passes into an &#39;Aggregate SUM&#39; process operating with resolution parameter &#39;R&#39;. - Following sum aggregation, a check verifies if &#39;Both Years = 0 For all pixels&#39;. 3. Lower branch (Value Setting &amp; Mean Aggregation): - The input &#39;Change&#39; layer enters a &#39;Set Value&#39; node with value input 100 (at port V) and mask input MSK. - The output is directed to an &#39;Aggregate MEAN&#39; process controlled by the &#39;Resolution&#39; parameter &#39;R&#39;. 4. Recombination and Final Output: - The outputs from the upper sum-aggregation path and the lower mean-aggregation path converge at a final &#39;Set Value&#39; node. - If the mask condition is met, value 201 (at port V) is assigned to port L. - The process terminates, outputting the final &#39;Change Aggregation&#39; layer."
alt="Figure 9: General approach for the aggregation of changes to lower resolutions (R)" />

Processing graph diagram illustrating the workflow for “Aggregate
CHANGE” aggregation (denoted as aggregate_mean_change in processing
graphs) used to reduce spatial resolution of land cover change layers.
The process takes an input “Change” layer and an input resolution
parameter “R”, and routes them through conditional masking, sum
aggregation, mean aggregation, and value-setting operations.

Step-by-step logic and sequence: 1. The input “Change” layer enters the
workflow and branches into two parallel pathways. 2. Upper branch
(Masking & Sum Aggregation): - A conditional filter checks if “Both
Years = 0” and applies “Mask (201)”. - The data passes into an
“Aggregate SUM” process operating with resolution parameter “R”. -
Following sum aggregation, a check verifies if “Both Years = 0 For all
pixels”. 3. Lower branch (Value Setting & Mean Aggregation): - The input
“Change” layer enters a “Set Value” node with value input 100 (at port
V) and mask input MSK. - The output is directed to an “Aggregate MEAN”
process controlled by the “Resolution” parameter “R”. 4. Recombination
and Final Output: - The outputs from the upper sum-aggregation path and
the lower mean-aggregation path converge at a final “Set Value” node. -
If the mask condition is met, value 201 (at port V) is assigned to port
L. - The process terminates, outputting the final “Change Aggregation”
layer.

#### Maximum status aggregation

Denoted as “**aggregate_max**” in the processing graph (see Figure 2).
This type of aggregation is required to implement the “touching rule”
for binary layers (e.g., IBU), i.e., a pixel that contains at least one
true value results in a true output at lower resolution. Maximum
aggregation is available as a resampling method in the Geospatial Data
Abstraction Library (GDAL). A slight modification is needed to ensure
that only valid pixels are considered (see Figure 10).

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-022fbb34b1ba6dd3c0401b9cc279c112.jpeg"
style="width:409pt"
data-fig-alt="Data processing flowchart illustrating the &#39;aggregate_mean&#39; method used in the Copernicus Land Monitoring Service (CLMS) High Resolution Layer processing to reduce raster resolution. The process operates as follows: 1. Input data enters from a &#39;Status&#39; raster layer. 2. The Status layer splits into two parallel streams: one supplying raw pixel values (path A) and the other passing through a &#39;Valid Pixel Mask&#39; filter to exclude no-data values (path B). 3. Both streams feed into a multiplication operation (&#39;AxB&#39;) to isolate valid pixels. 4. The output combines with a target &#39;Resolution&#39; parameter (R) and enters an &#39;Aggregate MAX (GDAL)&#39; function [Note: Although titled MAX in the diagram visual, the surrounding text defines this processing graph step as &#39;aggregate_mean&#39; for calculating mean values of valid contributing pixels]. 5. The process ends with the output of the aggregated raster product (&#39;Max Aggregation&#39;)."
alt="Figure 10: General approach for the maximum aggregation to a lower resolution (R)" />

Data processing flowchart illustrating the “aggregate_mean” method used
in the Copernicus Land Monitoring Service (CLMS) High Resolution Layer
processing to reduce raster resolution.

The process operates as follows: 1. Input data enters from a “Status”
raster layer. 2. The Status layer splits into two parallel streams: one
supplying raw pixel values (path A) and the other passing through a
“Valid Pixel Mask” filter to exclude no-data values (path B). 3. Both
streams feed into a multiplication operation (“AxB”) to isolate valid
pixels. 4. The output combines with a target “Resolution” parameter (R)
and enters an “Aggregate MAX (GDAL)” function \[Note: Although titled
MAX in the diagram visual, the surrounding text defines this processing
graph step as “aggregate_mean” for calculating mean values of valid
contributing pixels\]. 5. The process ends with the output of the
aggregated raster product (“Max Aggregation”).

### Intermediate layer: Change mask (CHM)

A general indicator for potential changes between the two production
years is needed to distinguish between real and technical changes. This
indicator is derived from the RMSD by applying a thresholding approach.
The subgraph of the processing workflow (see Figure 2), which leads to
the final change mask, is shown in Figure 11.

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-0d24ce2c9a152ea365792579d4bdd17f.png"
style="width:433pt"
data-fig-alt="Data processing flowchart consisting of 5 sequential steps for generating canopy height metrics. 1. Input datasets PP_18 and PP_21 are loaded in parallel. 2. Both inputs feed into the RMSD_18_21 processing node to calculate root-mean-square deviation between 2018 and 2021. 3. The output feeds into a thresholding node with parameters lower_th=97 and upper_th=99, producing CHM_raw. 4. CHM_raw passes through a sieve filter node with parameter n=8, producing CHM. 5. CHM passes into an aggregate_mean node with parameter resolution=r, resulting in the final output CHM_resampled."
alt="Figure 11: Creation of a unified change mask (CHM). This mask is derived from the RMSD calculation by applying a thresholding approach followed by a sieving" />

Data processing flowchart consisting of 5 sequential steps for
generating canopy height metrics. 1. Input datasets PP_18 and PP_21 are
loaded in parallel. 2. Both inputs feed into the RMSD_18_21 processing
node to calculate root-mean-square deviation between 2018 and 2021. 3.
The output feeds into a thresholding node with parameters lower_th=97
and upper_th=99, producing CHM_raw. 4. CHM_raw passes through a sieve
filter node with parameter n=8, producing CHM. 5. CHM passes into an
aggregate_mean node with parameter resolution=r, resulting in the final
output CHM_resampled.

To derive this CHM, two types of thresholds are defined:

- **Lower Threshold:** This defines the extent of a change.
- **Upper Threshold:** Patches identified by the lower threshold are
  considered as a change only if at least one pixel within the patch
  exceeds this threshold.

The resulting binary mask is then filtered using a sieving approach to
enhance change reliability for small patches, which have a higher
probability to reflect noise inherent to EO time series. The sieving
size S is set to 8 pixels in the full 10m resolution (i.e., equivalent
to 2 pixels in 20m resolution).

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-8736ad4db294b7075cb805efdb85eb41.jpeg"
style="width:433pt"
data-fig-alt="Data processing flowchart for handling Root Mean Square Difference (RMSD) 18-21 data layers to produce a Change Height Model (CHM). The sequence proceeds as follows: 1. Input data layer &#39;RMSD 18-21&#39; splits into two parallel processing branches. 2. In the upper branch, data passes through a &#39;Threshold&#39; filter using a &#39;Lower Th.&#39; parameter (Th), then through an &#39;OpenCV connected components&#39; operation to generate &#39;Patches Set 1&#39;. 3. In the lower branch, data passes through a &#39;Threshold&#39; filter using an &#39;Upper Th.&#39; parameter (Th), then through an &#39;OpenCV connected components&#39; operation to generate &#39;Patches Set 2&#39;. 4. Both patch sets merge into a filtering condition: &#39;KEEP IF: Patch from set 1 contains at least one patch from set 2&#39;. 5. Filtered data passes through a &#39;Sieve&#39; operation with parameter &#39;S&#39;. 6. Data then passes through an optional &#39;Aggregate MEAN&#39; step (enclosed in a dashed box) with parameter &#39;R&#39;. 7. The process ends with the output data layer &#39;CHM&#39;."
alt="Figure 12: Creation of the change mask using a thresholding approach and sieving" />

Data processing flowchart for handling Root Mean Square Difference
(RMSD) 18-21 data layers to produce a Change Height Model (CHM). The
sequence proceeds as follows:

1.  Input data layer “RMSD 18-21” splits into two parallel processing
    branches.
2.  In the upper branch, data passes through a “Threshold” filter using
    a “Lower Th.” parameter (Th), then through an “OpenCV connected
    components” operation to generate “Patches Set 1”.
3.  In the lower branch, data passes through a “Threshold” filter using
    an “Upper Th.” parameter (Th), then through an “OpenCV connected
    components” operation to generate “Patches Set 2”.
4.  Both patch sets merge into a filtering condition: “KEEP IF: Patch
    from set 1 contains at least one patch from set 2”.
5.  Filtered data passes through a “Sieve” operation with parameter “S”.
6.  Data then passes through an optional “Aggregate MEAN” step (enclosed
    in a dashed box) with parameter “R”.
7.  The process ends with the output data layer “CHM”.

The main algorithm used for this process is OpenCV’s “connected
components” \[4\], which identifies all spatially connected pixel
patches in a binary layer and assigns a unique label (or component ID)
to each group of connected pixels. This allows each contiguous feature
to be individually referenced and processed in subsequent steps (see
Figure 12).

#### Implementation Details

1.  **Resolution and Aggregation:**
    - The CHM layer can be retrieved in any resolution down to 10
      meters. This is achieved by incorporating the mean aggregation
      algorithm.
    - The layer can have values between 0 and 1, being binary only at
      the native 10-meter resolution. At lower resolutions, it
      represents the percentage change per pixel.
2.  **Thresholds:**
    - Thresholds are determined individually for each tile (based on the
      EEA 100 km reference grid) by calculating the 97.5th and 99th
      percentiles (quantiles) of the RMSD values within that tile. This
      results in tile-specific upper and lower thresholds in pixel value
      space.
    - The relative positions of the thresholds, set at the 97.5% (lower)
      and 99% (upper) levels, were determined empirically through
      iterative testing and visual inspection. This semi-automatic
      approach ensures consistent and reliable separation of outliers
      across diverse tile conditions.
3.  **Mask and Change Type Identification:**
    - The resulting mask highlights pixels where a real change between
      reference years of any kind has been detected.

The change mask is not specific to changes in impervious surfaces and
includes, e.g., agricultural fields or forests that are subject to
changes. The specific type of change (e.g., IBU loss, IMD increase) is
determined only after combining CHM layer with the corresponding status
layers (see chapter 4.5).

## Production of the Imperviousness Density (IMD)

The production steps to derive the IMD layer contain two main steps:

1.  the retrieval of the non- / impervious surface mask through image
    classification and
2.  the estimation and calibration of IMD 2021 values.

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-f395f07ae19d44047802b5dd33015690.png"
style="width:433pt"
data-fig-alt="Data processing and machine learning workflow diagram for generating Imperviousness Density (IMD) layers for 2018 and 2021. The workflow involves training a U-Net model, generating predictions, masking, and calibration across two temporal milestones (2018 and 2021). Key entities and steps in the workflow: 1. 2018 Baseline Data Inputs: - Load inputs `PP_18` into `load` process. - Load CORINE Land Cover Plus (`CLCP_18`), `IMD_18`, and `IBU_18` datasets. - Load 2018 Normalised Difference Vegetation Index percentile 0 (`NDVI_p0_18`) derived from `PP_18`. 2. Model Training (2018): - IF `PP_18` AND `CLCP_18` AND `IMD_18` are available, THEN feed inputs into `unet_train` to generate the `IMD_model`. 3. 2018 Masking Process: - IF `IMD_18` AND `CLCP_18` are processed, THEN apply the `mask` step to generate `IMD_MSK_18`. 4. 2018 Calibration: - IF `IMD_model`, `CLCP_18`, `IBU_18`, and `IMD_MSK_18` data are processed, THEN feed into `IMD_calibration` (calibrate step) to produce calibration parameters. 5. 2021 Prediction and Masking: - Load 2021 inputs: `PP_21` (`load`), which feeds into `NDVI_p0_21` (`load`). - IF `IMD_model` (from 2018 training) AND `NDVI_p0_21` AND `PP_21` are combined, THEN execute `unet_predict` to generate Raw Imperviousness Density 2021 (`RIMD_21`). - Load CORINE Land Cover Plus 2021 (`CLCP_21`). - IF `RIMD_21` AND `CLCP_21` are combined, THEN apply the `mask` step to generate `IMD_MSK_21`. 6. 2021 Final Application and Calibration: - IF `IMD_calibration` parameters AND `NDVI_p0_21` AND `IMD_MSK_21` are available, THEN execute `apply_calibration` to produce the final `IMD_21` output product."
alt="Figure 13: Processing graph for the IMD 2021" />

Data processing and machine learning workflow diagram for generating
Imperviousness Density (IMD) layers for 2018 and 2021. The workflow
involves training a U-Net model, generating predictions, masking, and
calibration across two temporal milestones (2018 and 2021).

Key entities and steps in the workflow: 1. 2018 Baseline Data Inputs: -
Load inputs `PP_18` into `load` process. - Load CORINE Land Cover Plus
(`CLCP_18`), `IMD_18`, and `IBU_18` datasets. - Load 2018 Normalised
Difference Vegetation Index percentile 0 (`NDVI_p0_18`) derived from
`PP_18`.

2.  Model Training (2018):
    - IF `PP_18` AND `CLCP_18` AND `IMD_18` are available, THEN feed
      inputs into `unet_train` to generate the `IMD_model`.
3.  2018 Masking Process:
    - IF `IMD_18` AND `CLCP_18` are processed, THEN apply the `mask`
      step to generate `IMD_MSK_18`.
4.  2018 Calibration:
    - IF `IMD_model`, `CLCP_18`, `IBU_18`, and `IMD_MSK_18` data are
      processed, THEN feed into `IMD_calibration` (calibrate step) to
      produce calibration parameters.
5.  2021 Prediction and Masking:
    - Load 2021 inputs: `PP_21` (`load`), which feeds into `NDVI_p0_21`
      (`load`).
    - IF `IMD_model` (from 2018 training) AND `NDVI_p0_21` AND `PP_21`
      are combined, THEN execute `unet_predict` to generate Raw
      Imperviousness Density 2021 (`RIMD_21`).
    - Load CORINE Land Cover Plus 2021 (`CLCP_21`).
    - IF `RIMD_21` AND `CLCP_21` are combined, THEN apply the `mask`
      step to generate `IMD_MSK_21`.
6.  2021 Final Application and Calibration:
    - IF `IMD_calibration` parameters AND `NDVI_p0_21` AND `IMD_MSK_21`
      are available, THEN execute `apply_calibration` to produce the
      final `IMD_21` output product.

The processing graph to produce the final IMD layer is shown in Figure
13 above. The first essential step is the collection of relevant input
data (i.e., EO data, auxiliary geospatial dataset) for training and
verification input. These datasets are then prepared for the following
data analytics and processing steps:

- **Creation of a training input:** Time-series statistics and
  parametrization (Sentinel-2) through percentiles and harmonic
  functions (PP_18, PP_21, see Chapter 4.2.1).
- **Creation of a training mask:** Using available, high-quality
  ground-truth data of a specific year for direct training and
  prediction of the imperviousness densities from the satellite input.
- **Pre-processing:** All Input features (see 4.2.3), as well as the
  training mask, are prepared for the U-Net classification.
- **U-Net training:** All input features and training masks are used to
  train a U-Net. To speed up the training effort and improve results, a
  transfer learning approach is implemented, using pre-trained models
  from neighboring tiles (if available) to provide a better
  initialization of the model weights and enhance generalization.
- **Prediction:** The trained model is used to predict imperviousness
  densities on newly processed data from the prediction year.
- **Post-processing:** Calibration coefficients are first derived by
  fitting IMD 2018 to NDVI p0 (2018) within the imperviousness 2018
  outline (IMD_MSK_18). Samples for fully impervious areas (i.e. 100%
  IMD pixels) are retrieved from the IBU_18 dataset (green box
  “calibrate” in Figure 13). These coefficients are then applied to NDVI
  p0 (2021) to recalibrate raw predictions. CLCplus 2021 is used to
  refine and enhance the imperviousness outline.

Change and aggregated 100 m layers are described separately in sections
4.5 and 4.6.

### Method selection, training, and prediction

To produce IMD, a highly efficient and noise-reducing time-series
parameterization methodology (see Chapters 4.1.2 and 4.2.1) is combined
with a modified deep convolutional neural network (CNN) called U-Net
\[5\]. This has proven to work well for image segmentation tasks and has
also successfully been demonstrated for previously released Global Human
Settlement Layer (GHSL) products \[6\]. The U-Net model can assign
classifications to each pixel while considering the surrounding shapes
and edges. It has, therefore, proven superior to traditional pixel-based
approaches like decision trees, Support Vector Machines, Random Forests,
or other bootstrapping methodologies \[7\].

The U-Net, a convolutional auto-encoder network, is built in a classical
way with equal resolution of input and output images. The training is
carried out on an 80/20 train-validation-split of the data. Predictions
are carried out on the reference year 2021 data, which are clipped into
256x256 pixel images. The U-Net architecture is optimized for an input
set of 12 features, including spectral band statistics and derived
features. To mitigate overfitting, a dropout rate of 10% is applied
during training. The model employs binary cross-entropy as the loss
function, enabling direct density prediction of imperviousness and
built-up areas. Training and inference are implemented using TensorFlow,
which provides an efficient and scalable framework for deep learning in
high-dimensional remote sensing data. This setup ensures the network
effectively captures both spatial patterns and sub-pixel structures.

### Mapping of Imperviousness Density

The IMD layer is a high-resolution map of the percentage of surface area
covered by artificial sealing for the reference year 2021, produced
using automatic image processing methods. As for previous productions,
calibration of the resulting IMD values and consistency with the
historical layers (2006-2009-2012-2015-2018) are key requirements. The
method presented is a further development of the algorithm used for the
HRL Imperviousness 2018, with some major improvements regarding the
classification approach (i.e., CNN-based image classification) of
impervious surfaces.

The sealed area mask 2021 is extracted by combining the extracted
satellite input features (Chapters 4.1.2 and 4.2.1) with the proposed
classification approach (Chapter 4.2.3).

Since the training process is carried out with a combination of the
CLCplus Backbone layer and the IMD status layer of the previous
production (2018), an extended workflow to derive accurate and
consistent imperviousness degrees is needed. The addition of the CLCplus
Backbone layer is beneficial for improving the detection of low-density
areas such as smaller roads. Since this layer is binary only, a
re-calibration of the density is needed. The necessary steps for
re-calibration are described in the following sections.

#### Sealing mask creation

The first step in the calibration process is the creation of a binary
sealing mask. This is needed for the production year 2018 to be able to
calibrate only on values that are part of the sealed areas. Therefore,
class 1 (Sealed areas) from CLCplus BB 2018 is combined with the sealing
outline of the imperviousness 2018 layer to create the sealing mask for
2018 (IMD_MSK_18) (see Figure 14).

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-4ce060ba39a4ea0b06f044ac69b82ef3.jpeg"
style="width:66pt"
data-fig-alt="Imperviousness Density processing workflow diagram involving CLC+ (CORINE Land Cover plus), IMD (Imperviousness Density), and RIMD (High Resolution Layer Past Imperviousness Density / Residual Imperviousness Density) datasets. The diagram illustrates a sequential process where: 1. Input datasets including CLCplus and IMD/RIMD serve as foundational nodes. 2. If CLCplus data is integrated with IMD/RIMD inputs, then sealing integration procedures are applied to derive consistent multi-temporal imperviousness layers. 3. If specific threshold constraints (such as a 1% threshold to prevent misclassification) are met, then calibration adjustments are executed against Normalised Difference Vegetation Index (NDVI) p0 reference data. Process ends with the generation of a calibrated Imperviousness Density prediction layer for the target year."
alt="Figure 14: Derivation of a sealing mask based on a combination of IMD and CLCplus Backbone" />

Imperviousness Density processing workflow diagram involving CLC+
(CORINE Land Cover plus), IMD (Imperviousness Density), and RIMD (High
Resolution Layer Past Imperviousness Density / Residual Imperviousness
Density) datasets. The diagram illustrates a sequential process
where: 1. Input datasets including CLCplus and IMD/RIMD serve as
foundational nodes. 2. If CLCplus data is integrated with IMD/RIMD
inputs, then sealing integration procedures are applied to derive
consistent multi-temporal imperviousness layers. 3. If specific
threshold constraints (such as a 1% threshold to prevent
misclassification) are met, then calibration adjustments are executed
against Normalised Difference Vegetation Index (NDVI) p0 reference data.
Process ends with the generation of a calibrated Imperviousness Density
prediction layer for the target year.

The same procedure is used to obtain a sealing mask for 2021, using the
Raw imperviousness prediction of 2021 and the CLCplus Backbone 2021
layer. This is used for the final step.

The 2018 sealing mask is used specifically to calibrate the model on
2018 values, ensuring that the calibration is applied only to areas
identified as sealed in that year. For the 2021 production, a similar
procedure is used, but the 2021 sealing mask, derived from the raw
imperviousness prediction (RIMD) and CLCplus Backbone 2021 layer, is
used to apply the calibration that was based on the 2018 model.

Additionally, to prevent misclassification in areas with uncertain or
borderline imperviousness, a threshold of 90% is applied to the inputs
of the IMD layer (either the 2018 IMD layer or 2021 raw classification).
This threshold is particularly important for the 2021 raw predictions,
but to maintain consistency in the approach across both years, it is
applied in the same manner to the 2018 data as well.

#### Absolute calibration

In previous productions, absolute calibration was performed using a
sample point reference database. However, this approach often faced
challenges with an insufficient number of calibration points,
necessitating frequent manual adjustments and the inclusion of points
from nearby regions, which occasionally resulted in incomplete or
unreliable calibrations. To address these issues, the method has
transitioned to a more stable and robust process, directly calibrating
the IMD 2018 layer.

This new method offers several key advantages:

- **Consistency:** By calibrating directly on previous IMD products, it
  ensures a higher level of consistency in the results. This method
  leverages the existing data infrastructure and aligns more closely
  with established production workflows.
- **Efficiency:** The new calibration process eliminates the need for
  time-consuming manual interactions associated with sample point
  reference databases. This streamlines the production process, reducing
  the likelihood of human error and increasing overall efficiency.
- **Data Utilization:** Direct calibration allows for a massive increase
  in the number of data points used. This leads to more robust and
  reliable models, as they are trained on a larger and more
  representative dataset.
- **Cost-Effectiveness:** By removing the dependency on the sample point
  reference database, it reduces costs associated with database
  maintenance and manual data handling. This makes the production
  process more economical and sustainable in the long term.

The calibration procedure is divided into multiple steps that are
described in the following subsections.

#### Calibration on NDVI

The sealing mask (Figure 14) is used to extract density values from the
IMD 2018 layer and calculate regression coefficients. For this, a linear
regression model is used which maps NDVI values linearly to IMD. This
mapping is performed on a densely sampled grid with a resolution of 60
meters. The output of this operation is the regression coefficient
vector R (Figure 15).

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-b99d9e802b68ae8b18d3114e0f305798.jpeg"
style="width:247pt"
data-fig-alt="Data processing flowchart illustrating the derivation of a binary sealing mask and subsequent regression analysis for the Imperviousness Density (IMD) layer. The process involves the following steps and inputs: 1. Input data sources include the 2018 Imperviousness Density layer (IMD 18) and the 2018 Normalised Difference Vegetation Index percentile zero layer (NDVI p_0 2018). 2. The 2018 sealing mask (IMD_MSK_18), derived from class 1 (Sealed areas) of CORINE Land Cover plus Backbone 2018 (CLCplus BB 2018) combined with the imperviousness 2018 outline, is applied as a mask (MSK) to constrain the spatial extent of processing. 3. Both IMD 18 and NDVI p_0 2018 undergo a sampling process within the masked area (MSK). 4. The sampled outputs from both layers are fed into a Regression process. 5. The regression process outputs a final result or model (R)."
alt="Figure 15: Retrieval of regression coefficients to calibrate the imperviousness outline on the mean NDVI values (NDVI p_0)" />

Data processing flowchart illustrating the derivation of a binary
sealing mask and subsequent regression analysis for the Imperviousness
Density (IMD) layer. The process involves the following steps and
inputs: 1. Input data sources include the 2018 Imperviousness Density
layer (IMD 18) and the 2018 Normalised Difference Vegetation Index
percentile zero layer (NDVI p_0 2018). 2. The 2018 sealing mask
(IMD_MSK_18), derived from class 1 (Sealed areas) of CORINE Land Cover
plus Backbone 2018 (CLCplus BB 2018) combined with the imperviousness
2018 outline, is applied as a mask (MSK) to constrain the spatial extent
of processing. 3. Both IMD 18 and NDVI p_0 2018 undergo a sampling
process within the masked area (MSK). 4. The sampled outputs from both
layers are fed into a Regression process. 5. The regression process
outputs a final result or model (R).

#### High-density sealing areas

In some regions, particularly in northern cities, large impervious areas
such as facilities and parking lots were inaccurately assigned a value
well below 100% in the IMD 2018 layer. This underrepresentation of
high-density sealing areas, especially in places like Iceland, is
addressed through the method described in this section.

To enhance high-density sealed surfaces, the IBU 2018 is used to sample
from the IMD 2018 and estimate the maximum value of predicted densities
based on known areas of 100% density (see Figure 16). This value is then
used as a subsequent optimization step for automatic re-scaling of the
prediction.

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-d4a43dd8dc9ea366e9ec313b26df9458.jpeg"
style="width:267pt"
data-fig-alt="Imperviousness Density absolute calibration workflow with 4 sequential steps. 1. Input data consists of the 2018 Imperviousness Density High Resolution Layer (IMD 18) and the 2018 Imperviousness Base Unit layer (IBU 18), acting as a mask (MSK). 2. The IMD 18 layer enters the Sampling process, which is constrained or filtered by the MSK derived from IBU 18. 3. The sampled output passes to a Mean calculation step, producing an intermediate value (x). 4. The final step applies a maximum (max) operation to the mean value. Process ends with the absolute calibration output derived from the maximum function."
alt="Figure 16: The Impervious Built-Up (IBU) 2018 layer is used as a mask to find the mean predicted sealing density of these high-density sealing areas" />

Imperviousness Density absolute calibration workflow with 4 sequential
steps. 1. Input data consists of the 2018 Imperviousness Density High
Resolution Layer (IMD 18) and the 2018 Imperviousness Base Unit layer
(IBU 18), acting as a mask (MSK). 2. The IMD 18 layer enters the
Sampling process, which is constrained or filtered by the MSK derived
from IBU 18. 3. The sampled output passes to a Mean calculation step,
producing an intermediate value (x). 4. The final step applies a maximum
(max) operation to the mean value. Process ends with the absolute
calibration output derived from the maximum function.

#### Automatic density re-scaling

This step uses an optimization algorithm to find a new minimum IMD
value, ensuring that rescaling the predicted values does not change the
average imperviousness density in that area. In simple terms, this step
adjusts a threshold in a feedback loop to find a lower threshold on
imperviousness densities for re-scaling, making sure the average density
of all impervious pixels stays close to the values obtained in 2018 (see
Figure 17).

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-5e4d7bb532e46211eba20cacc40fbe21.jpeg"
style="width:418pt"
data-fig-alt="Data processing and calibration workflow diagram for the Copernicus Land Monitoring Service High Resolution Layer Imperviousness Density (IMD). The process involves four primary input datasets: IMD_MSK_18 (mask layer), IMD 18 (Imperviousness Density 2018), RIMD 21 (Reference Imperviousness Density 2021), Initialization parameters, and max bounds. Sequential processing steps: 1. Inputs IMD 18 and RIMD 21 enter separate Sampling processes constrained by the MSK (mask) layer derived from IMD_MSK_18. 2. The sampled IMD 18 output (designated as input A) and the sampled RIMD 21 output (designated as input B) pass into an absolute difference calculation function, yielding absolute error magnitude /A-B/ (x). 3. The absolute error passes through a Mean (x) calculation function to generate input A for an optimization step. 4. Initialization parameters and the output from Mean (x) feed into a Minimize function (Minimize A). 5. The output from the Minimize function and the sampled RIMD 21 data stream feed into a Rescale function, bounded by a max input value. 6. The rescaled output passes through a Mean (x) calculation function. 7. The final process output is evaluated as a minimum (&#39;min&#39;) value. 8. Feedback loop: A dashed feedback path routes from the output of the Rescale function back as input B into the absolute difference calculation /A-B/ to iteratively refine the calibration."
alt="Figure 17: An optimization algorithm used to find a new minimum value for rescaling such that the mean predicted density of 2021 remains consistent with the values from 2018" />

Data processing and calibration workflow diagram for the Copernicus Land
Monitoring Service High Resolution Layer Imperviousness Density (IMD).
The process involves four primary input datasets: IMD_MSK_18 (mask
layer), IMD 18 (Imperviousness Density 2018), RIMD 21 (Reference
Imperviousness Density 2021), Initialization parameters, and max bounds.

Sequential processing steps: 1. Inputs IMD 18 and RIMD 21 enter separate
Sampling processes constrained by the MSK (mask) layer derived from
IMD_MSK_18. 2. The sampled IMD 18 output (designated as input A) and the
sampled RIMD 21 output (designated as input B) pass into an absolute
difference calculation function, yielding absolute error magnitude
\|A-B\| (x). 3. The absolute error passes through a Mean (x) calculation
function to generate input A for an optimization step. 4. Initialization
parameters and the output from Mean (x) feed into a Minimize function
(Minimize A). 5. The output from the Minimize function and the sampled
RIMD 21 data stream feed into a Rescale function, bounded by a max input
value. 6. The rescaled output passes through a Mean (x) calculation
function. 7. The final process output is evaluated as a minimum (‘min’)
value. 8. Feedback loop: A dashed feedback path routes from the output
of the Rescale function back as input B into the absolute difference
calculation \|A-B\| to iteratively refine the calibration.

#### Application to produce the IMD 2021 layer

The regression coefficients and re-scaling values obtained in the
previous steps (R, min, max) are applied to data from 2021 to produce
the IMD 2021 layer. For lower resolutions (e.g., IMD 100 m), mean
aggregation is applied (see Figure 18). The parameters retrieved in the
previous steps, i.e., the calibration coefficients (R) and the rescaling
values (min, max), are used in the final steps to create IMD 2021.

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-01666c146ebeaf827a79057756a21294.jpeg"
style="width:355pt"
data-fig-alt="Imperviousness Density calibration workflow diagram detailing the algorithmic steps to generate the final IMD 21 product. The key entities involved are the input datasets IMD_MSK_21 and NDVI_P_0 2021, regression coefficients vector R, and processing operators including Apply Regression, Multiplication (AxB), Rescale, and optional Aggregate MEAN. The sequential process operates as follows: 1. The NDVI_P_0 2021 input passes into the &#39;Apply Regression&#39; operator, which uses regression coefficients (Coefs) from vector R to transform the input into signal B. 2. Simultaneously, input IMD_MSK_21 enters as signal A. 3. Signals A and B are multiplied together in the &#39;AxB&#39; operator. 4. The output from the multiplication passes into the &#39;Rescale&#39; operator, which is bounded by specified &#39;max&#39; and &#39;min&#39; threshold parameters. 5. The rescaled output then enters an optional processing block (enclosed in a dashed box) containing an &#39;Aggregate MEAN&#39; operator regulated by parameter R. 6. The final output of the workflow is the calibrated Imperviousness Density product, IMD 21."
alt="Figure 18: Algorithm used for producing the IMD 2021 layer" />

Imperviousness Density calibration workflow diagram detailing the
algorithmic steps to generate the final IMD 21 product. The key entities
involved are the input datasets IMD_MSK_21 and NDVI_P_0 2021, regression
coefficients vector R, and processing operators including Apply
Regression, Multiplication (AxB), Rescale, and optional Aggregate MEAN.

The sequential process operates as follows: 1. The NDVI_P_0 2021 input
passes into the “Apply Regression” operator, which uses regression
coefficients (Coefs) from vector R to transform the input into signal B.
2. Simultaneously, input IMD_MSK_21 enters as signal A. 3. Signals A and
B are multiplied together in the “AxB” operator. 4. The output from the
multiplication passes into the “Rescale” operator, which is bounded by
specified “max” and “min” threshold parameters. 5. The rescaled output
then enters an optional processing block (enclosed in a dashed box)
containing an “Aggregate MEAN” operator regulated by parameter R. 6. The
final output of the workflow is the calibrated Imperviousness Density
product, IMD 21.

### Mapping of United Kingdom in HRL Imperviousness 2021

Owing to the United Kingdom’s return to the Copernicus programme at a
progressed stage of this HRL Imperviousness 2021 production, the
processing strategy followed for this territory was aligned with the
main EEA38 workflow wherever possible. However, one key difference
required an adaptation: the CLCplus Backbone 2021 dataset, which is used
to derive the Imperviousness 2021 outline, does not include coverage for
the UK. To address this, several additional steps were implemented:

- A distance map to potentially sealed surfaces was generated using
  OpenStreetMap (OSM) roads and buildings, based on a 2021 OSM snapshot.
- This distance map, along with the standard input features, was used as
  input to a lightweight XGBoost classifier.
- The classifier was trained using areas corresponding to CLCplus
  Backbone class 1 (sealed areas) from the 2018 dataset.
- The trained model was then applied to 2021 input features to derive an
  updated proxy dataset representing CLCplus Backbone class 1 for the
  UK.

This proxy data set served as the basis for generating the sealing
outline, after which the standard workflow could be applied seamlessly.
This approach enabled a harmonized integration of the UK data, ensuring
compatibility with the existing HRL Imperviousness 2021 methodology
while effectively compensating for the absence of CLCplus Backbone data.

## Production of the Impervious Built-Up (IBU)

This section describes the approach to map Impervious Built-Up (IBU),
which allows to differentiate above-ground built-up areas from all
impervious and, specifically, the remaining flat impervious surfaces
that are included in the IMD.

The processing graph of the production is shown in Figure 19, and the
necessary steps for production are described in more detail in the
following chapters.

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-8cc77808e0064562c664adad191a7673.png"
style="width:433pt"
data-fig-alt="Processing workflow diagram for generating the Copernicus Land Monitoring Service High Resolution Layer Imperviousness Density 2021 product. The process consists of sequential data loading, model training, prediction, rescaling, thresholding, and aggregation steps: 1. Data loading: Reference data for 2021 (IBUD_21_ref) and training data from 2018 (PP_18) are loaded. 2. Model training: IF both IBUD_21_ref and PP_18 are loaded, THEN they are processed via unet_train to generate the IBUD_model (a U-Net model). 3. Prediction: IF the IBUD_model and 2021 processing data (PP_21) are provided, THEN unet_predict is executed to generate the raw predicted layer RIBUD_21. 4. Rescaling: RIBUD_21 undergoes a rescaling process with parameters min=10 and max=90 to produce the calibrated IBUD_21 layer. 5. Thresholding: IBUD_21 is subjected to a threshold operation with th=0, resulting in the binary or thresholded layer IBU_21. 6. Aggregation: Finally, IBU_21 undergoes aggregate_max with th=0 to produce the final output product IBU_21_resampled."
alt="Figure 19: The processing graph to produce the IBU layer" />

Processing workflow diagram for generating the Copernicus Land
Monitoring Service High Resolution Layer Imperviousness Density 2021
product. The process consists of sequential data loading, model
training, prediction, rescaling, thresholding, and aggregation steps:

1.  Data loading: Reference data for 2021 (IBUD_21_ref) and training
    data from 2018 (PP_18) are loaded.
2.  Model training: IF both IBUD_21_ref and PP_18 are loaded, THEN they
    are processed via unet_train to generate the IBUD_model (a U-Net
    model).
3.  Prediction: IF the IBUD_model and 2021 processing data (PP_21) are
    provided, THEN unet_predict is executed to generate the raw
    predicted layer RIBUD_21.
4.  Rescaling: RIBUD_21 undergoes a rescaling process with parameters
    min=10 and max=90 to produce the calibrated IBUD_21 layer.
5.  Thresholding: IBUD_21 is subjected to a threshold operation with
    th=0, resulting in the binary or thresholded layer IBU_21.
6.  Aggregation: Finally, IBU_21 undergoes aggregate_max with th=0 to
    produce the final output product IBU_21_resampled.

The processing follows a methodology very similar to that used to
produce IMD. For IBU, no re-calibration is necessary, as superior
training data, derived from high-quality ground-truth sources (i.e. OSM,
MSB, and Google Open Buildings), is available. Additionally, the final
output of IBU is a binary mask in which pixels representing buildings
and other above-ground constructions are assigned a value of 1. It is
important to note that a continuous layer (IBUD 21) is generated as an
intermediate step to ensure consistency in the processing scheme across
both IMD and IBU prediction workflows.

### Model training and prediction

Built-up areas for the IBU are derived with the same U-Net
classification approach as impervious areas (Chapters 4.2.3 and 4.3.1).
Tests have shown that the input training data quality strongly affects
the resulting output product, as demonstrated in Figure 20. The figure
focuses on a test area around Poiniers in France. The ground-truth image
was generated by using OSM building footprints. On the left-hand side,
the IBU 2018 layer is shown for reference.

From visual comparisons, training based on GHSL produces similar results
to the IBU 2018 layer, while the model trained on OSM data captures
reality more accurately.

Analysis of the test phase products, as well as the final production,
confirmed that a consistent classification based on high-quality
training data can be performed for the entire EEA38 region.

It has been observed through both visual inspection and technical
analysis that the classifier generalizes well. The results consistently
demonstrate that the prediction quality remains high even when training
is performed using data from areas surrounding the target area,
typically covering larger regions with similar characteristics. This
ensures reliable performance across different spatial contexts.
Furthermore, the available training datasets cover large portions of the
European continent and span across a large variety of different
biogeographical regions.

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-d7b483bfe57a0ee64db4fff16193b48a.jpeg"
style="width:433pt"
data-fig-alt="Four-column comparative grid of binary spatial raster maps and corresponding zoomed-in local detail insets, displaying urban land cover classification for an area containing a river bend. The top row shows full extent views with a red bounding box marking the location of the zoomed-in inset shown directly below in the bottom row. The columns represent four distinct datasets and training configurations: 1. &#39;IBU 2018&#39; (Impervious Built-Up 2018): Binary spatial map showing classified built-up structures in black against a white background. The bottom inset displays coarser, aggregated pixel clusters with generalized urban block boundaries. 2. &#39;GHSL Training&#39; (Global Human Settlement Layer Training): Binary spatial map derived using GHSL training data. The bottom inset shows blocky, interconnected black clusters representing built-up areas with smoothed and generalized edges. 3. &#39;OSM Training&#39; (OpenStreetMap Training): Binary spatial map derived using OpenStreetMap-based training features. The bottom inset displays finer-grained structural detail matching road and building networks with sharper outlines. 4. &#39;Ground truth&#39;: Reference binary spatial map representing actual observed conditions. The bottom inset displays the most detailed, high-resolution representation of individual building footprints and street layouts."
alt="Figure 20: Examples of built-up prediction in a test area around Poiniers, France. From left to right: (1) The previous IBU product (2018), (2) a prediction carried out with a model trained on GHSL, (3) a prediction carried out with a model trained on OSM, (4) the ground truth, based on a rasterized version of OSM building footprints" />

Four-column comparative grid of binary spatial raster maps and
corresponding zoomed-in local detail insets, displaying urban land cover
classification for an area containing a river bend. The top row shows
full extent views with a red bounding box marking the location of the
zoomed-in inset shown directly below in the bottom row.

The columns represent four distinct datasets and training
configurations: 1. “IBU 2018” (Impervious Built-Up 2018): Binary spatial
map showing classified built-up structures in black against a white
background. The bottom inset displays coarser, aggregated pixel clusters
with generalized urban block boundaries. 2. “GHSL Training” (Global
Human Settlement Layer Training): Binary spatial map derived using GHSL
training data. The bottom inset shows blocky, interconnected black
clusters representing built-up areas with smoothed and generalized
edges. 3. “OSM Training” (OpenStreetMap Training): Binary spatial map
derived using OpenStreetMap-based training features. The bottom inset
displays finer-grained structural detail matching road and building
networks with sharper outlines. 4. “Ground truth”: Reference binary
spatial map representing actual observed conditions. The bottom inset
displays the most detailed, high-resolution representation of individual
building footprints and street layouts.

### Post-processing

The prediction output of the classification consists of built-up
densities for each pixel (such as the IMD layer). Since the IBU product
is binary, a simple threshold of 10% is applied to the predicted
built-up densities. This is well seen in Figure 21 where the IBU 2021 is
created using a threshold on the Raw Imperviousness Built-up (RIBUD)
layer. Lower resolutions can be retrieved by applying maximum
aggregation. This aligns with the definition that a pixel should be
marked as built-up, if it contains a building.

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-84729825fd1005b2c2791ae61a4fb71d.jpeg"
style="width:277pt"
data-fig-alt="Impervious Built-Up (IBU) production workflow diagram consisting of two sequential processing steps. 1. The input dataset RIBUD is processed through a Threshold operation using the parameter &#39;IBU Th&#39; (Th), which outputs intermediate thresholded data. 2. The thresholded data passes into an optional aggregation step enclosed in a dashed border, where it undergoes an &#39;Aggregate MAX&#39; operation using parameter &#39;R&#39;. 3. The process ends with the output of the binary mask IBU layer."
alt="Figure 21: IBU 2021 created using a threshold on the Raw Imperviousness Built-up (RIBUD) layer" />

Impervious Built-Up (IBU) production workflow diagram consisting of two
sequential processing steps. 1. The input dataset RIBUD is processed
through a Threshold operation using the parameter “IBU Th” (Th), which
outputs intermediate thresholded data. 2. The thresholded data passes
into an optional aggregation step enclosed in a dashed border, where it
undergoes an “Aggregate MAX” operation using parameter “R”. 3. The
process ends with the output of the binary mask IBU layer.

A threshold of 10% has been selected as it offers a balanced trade-off
between maintaining classification accuracy and minimizing false
positives. Lower thresholds, such as values just above 0%, tend to
overestimate built-up areas due to inherent numerical limitations,
making 10% a practical and robust choice.

Note: The share of built-up (SBU) layer is produced by using the above
approach with an output resolution of 100 m and an average resampling
instead of the maximum resampling.

## Change layer generation

This section describes the approach to generating the change layer
between the 2018 and 2021 status products (both IMD and IBU), including
the classified change layer. Both change layers (continuous and
classified) are accompanied by a support layer which outlines the
technical changes between both years. The generation of the change
products follows a unified processing scheme which is described in the
following sections.

### Generation of continuous change layers

This generalized approach is denoted as “**change_continuous**” and
“**change_continuous support**” in the processing graphs. The continuous
change is derived from two status products (IMD, IBU) by applying the
change mask (see Chapter 4.2.5), followed by an averaging operation (see
Figure 22). The change support layer is then generated by subtraction,
ensuring that the total change (e.g., IMD 2021 – IMD 2018) is given by
the sum of real and technical changes.

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-93d37a86911ffeb40d2e73fd7bc71cbb.jpeg"
style="width:379pt"
data-fig-alt="Land cover change detection and support processing workflow diagram. Key entities involved include Status 2021, Status 2018, Change Mask, an intermediate resolution or weight parameter (R), and final outputs for Support and Change. Sequential processing logic and rules: 1. Inputs Status 2021 (input A) and Status 2018 (input B) enter the first difference processor (A-B). 2. The output of the first A-B processor splits into two parallel paths: - Path 1 enters the upper &#39;Aggregate MEAN&#39; processor. - Path 2 enters input A of a multiplication processor (AxB). 3. The Change Mask enters input B of the AxB multiplication processor. 4. The output of the AxB processor enters the lower &#39;Aggregate MEAN&#39; processor. 5. Parameter R feeds into both the upper and lower &#39;Aggregate MEAN&#39; processors. 6. The output of the upper &#39;Aggregate MEAN&#39; processor feeds into input A of the second difference processor (A-B). 7. The output of the lower &#39;Aggregate MEAN&#39; processor splits: - One branch feeds into input B of the second difference processor (A-B). - The other branch continues directly to the final &#39;Change&#39; output state. 8. The second difference processor (A-B) compares the aggregated mean inputs to produce the final &#39;Support&#39; output state."
alt="Figure 22: General workflow to compute change and change support layers for adjustable resolutions" />

Land cover change detection and support processing workflow diagram. Key
entities involved include Status 2021, Status 2018, Change Mask, an
intermediate resolution or weight parameter (R), and final outputs for
Support and Change.

Sequential processing logic and rules: 1. Inputs Status 2021 (input A)
and Status 2018 (input B) enter the first difference processor (A-B). 2.
The output of the first A-B processor splits into two parallel paths: -
Path 1 enters the upper “Aggregate MEAN” processor. - Path 2 enters
input A of a multiplication processor (AxB). 3. The Change Mask enters
input B of the AxB multiplication processor. 4. The output of the AxB
processor enters the lower “Aggregate MEAN” processor. 5. Parameter R
feeds into both the upper and lower “Aggregate MEAN” processors. 6. The
output of the upper “Aggregate MEAN” processor feeds into input A of the
second difference processor (A-B). 7. The output of the lower “Aggregate
MEAN” processor splits: - One branch feeds into input B of the second
difference processor (A-B). - The other branch continues directly to the
final “Change” output state. 8. The second difference processor (A-B)
compares the aggregated mean inputs to produce the final “Support”
output state.

The creation of the change and change support layers is done in two
steps: Step 1 aggregates the differences of both status layers from 10
to 20 m spatial resolution by applying a mean aggregation method. Step 2
involves filtering the result for real and technical changes. This is
achieved by intersection with the change mask.

The occurrence of imperviousness decrease is rare and, when it does
happen, it is more likely due to re-greening (complete de-sealing) of an
impervious surface rather than an actual decrease in imperviousness.
Such changes typically produce a very high signal in the derived change
mask. To address the issue, the sensitivity for detecting imperviousness
losses was reduced by a factor of 10 by implementing an additional check
based on the status layers. This adjustment lowers the model’s
sensitivity to smaller changes in the data, helping to minimize false
positives, where non-impervious areas are incorrectly identified as
having undergone imperviousness changes. Despite this reduction, the
model still responds appropriately to clear instances of actual
imperviousness losses, ensuring that significant changes are accurately
detected while avoiding over-detection of minor or irrelevant changes.

Please note that instances of imperviousness losses were specifically
searched for, but no significant examples were identified. This suggests
that imperviousness losses were overestimated in previous productions,
despite being relatively rare in general. The reduced sensitivity
applied in the current approach has helped to refine the change
detection process, ensuring that only genuine imperviousness changes are
captured. This adjustment minimizes the occurrence of false positives
and leads to a more accurate representation of imperviousness dynamics,
with a focus on real, substantial changes rather than isolated or
marginal losses.

### Generation of the classified change layers

In this step, the change is classified into the categories “new cover,”
“loss of cover,” “unchanged,” “increased cover”, and “decreased cover.”
This is done using a rule-based re-classification and applied to both
the real- and technical change layers (Table 5). Classification of the
change layers is denoted in processing graphs with the
“**Classify_change**” operation.

<div class="tbl-caption">

Table 5: Rule base to create the Imperviousness Change Classified
(IMCC), Impervious Built-Up Change (SBUC) and Share of Built-Up Change
Classified (SBCC) layers

</div>

<table data-quarto-postprocess="true">
<colgroup>
<col style="width: 8%" />
<col style="width: 15%" />
<col style="width: 27%" />
<col style="width: 24%" />
<col style="width: 24%" />
</colgroup>
<thead>
<tr>
<th data-quarto-table-cell-role="th"
style="font-weight: bold; color: #004b93">Code</th>
<th data-quarto-table-cell-role="th"
style="font-weight: bold; color: #004b93">Class name</th>
<th data-quarto-table-cell-role="th"
style="font-weight: bold; color: #004b93">IMCC</th>
<th data-quarto-table-cell-role="th"
style="font-weight: bold; color: #004b93">IBUC</th>
<th data-quarto-table-cell-role="th"
style="font-weight: bold; color: #004b93">SBCC</th>
</tr>
</thead>
<tbody>
<tr>
<td rowspan="2">0</td>
<td rowspan="2">Unchanged areas</td>
<td>Unchanged non-impervious areas</td>
<td>Unchanged non-built-up areas</td>
<td>Unchanged non-built-up areas</td>
</tr>
<tr>
<td>IMD(n-1) = 0, IMD(n) = 0</td>
<td>IBU(n-1) = 0, IBU(n) = 0</td>
<td>SBU(n-1) = 0, SBU(n) = 0</td>
</tr>
<tr>
<td rowspan="2">1</td>
<td rowspan="2">New cover</td>
<td>Increased imperviousness density, no imperviousness at first
reference date</td>
<td>Increased built-up density, no built-up at first reference date</td>
<td>Increased built-up density, no share of built-up at first reference
date</td>
</tr>
<tr>
<td>IMD(n-1) = 0, IMD(n) &gt; 0</td>
<td>IBU(n-1) = 0, IBU(n) &gt; 0</td>
<td>SBU(n-1) = 0, SBU(n) &gt; 0</td>
</tr>
<tr>
<td rowspan="2">2</td>
<td rowspan="2">Loss of cover</td>
<td>Decreasing imperviousness density, no imperviousness at second
reference date</td>
<td>Decreased built-up density, no built-up at second reference
date</td>
<td>Decreased built-up density, no share of built-up at second reference
date</td>
</tr>
<tr>
<td>IMD(n-1) &gt; 0, IMD(n) = 0</td>
<td>IBU(n-1) &gt; 0, IBU(n) = 0</td>
<td>SBU(n-1) &gt; 0, SBU(n) = 0</td>
</tr>
<tr>
<td rowspan="2">10</td>
<td rowspan="2">Unchanged cover</td>
<td>Unchanged impervious areas, imperviousness &gt; 0 at both reference
dates</td>
<td>Unchanged built-up area, built-up &gt; 0 at both reference
dates</td>
<td>Unchanged built-up areas, share of built-up &gt; 0 at both reference
dates</td>
</tr>
<tr>
<td>IMD(n-1) &gt; 0, IMD(n) &gt; 0</td>
<td>IBU(n-1) &gt; 0, IBU(n) &gt; 0</td>
<td>SBU(n-1) &gt; 0, SBU(n) &gt; 0</td>
</tr>
<tr>
<td rowspan="2">11</td>
<td rowspan="2">Increased cover</td>
<td>Increased imperviousness density, imperviousness &gt; 0 at both
reference dates</td>
<td>Increased built-up density, built-up &gt; 0 at both reference
dates</td>
<td>Increased share of built-up share of built-up &gt; 0 at both
reference dates</td>
</tr>
<tr>
<td>IMD(n-1) &gt; 0, IMD(n) &gt; 0 &amp; IMD(n) &gt; IMD(n-1)</td>
<td>IBU(n-1) &gt; 0, IBU(n) &gt; 0 &amp; IBU(n) &gt; IBU(n-1)</td>
<td>SBU(n-1) &gt; 0, SBU(n) &gt; 0 &amp; SBU(n) &gt; SBU(n-1)</td>
</tr>
<tr>
<td rowspan="2">12</td>
<td rowspan="2">Decreased cover</td>
<td>Decreased imperviousness density, imperviousness &gt; 0 at both
reference dates</td>
<td>Decreased built-up density, built-up &gt; 0 at both reference
dates</td>
<td>Decreased share of built-up, share of built-up &gt; 0 at both
reference dates</td>
</tr>
<tr>
<td>IMD(n-1) &gt; 0, IMD(n) &gt; 0 &amp; IMD(n) &lt; IMD(n-1)</td>
<td>IBU(n-1) &gt; 0, IBU(n) &gt; 0 &amp; IBU(n) &lt; IBU(n-1)</td>
<td>SBU(n-1) &gt; 0, SBU(n) &gt; 0 &amp; SBU(n) &lt; SBU(n-1)</td>
</tr>
<tr>
<td>255</td>
<td>Outside area</td>
<td colspan="3"></td>
</tr>
</tbody>
</table>

### Imperviousness Change (IMDC) and Imperviousness Density Change Classified (IMCC)

The layers representing the change in imperviousness between 2018 and
2021 continue the legacy of the 20 m IMDC/IMCC products generated in the
previous HRL implementations (2006, 2009, 2012, 2015, 2018). As such,
the spatial resolution of 20 m for IMDC and IMCC is kept. Both the
imperviousness change, and its classified version are derived as shown
in Figure 23.

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-0ab2b620688774b97b685ec19e90c880.jpeg"
data-fig-alt="Processing workflow diagram for generating Imperviousness Change (IMDC), Imperviousness Density Change Classified (IMCC), Imperviousness Density Change Support (IMDCS), and Imperviousness Density Change Classified Support (IMCCS) layers between reference years 2018 and 2021. The workflow involves the following sequential and parallel processing steps: 1. Input data loading: PP 18, CLCP 18, and IMD 18 are loaded for 2018; PP 21 and CLCP 21 are loaded for 2021. 2. For 2018 data, IMD_model is trained using PP 18, CLCP 18, and IMD 18. An IMD_MSK_18 mask is generated using PP 18, CLCP 18, and IMD_18. 3. IMD 18 calibration is performed using IMD_18, IBU_18, IMD_MSK_18, and the output of IMD_model, resulting in IMD_calibration. 4. For 2021 data, NDVI_p0_18 and NDVI_p0_21 are derived from PP 18 and PP 21. RIMD_21 is predicted using IMD_model based on PP 21 and CLCP 21. 5. RMSD_18_21 is calculated from PP 18 and PP 21, and a threshold (lower_th=97, upper_th=99) is applied to generate CHM_raw. A sieve filter (n=8) is applied to CHM_raw to produce CHM. 6. IMD MSK 21 is generated by applying a mask to RIMD_21 using CLCP 21. 7. IMD 21 is produced by applying calibration (using IMD_calibration) to IMD MSK 21, incorporating NDVI_p0_21. 8. Spatial resampling: CHM, IMD 21, and IMD 18 are aggregated (aggregate_mean: resolution=r) to produce CHM_resampled, IMD 21 resampled, and IMD_18_resampled. 9. Change analysis: IMDC (Imperviousness Density Change) is computed from CHM_resampled, IMD 21 resampled, and IMD_18_resampled using change_continuous. Simultaneously, IMDCS (Imperviousness Density Change Support) is computed using change_continuous_support. 10. Final classification: IMCC is generated by classifying IMDC (classify_change), and IMCCS is generated by classifying IMDCS (classify_change)."
alt="Figure 23: Full processing graph to obtain IMDC and IMCC products along with their support layers (IMDCS and IMCCS). The resampling resolution is set to R = 20m" />

Processing workflow diagram for generating Imperviousness Change (IMDC),
Imperviousness Density Change Classified (IMCC), Imperviousness Density
Change Support (IMDCS), and Imperviousness Density Change Classified
Support (IMCCS) layers between reference years 2018 and 2021.

The workflow involves the following sequential and parallel processing
steps: 1. Input data loading: PP 18, CLCP 18, and IMD 18 are loaded for
2018; PP 21 and CLCP 21 are loaded for 2021. 2. For 2018 data, IMD_model
is trained using PP 18, CLCP 18, and IMD 18. An IMD_MSK_18 mask is
generated using PP 18, CLCP 18, and IMD_18. 3. IMD 18 calibration is
performed using IMD_18, IBU_18, IMD_MSK_18, and the output of IMD_model,
resulting in IMD_calibration. 4. For 2021 data, NDVI_p0_18 and
NDVI_p0_21 are derived from PP 18 and PP 21. RIMD_21 is predicted using
IMD_model based on PP 21 and CLCP 21. 5. RMSD_18_21 is calculated from
PP 18 and PP 21, and a threshold (lower_th=97, upper_th=99) is applied
to generate CHM_raw. A sieve filter (n=8) is applied to CHM_raw to
produce CHM. 6. IMD MSK 21 is generated by applying a mask to RIMD_21
using CLCP 21. 7. IMD 21 is produced by applying calibration (using
IMD_calibration) to IMD MSK 21, incorporating NDVI_p0_21. 8. Spatial
resampling: CHM, IMD 21, and IMD 18 are aggregated (aggregate_mean:
resolution=r) to produce CHM_resampled, IMD 21 resampled, and
IMD_18_resampled. 9. Change analysis: IMDC (Imperviousness Density
Change) is computed from CHM_resampled, IMD 21 resampled, and
IMD_18_resampled using change_continuous. Simultaneously, IMDCS
(Imperviousness Density Change Support) is computed using
change_continuous_support. 10. Final classification: IMCC is generated
by classifying IMDC (classify_change), and IMCCS is generated by
classifying IMDCS (classify_change).

The change and corresponding support layers are derived from the
aggregated versions of the IMD 2018 and IMD 2021 with the help of the
change mask (see 4.2.5). This is done in a consistent manner to ensure
that the total change of each pixel value (i.e., IMD 2021 - IMD 2018) is
equal to the sum of real changes (IMDC) and technical changes (IMDCS).

### Impervious Built-Up Change (IBUC)

The IBUC is derived using a similar generalized workflow to that
employed in the creation of the IMDC and IMCC layers (Figure 24).

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-0b74ccc6642fa279e083430af5c80462.jpeg"
data-fig-alt="Processing workflow diagram for generating Imperviousness Density (IMD) and Built-up (IBU) change products and support layers, structured as a sequential graph with two parallel processing branches converging into change detection nodes. 1. Data loading: The process starts by loading reference data layers: `IBUD_21_ref`, `PP_21`, and `PP_18`. 2. Model training and prediction: - IF `IBUD_21_ref` AND `PP_21` are provided, THEN they are processed through `unet_train` to generate the `IBUD_model`. - IF `IBUD_model` processes `PP_21`, THEN it predicts `RIBUD_21`. 3. Rescaling and thresholding: - `RIBUD_21` is rescaled with parameters `min=10` and `max=90` to produce `IBUD_21`. - `IBUD_21` undergoes a threshold operation where `th=0` to yield `IBU_21`. 4. Aggregation: `IBU_21` is processed via `aggregate mean` at `resolution=r` to generate `IBU_21_mean`. 5. Parallel baseline processing: - `PP_18` loads `IBU_18`, which is then aggregated via `aggregate mean` at `resolution=r` to generate `IBU_18_mean`. - `PP_21` and `PP_18` feed into `RMSD_18_21` to compute root mean square difference between 2018 and 2021. - `RMSD_18_21` passes through a threshold operation with `lower_th=97` and `upper_th=99` to produce `CHM_raw`. - `CHM_raw` is filtered using a `sieve` with `n=8` to yield `CHM`. - `CHM` is processed through `aggregate mean` at `resolution=r` to produce `CHM_resampled`. 6. Change detection and classification convergence: - `IBU_21_mean`, `IBU_18_mean`, and `CHM_resampled` feed into `change_continuous` to produce `IBUDC`. - `IBUDC` passes through `classify_change` to generate the final classified product `IBUC`. - `IBU_21_mean`, `IBU_18_mean`, and `CHM_resampled` also feed into `change_continuous_support` to produce `IBUDCS`. - `IBUDCS` passes through `classify_change` to generate the final classified support product `IBALCS` / `IBUCS`."
alt="Figure 24: Full processing graph to obtain IBUC along with the support layer (IBUCS). The resampling resolution is set to R = 20m" />

Processing workflow diagram for generating Imperviousness Density (IMD)
and Built-up (IBU) change products and support layers, structured as a
sequential graph with two parallel processing branches converging into
change detection nodes.

1.  Data loading: The process starts by loading reference data layers:
    `IBUD_21_ref`, `PP_21`, and `PP_18`.
2.  Model training and prediction:
    - IF `IBUD_21_ref` AND `PP_21` are provided, THEN they are processed
      through `unet_train` to generate the `IBUD_model`.
    - IF `IBUD_model` processes `PP_21`, THEN it predicts `RIBUD_21`.
3.  Rescaling and thresholding:
    - `RIBUD_21` is rescaled with parameters `min=10` and `max=90` to
      produce `IBUD_21`.
    - `IBUD_21` undergoes a threshold operation where `th=0` to yield
      `IBU_21`.
4.  Aggregation: `IBU_21` is processed via `aggregate mean` at
    `resolution=r` to generate `IBU_21_mean`.
5.  Parallel baseline processing:
    - `PP_18` loads `IBU_18`, which is then aggregated via
      `aggregate mean` at `resolution=r` to generate `IBU_18_mean`.
    - `PP_21` and `PP_18` feed into `RMSD_18_21` to compute root mean
      square difference between 2018 and 2021.
    - `RMSD_18_21` passes through a threshold operation with
      `lower_th=97` and `upper_th=99` to produce `CHM_raw`.
    - `CHM_raw` is filtered using a `sieve` with `n=8` to yield `CHM`.
    - `CHM` is processed through `aggregate mean` at `resolution=r` to
      produce `CHM_resampled`.
6.  Change detection and classification convergence:
    - `IBU_21_mean`, `IBU_18_mean`, and `CHM_resampled` feed into
      `change_continuous` to produce `IBUDC`.
    - `IBUDC` passes through `classify_change` to generate the final
      classified product `IBUC`.
    - `IBU_21_mean`, `IBU_18_mean`, and `CHM_resampled` also feed into
      `change_continuous_support` to produce `IBUDCS`.
    - `IBUDCS` passes through `classify_change` to generate the final
      classified support product `IBALCS` / `IBUCS`.

This approach ensures consistency between the two products and allows
for the unified implementation of the necessary methods. Additionally,
the use of 20 m mean aggregation (see 4.2.4) supports a consistent
definition of classified changes by considering the full 10 m resolution
for detecting changes. This means that both classes, increase and
decrease, are accessible and clearly defined.

## Derived layers based on aggregation

This section describes the production of the aggregated layers IMD 2021,
IMDC 1821, IBU 2021 with a 100 m spatial resolution. Geometric
aggregation rules follow the aggregation approach applied to the HRL
Imperviousness 2018 production. Please also refer to Chapter 4.2.4 for a
general description of the aggregation methods.

### Generation of the 100m status layers (IMD 2021, SBU 2021)

The 100m aggregated layers are generated using the mean aggregation
method described in Chapter 4.2.4. The IMD 2021 100m dataset uses the
mean aggregation method on the 10m IMD 2021 product (Figure 25).

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-e1f62854e110ab7a8729682405b63f7b.png"
style="width:433pt"
data-fig-alt="Processing graph and data workflow for deriving the Imperviousness Density (IMD) 2021 product within the Copernicus Land Monitoring Service High Resolution Layer production chain. The key entities and inputs include baseline data for 2018 (PP_18, NDVI_p0_18, CLCP_18, IMD_18, IBU_18), baseline data for 2021 (PP_21, NDVI_p0_21, CLCP_21), machine learning models (IMD_model, unet_predict), masking operations (IMD_MSK_18, IMD_MSK_21), calibration routines, and spatial aggregation. The sequential processing logic proceeds as follows: 1. Training and Baseline Preparation: - IF PP_18, CLCP_18, and IMD_18 are loaded, THEN they are used in unet_train to generate the IMD_model. - IF PP_18 and NDVI_p0_18 are loaded alongside IMD_18 and CLCP_18, THEN IMD_MSK_18 is generated via a mask operation. - IF CLCP_18 and IMD_18 are loaded, THEN IBU_18 is loaded as an input for calibration. 2. 2021 Prediction and Masking: - IF PP_21 and the IMD_model are processed, THEN unet_predict outputs RIMD_21 (raw imperviousness density for 2021). - IF RIMD_21, NDVI_p0_21, and CLCP_21 are loaded, THEN IMD_MSK_21 is generated via a mask operation. 3. Calibration and Application: - IF RIMD_21, CLCP_18, IBU_18, and IMD_18 are available, THEN the calibrate process generates IMD_calibration. - IF IMD_calibration, IMD_MSK_21, and NDVI_p0_21 are processed together, THEN apply_calibration produces the final IMD_21 product. 4. Final Aggregation: - IF IMD_21 is produced, THEN it undergoes aggregate_mean at a resolution of r (set to 20 m) to yield the final output IMD_21_resampled."
alt="Figure 25: Processing graph of the 100m aggregated IMD 21 layer. The target resolution is set to R = 100m" />

Processing graph and data workflow for deriving the Imperviousness
Density (IMD) 2021 product within the Copernicus Land Monitoring Service
High Resolution Layer production chain. The key entities and inputs
include baseline data for 2018 (PP_18, NDVI_p0_18, CLCP_18, IMD_18,
IBU_18), baseline data for 2021 (PP_21, NDVI_p0_21, CLCP_21), machine
learning models (IMD_model, unet_predict), masking operations
(IMD_MSK_18, IMD_MSK_21), calibration routines, and spatial aggregation.

The sequential processing logic proceeds as follows: 1. Training and
Baseline Preparation: - IF PP_18, CLCP_18, and IMD_18 are loaded, THEN
they are used in unet_train to generate the IMD_model. - IF PP_18 and
NDVI_p0_18 are loaded alongside IMD_18 and CLCP_18, THEN IMD_MSK_18 is
generated via a mask operation. - IF CLCP_18 and IMD_18 are loaded, THEN
IBU_18 is loaded as an input for calibration.

2.  2021 Prediction and Masking:
    - IF PP_21 and the IMD_model are processed, THEN unet_predict
      outputs RIMD_21 (raw imperviousness density for 2021).
    - IF RIMD_21, NDVI_p0_21, and CLCP_21 are loaded, THEN IMD_MSK_21 is
      generated via a mask operation.
3.  Calibration and Application:
    - IF RIMD_21, CLCP_18, IBU_18, and IMD_18 are available, THEN the
      calibrate process generates IMD_calibration.
    - IF IMD_calibration, IMD_MSK_21, and NDVI_p0_21 are processed
      together, THEN apply_calibration produces the final IMD_21
      product.
4.  Final Aggregation:
    - IF IMD_21 is produced, THEN it undergoes aggregate_mean at a
      resolution of r (set to 20 m) to yield the final output
      IMD_21_resampled.

Similarly, the SBU is derived from a mean aggregation to 100m from the
binary IBU 2021 layer (see Figure 26).

<img
src="High_Resolution_Layer_2021_ATBD_v1-media/img-a68ae214c7d079e079736cfdf6762d6c.jpeg"
style="width:433pt"
data-fig-alt="Impervious Built-Up Change (IBUC) processing workflow diagram containing 7 sequential steps and data inputs. 1. The process loads reference data IBUD_21_ref and preprocessed data PP_18. 2. IF IBUD_21_ref AND PP_18 are provided, THEN they are processed by unnet_train to generate IBUD_model. 3. The IBUD_model is combined with newly loaded preprocessed data PP_21 through unnet_predict to produce RIBUD_21. 4. RIBUD_21 is passed to a rescaling operation where min=10 and max=90, resulting in IBUD_21. 5. IBUD_21 undergoes thresholding with a threshold condition of th=0 to generate IBUU_21. 6. IBUU_21 is processed by aggregate_mean at a resolution=100 to produce the final output SBU_21. Process ends with the generation of the SBU_21 layer."
alt="Figure 26: Processing graph for the creation of the SBU layer as 100m mean aggregation from the 10m IBU layer" />

Impervious Built-Up Change (IBUC) processing workflow diagram containing
7 sequential steps and data inputs. 1. The process loads reference data
IBUD_21_ref and preprocessed data PP_18. 2. IF IBUD_21_ref AND PP_18 are
provided, THEN they are processed by unnet_train to generate IBUD_model.
3. The IBUD_model is combined with newly loaded preprocessed data PP_21
through unnet_predict to produce RIBUD_21. 4. RIBUD_21 is passed to a
rescaling operation where min=10 and max=90, resulting in IBUD_21. 5.
IBUD_21 undergoes thresholding with a threshold condition of th=0 to
generate IBUU_21. 6. IBUU_21 is processed by aggregate_mean at a
resolution=100 to produce the final output SBU_21. Process ends with the
generation of the SBU_21 layer.

### Generation of 100m change layers (IMDC 1821, SBUC 1821)

A unified workflow for producing products at lower resolutions has been
applied consistently across all products. Consequently, the aggregated
100m change products adhere to the same concept as detailed in sections
4.2.4 and 4.6.1.

## Confidence layers

Confidence layers are derived from deviations in the 10m status layer
predictions (IMD and IBU). For this, the U-Net classification is applied
multiple times using different models from nearby tiles (up to 10
predictions, depending on the availability of trained models). The
resulting standard deviation of the predictions is directly used as an
indicator for the classification confidence per pixel.

To create an intuitive confidence scale ranging from 0 to 100, the
standard deviation of each pixel’s predictions is used as the basis. A
standard deviation of 0 indicating full agreement across all model
predictions is always mapped to the maximum confidence value of 100.
Conversely, the minimum confidence value of 50 is assigned when there is
maximum disagreement, specifically when half of the binary classified
predictions (based on a 50% density threshold) are 0 and the other half
are 1. This ensures the confidence values reflect the level of consensus
among models in a consistent and interpretable way.

# Recognized technical issues

The production process of the HRL Imperviousness 2021 has encountered
several technical challenges, which have been carefully analysed and
addressed to improve the overall quality of the output. However, some
limitations remain inherent to the data and tools available.

Firstly, the absence of harmonized high-quality ground-truth data for
imperviousness (i.e. artificial imperviousness densities) presented a
significant challenge. As a result, the focus was set on utilizing the
previous IMD 2018 for calibration. While this approach provides a
workable solution and has shown itself to be superior to using sparsely
distributed sample points, it may also propagate existing limitations
from earlier stages to an unknown extent.

The inclusion of CLCplus Backbone as a reference for delineating
Imperviousness 2021 outlines has significantly increased overall
accuracy and the “look-and-feel” of the IMD 2021. However, it has also
introduced some drawbacks. Specifically, any commission errors present
in CLCplus Backbone are effectively transferred to IMD 2021. This issue
is compounded by the fact that model training also partially relies on
CLCplus Backbone, making it difficult to eliminate these errors.
Addressing this problem would require a better, independent, and
large-scale ground-truth dataset to ensure higher fidelity in both
calibration and prediction processes.

Another technical issue encountered relates to the use of the GDAL
library, which persists across all versions. Specifically, GDAL tends to
use pre-generated pyramids, if available, rather than accessing the
full-resolution data. This behaviour led to incorrect resampling of
low-resolution layers and, consequently, to erroneous outputs. To
rectify these errors, affected datasets required re-processing at full
resolution (i.e., intermediate layers without pyramids had to be
written) to ensure consistent processing. Users are therefore advised to
exercise caution when resampling layers containing internal pyramids,
such as those in HRL Imperviousness 2021 - to avoid introducing
unintended errors into derived datasets or analyses.

While the classifier has significantly improved, certain areas remain
challenging. Residual commission errors can still occur, particularly in
regions with spectral characteristics like impervious surfaces, such as
beaches, gravel fields, bare soil, or construction sites. Additionally,
as previously mentioned, the training data introduces some uncertainty;
unclear or imprecise boundaries in the reference data can lead to
increased confusion in the classification results.

Change detection remains a complex task despite notable improvements in
the methodology. The process relies on previous status layers that are
not re-processed with updated methods. The cumulative nature of errors
in different operations (change layer creation) poses additional
challenges. This accumulation can affect the reliability of change maps
and require continuous refinement and validation.

Detecting and calibrating imperviousness and built-up losses is
particularly difficult. These types of changes are rare and hard to
capture accurately, leading to challenges in ensuring precise
calibration and modelling. An additional complication arises from the
presence of semi-impervious surfaces, such as cobblestones, permeable
pavements and other porous surfaces- which are increasingly used in
urban design to reduce surface sealing. These materials introduce
sub-pixel level variability and spectral ambiguity, making them
difficult to detect and distinguish using remote sensing. Moreover,
there is often a lack of consistent reference data to guide the
calibration of such surfaces. This poses a challenge when assessing
imperviousness decreases, especially since urban redesign strategies
tend to replace fully sealed surfaces with partially permeable
alternatives rather than removing them entirely.

Despite these challenges, ongoing efforts continue to refine the
methodology and seek innovative solutions to enhance the accuracy and
reliability of the product.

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

Users shall make sure not to convey the impression to the public that
the user’s activities are officially endorsed by the European Union.

The user has all intellectual property rights to the products he/she has
created based on the Copernicus Land Monitoring Service products and
services.”

## Citation

When planning to publish a publication (scientific, commercial, etc.),
it shall explicitly mention:

> “This publication has been prepared using European Union’s Copernicus
> Land Monitoring Service information; \<insert all relevant DOI links
> here, if applicable\>” \[8\]

When developing a product or service using the products or services of
the Copernicus Land Monitoring Service, it shall explicitly mention:

> “Generated using European Union’s Copernicus Land Monitoring Service
> information; \<insert all relevant DOI links here, if applicable\>”

When redistributing a part of the Copernicus Land Monitoring Service
(product, dataset, documentation, picture, web service, etc.), it shall
explicitly mention:

> “European Union’s Copernicus Land Monitoring Service information;
> \<insert all relevant DOI links here, if applicable\>” \[8\]

\<insert all relevant DOI links here, if applicable\>” \[8\]

## Product technical support

Product technical support is provided by the product custodian through
Copernicus Land Monitoring Service desk \[9\]. Product technical support
does not include software specific user support or general GIS or remote
sensing support.

More information on the products can be found on the Copernicus Land
Monitoring Service website \[10\].

7 References https://sentiwiki.copernicus.eu/web/s2-processing \[2\]
Copernicus Sentinel Hub.

# List of abbreviations & acronyms

| Abbreviation | Name |
|----|----|
| AI | Artificial Intelligence |
| ATBD | Algorithm Theoretical Basis Document |
| AWS | Amazon Web Services |
| BOA | Bottom-Of-Atmosphere |
| CAφ | Harmonic coefficients (Constant, Amplitude, phase. Pre-processing output) |
| CHM | Refined change mask with sieving applied |
| CHM_raw | Threshold RMSD_18_21 to create a change mask |
| CHM_resampled | Aggregated version of the change mask (mean aggregation) |
| CL | Confidence layer |
| CLC | CORINE Land Cover |
| CLCP_18 | CLCplus Backbone 2018 |
| CLCP_21 | CLCplus Backbone 2021 |
| CLMS | Copernicus Land Monitoring Services |
| CNN | Convolutional Neural Network |
| CSCDA | Copernicus Space Component Data Access |
| EEA | European Environment Agency |
| EEA38+UK | The 32 member and 6 cooperating countries of the EEA, and UK |
| EO | Earth Observation |
| ESA | European Space Agency |
| GDAL | Geospatial Data Abstraction Library |
| GHSL | Global Human Settlement Layer |
| GIS | Geographic information system |
| GRD | Ground Range Detected |
| HRL | High Resolution Layer |
| IBU | Impervious Built-Up |
| IBU_18 | Impervious Built-Up 2018 update |
| IBU_18_mean | Aggregated version of the binary built-up 2018 (mean) |
| IBU_21 | Impervious Built-Up 2021 update |
| IBU_21_mean | Aggregated version of the binary built-up 2021 (mean) |
| IBUC | Impervious Built-Up Change |
| IBUCL | Confidence layer for Impervious Built-Up (10m) |
| IBUCS | Impervious Built-Up Change Support layer |
| IBUD_21 | Calibrated built-up-densities derived from raw predictions |
| IBUD_21_ref | Reference built-up density |
| IBUD_21_resampled | Aggregate mean of IBUD to lower resolution |
| IBUD_model | Model coefficients for the U-NET model used to predict built-up degree |
| IBUDC | Continuous change of built-up degrees |
| IBUDC_resampled | Aggregate mean of IBUDC to lower resolution |
| IBUDCS | Continuous change support of built-up degrees |
| IBUDCS_resampled | Aggregate mean of IBUDCS to lower resolution |
| IMCC | Imperviousness Change Classified |
| IMCC_resampled | Classify change using IMDC_resampled |
| IMCCS | Imperviousness Change Classified Support layer |
| IMCCS_resampled | Classify change support using IMDCS_resampled |
| IMD | Imperviousness Density |
| IMD_18 | Imperviousness Density 2018 update |
| IMD_21 | Imperviousness Density 2021 update |
| IMD_21_resampled | Imperviousness Density, 100m |
| IMD_MSK_18 | Mask IMD_18 and CLCP_18 for 2021 imperviousness density calibration |
| IMD_MSK_21 | Mask RIMD_21 and CLCP_21 for 2021 imperviousness density calibration |
| IMD_calibration | Calibration coefficients to map NDVI to IMD |
| IMD_model | Model coefficients for the U-NET model used to predict imperviousness density |
| IMDC | Imperviousness Change |
| IMDC_resampled | Imperviousness Change |
| IMDCL | Confidence layer for Imperviousness Density (10m) |
| IMDCS | Imperviousness Change Support layer |
| IMDCS_resampled | Imperviousness Change Support layer |
| JRC | Joint Research Center |
| L1C | Sentinel-2 Level-1C |
| L2A | Sentinel-2 Level-2A |
| MSB | Microsoft Building Footprints |
| NDVI | Normalized Difference Vegetation Index |
| NDVI_p0_18 | NDVI reference for 2018 |
| NDVI_p0_21 | NDVI reference for 2021 |
| OSM | Open Street Map |
| PP_18 | Sentinel-2 pre-processing: Harmonic coefficients and quantiles for 2018 |
| PP_21 | Sentinel-2 pre-processing: Harmonic coefficients and quantiles for 2021 |
| PUM | Product User Manual |
| Q\[N\] | N% Quantile (e.g. Q20) (Pre-processing output) |
| R | Resolution |
| RIBUD | RAW imperviousness built-up density (AI model output) |
| RIBUD_21 | Direct predictions from the U-NET model for 2021 (built-up) |
| RIBUD_21_sd | Standard deviations of RIBUD |
| RIMD | RAW imperviousness density (AI model output) |
| RIMD_21 | Direct predictions from the U-NET model for 2021 (imperviousness) |
| RIMD_21_sd | Standard deviations of RIMD |
| RMSD | Root mean squared deviation |
| RMSD_18_21 | Root mean squared deviation between 2018 and 2021 |
| SAR | Synthetic-Aperture Radar |
| SBCC | Share of Built-Up Change Classified |
| SBCCS | Share of Built-Up Change Classified Support layer |
| SBU | Share of Built-Up |
| SBU_21 | Share of Built-Up 2021 update |
| SBUC | Share of Built-Up Change |
| SBUCS | Share of Built-Up Change Support layer |
| SCL | Scene Classification Layer |
| U-Net | Convolutional Neural Network |
| UK | United Kingdom |
| UTM | Universal Transverse Mercator |
| VHR | Very High Resolution |

# References

\[1\] European Space Agency. Sentinel-2 Processing Documentation (2023).
<https://sentiwiki.copernicus.eu/web/s2-processing>

\[2\] Copernicus Sentinel Hub. Sentinel-2 Processing Collection:
Processing Baseline (2023).
<https://sentiwiki.copernicus.eu/web/s2-processing#S2Processing-Collection1ProcessingBaselineS2-Processing-Collection-Processing-Baseline>

https://sentiwiki.copernicus.eu/web/s2-processing#S2Processing-Collection-1ProcessingBaselineS2-Processing-Collection-Processing-Baseline
\[3\] Copernicus Space Component Data Access.

\[3\] Copernicus Space Component Data Access. Optical VHR Coverage Over
Europe: VHR Image 2021 (2023).
<https://dataspace.copernicus.eu/explore-data/data-collections/copernicus-contributing-missions/collections-description/VHR-IMAGE-2021>

2021 (2023).
https://dataspace.copernicus.eu/explore-data/data-collections/copernicus-contributing-missions/collections-description/VHR-IMAGE-2021
\[4\] OpenCV Documentation.

\[4\] OpenCV Documentation. Image Processing: Shape Transformation
Functions (Version 3.4). OpenCV (2023).
<https://docs.opencv.org/3.4/d3/dc0/group__imgproc__shape.html>

OpenCV (2023).
https://docs.opencv.org/3.4/d3/dc0/group\_\_imgproc\_\_shape.html \[5\]
Ronneberger, O., Fischer, P., & Brox, T. (2015).

\[5\] Ronneberger, O., Fischer, P., & Brox, T. (2015). U-net:
Convolutional networks for biomedical image segmentation. In *The
International Conference on Medical image computing and
computer-assisted intervention* (pp. 234-241). Springer, Cham.

\[6\] Corbane, C., Syrris, V., Sabo, F., Politis, P., Melchiorri, M.,
Pesaresi, M., … & Kemper, T. (2021). Convolutional neural networks for
global human settlements mapping from Sentinel-2 satellite imagery.
*Neural Computing and Applications*, 33(12), 6697-6720.

\[7\] Tong, X.-Y., Xia, G.-S., Lu, Q., Shen, H., Li, S., You, S., &
Zhang, L. (2020). Land-cover classification with high-resolution remote
sensing images using transferable deep models. *Remote Sensing of
Environment*, 237(111322), 111322. doi:10.1016/j.rse.2019.111322.

Data Policy (2025). https://land.copernicus.eu/en/data-policy \[9\]
Copernicus Land Monitoring Service (CLMS). Contact Service Helpdesk
(2025) https://land.copernicus.eu/en/contact-service-helpdesk \[10\]
Copernicus Land Monitoring Service. Homepage (2025).

\[8\] Copernicus Land Monitoring Service. Data Policy (2025).
<https://land.copernicus.eu/en/data-policy>

\[9\] Copernicus Land Monitoring Service (CLMS). Contact Service
Helpdesk (2025).
<https://land.copernicus.eu/en/contact-service-helpdesk>

\[10\] Copernicus Land Monitoring Service. Homepage (2025).
<https://land.copernicus.eu/>

\[11\] Imperviousness density 2015 (Raster 20 m and 100 m), Europe,
3-yearly. Copernicus Land Monitoring Service.
<https://land.copernicus.eu/en/products/high-resolution-layer-imperviousness/imperviousness-density-2015>

https://land.copernicus.eu/en/products/high-resolution-layer-imperviousness/imperviousness-density-2015

# Annex 1 - Cloud mask weighting

All processes relying on weighted approaches (Ordinary least squares and
quantiles calculations) use the following assigned weighting based on
the Sen2Cor cloud masks that come along with Sentinel-2 L2A products:

<div class="tbl-caption">

Table 6: Summary of weights applied during the pre-processing. Class
code and class name refer to the Sen2Cor Scene-classification Layer
(SCL)

</div>

|            |                          |              |
|------------|--------------------------|--------------|
| Class code | Class name               | Weight value |
| 0          | No data                  | 0            |
| 1          | Saturated or defective   | 0            |
| 2          | Dark area pixels         | 0            |
| 3          | Cloud shadows            | 10           |
| 4          | Vegetation               | 50           |
| 5          | Bare soils               | 50           |
| 6          | Water                    | 50           |
| 7          | Cloud low probability    | 10           |
| 8          | Cloud medium probability | 5            |
| 9          | Cloud high probability   | 1            |
| 10         | Thin cirrus              | 1            |
| 11         | Snow                     | 1            |
