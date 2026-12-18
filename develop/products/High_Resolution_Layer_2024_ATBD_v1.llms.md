# High Resolution Layer Imperviousness 2024 – Algorithm Theoretical Basis Document (ATBD)

Copernicus Land Monitoring Service

This Algorithm Theoretical Basis Document details the scientific foundations, processing workflows, and deep learning methodologies used to generate the High-Resolution Layer Imperviousness 2024 datasets within the Copernicus Land Monitoring Service. Focusing on Sentinel-2 time series analysis and U-Net convolutional neural networks, the document explains advanced calibration techniques, harmonic feature extraction, and change detection procedures designed to separate real environmental transitions from technical adjustments across the EEA38 region.

Published

May 8, 2026

Keywords

Algorithm Theoretical Basis Document, Imperviousness Density, U-Net architecture, Sentinel-2 time series, deep learning, change detection, radiometric calibration, feature extraction, land cover classification, root mean squared deviation, Copernicus Land Monitoring Service

**Website:** [**https://land.copernicus.eu/**](https://land.copernicus.eu/)  
**License:** [**CC BY 4.0creative-commonshttps://creativecommons.org/licenses/by/4.0/**](https://creativecommons.org/licenses/by/4.0/)

# 1 Executive Summary

Copernicus is the Earth Observation component of the European Union’s Space Program. It offers space-based Earth observation and in situ (non-space) data as well as thematic data products. Copernicus data and products are freely and openly accessible to its users and six thematic Copernicus services (atmosphere monitoring, marine environment monitoring, land monitoring, climate change, emergency management and security) offer various operational thematic data products and services.

The Copernicus Land Monitoring Service (CLMS) provides geographical information on land cover and its changes, land use, vegetation state, water cycle and earth surface energy variables to a broad range of users in Europe and across the world for various domains and applications. CLMS is jointly implemented by the European Environment Agency (EEA) and the European Commission’s Directorate-General Joint Research Centre (JRC).

The High-Resolution Layer (HRL) Imperviousness is part of the pan-European CLMS portfolio that currently covers the EEA38+UK countries. It consists of two products: Imperviousness and Impervious Built-Up, along with their derived and supporting layers.

All layers contained here are derived from high-resolution optical satellite image time series (Sentinel-2) via automatic image processing methods and provide dedicated information on Impervious and Built-Up surfaces during the reference year 2024 (i.e. status) and detected dynamics between 2021 and 2024 (i.e. change). The aim of these layers is to provide reliable status and updates on artificial sealing characteristics across Europe to facilitate environmental monitoring applications, regional and transnational analyses and, generally, to support decision-making that is based on spatial evidence.

This Algorithm Theoretical Basis Document (ATBD) describes and justifies the algorithms used to generate the HRL Imperviousness 2024 by describing each element of the processing, allowing users to understand the details of the products.

# 2 Background of the document

## 2.1 Scope

The Algorithm Theoretical Basis Document (ATBD) provides in-depth technical insights and explanations of the underlying methodologies of HRL Imperviousness 2024. It is intended for users such as data scientists, developers, and researchers who need a detailed technical understanding. It does not serve general informational purposes like describing product characteristics, usage, or support details, these are covered in the Product User Manual (PUM) instead.

## 2.2 Content and structure

The document is structured as follows:

- Chapter 3 gives an overview of the project
- Chapter 4 specifies production methodology and its workflows
- Chapter 5 summarizes the recognized technical changes
- Chapter 6 lists the relevant references

# 3 Project Overview

The aim of this HRL Imperviousness 2024 production is the update and continuity of HRL Imperviousness, the contained Imperviousness Density and Impervious Built-Up products as well as their respective derived layers for the reference year 2024. A generalized overview of the products and layers of this production is given in Figure 1 below. The workflow encompasses data pre-processing, classification, and postprocessing to ensure the information remains accurate and relevant.

The technical aspects of the data processing and algorithmic methodologies used in this project are discussed in detail in the following chapters. These sections provide comprehensive insights into the scientific foundations, the computational steps involved, and the measures taken to maintain robustness of the production of the 2024 reference year.

![High-Resolution Layer (HRL) Imperviousness processing architecture and workflow diagram consisting of input data streams, auxiliary inputs, a core processing module, and output product layers. The workflow is structured into sequential processing stages: 1. Input data ingestion begins with Multispectral Satellite Images (Sentinel-2) passing through preprocessing to generate Percentiles (20% for 10 m and 20 m bands, 90% for Normalised Difference Vegetation Index (NDVI)) and NDVI Timeseries Parametrization ('Harmonics'). 2. Training and auxiliary inputs are ingested in parallel, consisting of High-Resolution Layer Imperviousness Density (HRL IMD 2021), Building Footprints, and CORINE Land Cover Plus Basic Batches (CLCplus BB 2021/23). 3. All inputs feed into the Core Processing Module including Machine Learning. 4. The Core Processing Module generates multiple output product layers across different spatial resolutions (10 m, 20 m, and 100 m) and categories, structured as follows: - Imperviousness Density (IMD) layers: IMD 10 m, IMD 100 m, and Imperviousness Density Classes (IMDCL 20 m). - Impervious Built-Up (IBU) layers: IBU 10 m, Sealed Built-Up (SBU 100 m), and Impervious Built-Up Classes (IBUCL 20 m). - Imperviousness Change (IMDC) layers: IMDC 20 m, IMDC 100 m, and Imperviousness Change Classes (IMCC 20 m). - Imperviousness Change Status (IMDCS) layers: IMDCS 20 m and IMDCS 100 m. - Impervious Built-Up Change (IBUC) layers: IBUC 20 m, Sealed Built-Up Change (SBUC 100 m), and Sealed Built-Up Change Classes (SBCC 100 m). - Impervious Built-Up Change Status (IMBUCS / SBUCS / SBCCS) layers: IBUCS 20 m, SBUCS 100 m, and SBCCS 100 m.](High_Resolution_Layer_2024_ATBD_v1-media/img-1a35fafc5f5b8881d7b4cf8fd536a010.jpeg)

Figure 1: High-level overview of the input data and final products and layers of HRL Imperviousness 2024.

For abbreviations, value ranges, and product descriptions, please refer to the corresponding chapters.

# 4 Product Methodology and Workflow

This chapter describes the applied approaches to derive the HRL Imperviousness 2024 products in detail. The production of HRL Imperviousness 2024 combines state-of-the-art image and time-series analysis techniques to leverage the full potential of the dense Sentinel-2 time series. While the overall generic production workflow is based on the process applied in 2018, notable methodological improvements have been introduced to produce the 2021 dataset and have been applied to the production of 2024 in a similar manner. These enhancements include a refined approach to classify sealing outlines and built-up areas, distinguishing this production from the previous HRL Imperviousness 2018 workflow. Figure 2 below provides a schematic representation of the workflow, which is further detailed in the subsequent chapters. It effectively illustrates the full dependency tree of the project. Each component of the workflow has been carefully designed to maximize the accuracy and reliability of the derived layers while maintaining a clear topological order of all processing steps. Subgraphs for target products are provided and explained in the respective chapters of this document. All abbreviations used in Figure 2 are described in Table 1 below.

![Processing workflow diagram for the Copernicus Land Monitoring Service High Resolution Layer Imperviousness 2024 production, showing data loading, machine learning model training, calibration, thresholding, aggregation, and continuous change derivation steps. Key inputs loaded at the start of the process include: - IMD_21: Imperviousness Density for reference year 2021 - CLCP_21: CORINE Land Cover product / CLC+ for 2021 - PP_21: Post-processing or predictor data for 2021 - IBU_24_ref: Impervious Built-Up reference data for 2024 - NDVI_p0_21: Normalised Difference Vegetation Index percentile 0 for 2021 - IBU_21: Impervious Built-Up for 2021 - CLCP_23: CORINE Land Cover product / CLC+ for 2023 - PP_24: Post-processing or predictor data for 2024 - NDVI_p0_24: Normalised Difference Vegetation Index percentile 0 for 2024 - CHM_raw: Canopy Height Model raw data Processing logic and sequential dependencies: 1. Data loading operations feed into masking, model training, and calibration steps. Specifically, IMD_21 and PP_21 are masked using IMD_MSK_21 (derived from IMD_21, CLCP_21, and NDVI_p0_21) to perform IMD_calibration (IMD_calibration). 2. Machine learning models are trained using U-Net architecture: unet_train using PP_21 and IBU_24_ref generates IBUD_model, while unet_train using CLCP_21, PP_21, and IMD_21 generates IMD_model. 3. Prediction steps (unet_predict and unet_predict_sd) generate raw imperviousness density (RIMD_24, RIMD_24_sd) and built-up layers (RIBU_24, RIBU_24_sd). 4. Root Mean Square Difference layers are calculated: RMSD_21_24 and RMSD_21_24. 5. Canopy Height Model (CHM) is processed using a sieve filter (sieve: n=8) on thresholded CHM_raw data. 6. IMD_24 is produced by applying calibration (apply_calibration) using IMD_MSK_24 (masked via CLCP_23 and NDVI_p0_21) and the calibrated IMD model output. 7. IBU_24 is derived by applying a threshold (threshold: th=0) to the predicted RIBU_24. 8. Resampling and aggregation steps (aggregate_mean, aggregate_max with resolution=r or resolution=100) are performed on IMD_21, IMD_24, CHM, IBU_21, IBU_24, and SBU_24 to generate resampled and mean products (IMD_21_resampled, IMD_24_resampled, CHM_resampled, IBU_21_mean, IBU_24_mean, SBU_24). 9. Continuous change and change support layers are calculated from the resampled products: IMDC (change_continuous), IMDCS (change_continuous_support), IBUDC (change_continuous), and IBUDCS (change_continuous_support). 10. Final classification of change (classify_change) and aggregate mean change processing generate the end-state products: IMCC, IMCC_resampled, IMCCS, IMCCS_resampled, IBUC, SBUC, SBCC, IBUCS, SBUCS, and SBUCCS.](High_Resolution_Layer_2024_ATBD_v1-media/img-50f7259b4db84894586adcecdeddd2d5.png)

Figure 2: The HRL Imperviousness 2024 processing graph includes all interim and final layers created during the processing. Note that the process remained the same as in the 2021 production

Table 1: Abbreviations and short description of all interim and final layers

| Abbreviation | Description | Type |
|----|----|----|
| CHM | Refined change mask with sieving applied | Change detection input |
| CHM_raw | Threshold RMSD_21_24 to create a change mask | Change detection (interim) |
| CHM_resampled | Aggregated version of the change mask (mean aggregation) | Change detection input |
| CLCP_21 | CLCplus Backbone 2021 | Reference |
| CLCP_24 | CLCplus Backbone 2024 | Reference |
| IBU_21 | 2021 built-up (binary) | Reference |
| IBU_21_mean | Aggregated version of the binary built-up 2021 (mean) | Reference |
| IBU_24 | Impervious Built-Up | Status, final output (10m) |
| IBU_24_mean | Mean aggregation of IBU_24 to lower resolution | Interim layer |
| IBUC | Impervious Built-Up Change | Classified change, final output (20m) |
| IBUCL | Confidence layer for Impervious Built-Up | Confidence, final output (10m) |
| IBUCS | Impervious Built-Up Change Support layer | Classified change, final output (20m) |
| IBUD_24 | Calibrated built-up-densities derived from raw predictions | Interim layer |
| IBUD_24_ref | Reference built-up density | Reference |
| IBUD_24_resampled | Aggregate mean of IBUD to lower resolution | Interim layer |
| IBUD_model | Model coefficients for the U-NET model used to predict built-up degree | Model coefficients |
| IBUDC | Continuous change of built-up degrees | Continuous change |
| IBUDC_resampled | Aggregate mean of IBUDC to lower resolution | Continuous change |
| IBUDCS | Continuous change support of built-up degrees | Continuous change |
| IBUDCS_resampled | Aggregate mean of IBUDCS to lower resolution | Continuous change |
| IMCC | Imperviousness Change Classified | Final output (20m) |
| IMCC_resampled | Classify change using IMDC_resampled | Change using |
| IMCCS | Imperviousness Change Classified Support layer | Final output (20m) |
| IMCCS_resampled | Classify change support using IMDCS_resampled | Change support |
| IMD_21 | 2021 Imperviousness Density | Reference |
| IMD_24 | Imperviousness Density | Status, final output (10m) |
| IMD_24_resampled | Imperviousness Density, 100m | Status, final output (100m) |
| IMD_MSK_21 | Mask IMD_21 and CLCP_21 for 2024 imperviousness density calibration | Binary mask |
| IMD_MSK_24 | Mask RIMD_24 and CLCP_23 for 2024 imperviousness density calibration | Binary mask |
| IMD_calibration | Calibration coefficients to map NDVI to IMD | Calibration Coefficients (NDVI vs IMD) |
| IMD_model | Model coefficients for the U-NET model used to predict imperviousness density | Model coefficients |
| IMDC | Calculate continuous change of imperviousness density | Continuous change |
| IMDC_resampled | Imperviousness Change | Continuous change, final output (20m, 100m) |
| IMDCL | Confidence layer for Imperviousness Density | Confidence, final output (10m) |
| IMDCS | Calculate continuous change support of imperviousness density | Continuous change, final output (20m, 100m) |
| IMDCS_resampled | Imperviousness Change Support layer | Mean of IMDCS |
| NDVI_p0_21 | NDVI reference for 2021 (extracted from PP_21) | Timeseries parametrization |
| NDVI_p0_24 | NDVI reference for 2024 (extracted from PP_24) | Timeseries parametrization |
| PP_21 | Sentinel-2 pre-processing: Harmonic coefficients and quantiles for 2021 | Timeseries parametrization |
| PP_24 | Sentinel-2 pre-processing: Harmonic coefficients and quantiles for 2024 | Timeseries parametrization |
| RIBUD_24 | Direct predictions from the U-NET model for 2024 (built-up) | Raw prediction |
| RIBUD_24_sd | Standard deviations of RIBUD | Standard deviation |
| RIMD_24 | Direct predictions from the U-NET model for 2024 (imperviousness) | Raw prediction |
| RIMD_24_sd | Standard deviations of RIMD | Standard deviation |
| RMSD_21_24 | Root mean squared deviation between 2021 and 2024 (Harmonics) | Change detection (interim) |
| SBCC | Share of Built-Up Change Classified | Classified change, final output (100m) |
| SBCCS | Share of Built-Up Change Classified Support layer | Classified change, final output (100m) |
| SBU_24 | Share of Built-Up | Status, final output (100m) |
| SBUC | Share of Built-Up Change | Continuous change, final output (100m) |
| SBUCS | Share of Built-Up Change Support layer | Continuous change, final output (100m) |

## 4.1 Input data collection and pre-processing

The mapping and processing of HRL Imperviousness 2024 primary products heavily rely on high-resolution time series Earth Observation (EO) data from the Copernicus Sentinel missions. This section outlines the role of Sentinel-2 imagery, the challenges associated with optical data, and the rationale behind the chosen methodologies for product generation.

### 4.1.1 Satellite input data

High-Resolution time series EO data from the Copernicus Sentinel missions form the core for the mapping and processing of the HRL Imperviousness 2024 primary products. Sentinel-2 is nowadays a well-established source of optical time-series imagery. The combined dataset of the twin-satellite constellations provides a 5-day revisit time at the equator with even shorter revisit times towards the Poles. Clouds (and cloud shadows) remain a significant drawback for optical sensors, reducing the number of clear sky observations. Although a combination with high-resolution Synthetic Aperture Radar (SAR) data from the Sentinel-1 satellite constellation - specifically the Interferometric Wide (IW) swath Ground Range Detected (GRD) products - is possible when applying the processing methodology, only optical data was considered for the production. The reason for this is that the optical data already leads to highly accurate output products, reducing dependencies on the overall production workflow.

The HRL Imperviousness 2024 products were generated using Sentinel-2 Level-2A (L2A) data, which provides Bottom-Of-Atmosphere (BOA) reflectance images. The classification process utilized data from the reference period of January 1, 2024, to December 31, 2024, while training was conducted using data from the same period in 2021. The full annual time series for 2021/2024 was used, with all scenes downloaded from the Amazon Web Services (AWS) cloud platform. The L2A data was used directly as provided on AWS.

The L2A product is derived from the associated Level-1C (L1C) products using the Sen2Cor processor \[1\]. Sen2Cor has undergone several improvements over time, which are reflected in different processor versions and documented through corresponding Processing Baselines (PBs).

The L2A dataset used in this production was retrieved via AWS commercial buckets, the dataset predominantly consisted of Processing Baseline 5.10 and above. To ensure temporal continuity and compatibility with models trained on previous versions, an automatic baseline correction was applied. This involved subtracting the radiometric offset introduced in PB \>4.00 to align the new data with the value range of the pre-shift versions.

Regarding the comparison with IMD 21, no significant deviations in processing results linked to recent processor advancements were observed. It is noted that frequent changes in data calibration present a recurring challenge for time-series stability rather than an immediate improvement. To address known limitations in standard Sen2Cor cloud masking, robust data reduction and statistical parameterization steps were applied (Section 4.1.2) to ensure data quality.

### 4.1.2 Sentinel-2-based input features

The dense optical time series offered through the Sentinel-2 satellite constellation delivers unprecedented observation capacity. However, this also requires performing data reduction procedures to efficiently extract the relevant features associated with impervious areas. Two main approaches can be considered for data reduction: (1) extracting temporal statistics based on seasonal to annual data (this also refers to a cloud-free best-pixel image composite), and (2) applying a time-series modelling approach to reduce the information content into a pre-defined set of model coefficients.

For this HRL Imperviousness production, features derived from both approaches were used in combination. This dual strategy was adopted to take advantage of the complementary information provided by each method. Specifically, statistical features, such as band quantiles, were computed for the 10 m resolution input bands (i.e., B02, B03, B04, B08) and for B12 over the defined reference period, to capture spectral characteristics of the surface. Concurrently, the temporal behavior of the landscape was characterized by using a modelling approach based on a combination of polynomial and harmonic functions fitted to the time series of the Normalized Difference Vegetation Index (NDVI). This modeling captures the temporal dynamics of vegetation and phenology, which can be critical in distinguishing between impervious and non-impervious surfaces over time.

The features generated from both the statistical and time series modelling approaches were jointly fed into the classifier. This integrated feature set enhances the classification process by providing both robust spectral summaries and detailed temporal signatures, improving the overall accuracy and stability of the impervious surface classification.

### 4.1.3 VHR data

The ESA Copernicus Space Component Data Access (CSCDA) dataset VHR_IMAGE_2024 was used for quality control and product verification wherever possible. This dataset consists of one cloud-free Very-High Resolution (VHR) optical coverage of EEA38+UK territory (including all islands and French Overseas Departments) acquired within the vegetation seasons in 2023-2024-2025. This dataset is the result of VHR acquisition from several contributing missions:

- Pleiades (2m native)
- Pleiades Neo (2m native)
- Geosat-2 (2m - Super Resolution)
- Vision-1 (2m - True Sharp)

Acquisition years of this dataset being 2023-2024-2025, some uncertainties may be induced during verification. Additional open datasets (e.g. Google Earth, Bing Imagery, National geoportals, etc.) were used as cross-reference when needed.

### 4.1.4 Reference databases

The reference database, (see Product User Manual 2015 \[11\] for more information) as used for the absolute calibration of the Imperviousness Densities 2015 and 2018 layers, was not updated and used to produce the 2024 layer.

However, the product verification database, which was set up independently for the 2015 and 2018 production, has been updated and used for the thematic assessment of HRL Imperviousness 2024 layers.

### 4.1.5 Other ancillary data

In the production of HRL Imperviousness 2024, most dependencies on various in-situ datasets were successfully reduced. For the Impervious Built-Up, only building footprints (such as OSM, Microsoft buildings, and Google building footprints) are required, streamlining the process while maintaining high quality.

Similarly, for the Imperviousness layers, reliance is solely on the HRL Imperviousness 2021 and CLCplus Backbone 2021 for classifier training as well as CLCplus Backbone 2023 for IMD calibration. Please note that the CLCplus Backbone layer is not available for the production year 2024, which required a slight adaptation of the masking scheme. This is described in chapter 4.3.2. In addition, the same building footprints as used for the Impervious Built-Up production serve as input for calibration to retrieve samples of 100% IMD.

This refinement has simplified the workflow and increased efficiency without compromising the quality of the output products. All datasets used in production are summarized in Table 2.

Table 2: List of ancillary data used for the production of HRL Imperviousness 2024

| Name | Type | Source/Reference |
|----|----|----|
| OSM buildings | Building footprints | [OSM](https://www.openstreetmap.org/), (from [Geofabrik](https://geofabrik.de/), accessed 12/2023) |
| MSB buildings | Building footprints | [MSB](https://planetarycomputer.microsoft.com/dataset/ms-buildings) (processing date 25.04.2023) |
| Google open buildings | Building footprints | [Open buildings v3](https://sites.research.google/gr/open-buildings/) |
| CLCplus Backbone 2021 (Class 1) | Imperviousness reference | [CLCplus Backbone](https://land.copernicus.eu/en/products/clc-backbone) |
| Imperviousness Density (IMD) 2021 | Imperviousness reference | [HRL Imperviousness](https://land.copernicus.eu/en/products/high-resolution-layer-imperviousness) |
| CLCplus Backbone 2023 (Class 1) | Imperviousness calibration | [CLCplus Backbone](https://land.copernicus.eu/en/products/clc-backbone) |
| Impervious Built-Up (IBU) 2021 | Imperviousness calibration | [HRL Imperviousness](https://land.copernicus.eu/en/products/high-resolution-layer-imperviousness) |

## 4.2 General methods used in production

In the following chapters, detailed descriptions of the general processes required to derive all HRL Imperviousness 2024 products are provided. The overall production workflow, illustrated in Figure 2, presents an overview that employs generalized algorithms, which are described here in depth. The graph nodes contain the names of specific algorithms, which primarily include aggregation methods, U-Net training, and prediction. All methods are explained below and further elaborated in the subsequent subchapters. Following this, derivations for individual products are presented.

### 4.2.1 Pre-processing

During satellite data pre-processing, quantiles and harmonic coefficients are calculated to support subsequent model training and prediction (as described below). The entire set of these features is utilized comprehensively in the modeling process. The pre-processed feature sets are referred to as **PP_21** and **PP_24**, depending on the respective year in the following description.

Pre-processing of a specific year includes the following parametrizations (Table 3).

Table 3: Overview of parameterizations used to create a specific reference year.

| Pre-processing Outputs | Details |
|----|----|
| Quantiles | q20\* of bands B02, B03, B04, B05, B06, B07, B08, B8A, B11, B12; q90 of NDVI |
| Harmonics | NDVI, degree 3 (see Calculation of harmonic coefficients) |

\* Lower quantiles effectively reduce the remaining influence of clouds from imperfect cloud masks, while still preserving key spectral information.

#### 4.2.1.1 Calculation of quantiles

As part of the pre-processing, quantiles are calculated in a weighted manner using a specific band from all available scenes, with weights based on the Sentinel-2 L2A Scene Classification Layer (SCL) mask (see Table 7 in Annex 1).

![Quantile calculation processing workflow diagram with two input data streams, a central processing operator, and an output layer. 1. Input data consists of a 'Timeseries' of raster scenes providing values as a function of time \$f(t)\$ and a corresponding 'Cloud Mask' providing the mask layer (MSK) based on the Sentinel-2 L2A Scene Classification Layer. 2. Both inputs feed into a central quantile operator (Q) alongside a parameter input specifying the quantile percentage (N). 3. If the timeseries values and cloud masks are processed with a given quantile percentage N, then the operator outputs a weighted quantile layer designated as 'QN' (for example, Q20 representing the 20th percentile). Process ends with the generation of the QN output layer, which preserves key spectral information while reducing cloud influence.](High_Resolution_Layer_2024_ATBD_v1-media/img-6adc9623e3bd5decce60845d70670bdb.jpeg)

Figure 3: Simplified workflow for the calculation of quantiles

The process involves using a time series of a specific band or index, along with the corresponding cloud masks (SCL). This method ensures that only relevant data points, unaffected by clouds, contribute to the quantile calculation. The quantile number, N, indicates the specific quantile being calculated. For example, if N is set to 20%, the resulting output layer is labeled as “Q20”. This layer represents the 20th percentile of the data, providing a clear representation of the distribution of the values within the selected band (see Figure 3).

#### 4.2.1.2 Calculation of harmonic coefficients

This pre-processing step transforms a variable number of input observations into a fixed set of model curve coefficients. This is done by fitting the following function to the input time series to retrieve the model curve coefficients \\p_0\\ and \\a_k\\ (for a function of order N):

\\f(t) = p_0 + \sum\_{k=0}^{N} a_k \sin(k\omega t + \phi_k)\\

This fitting process can be applied to any input band; in the context of HRL Imperviousness 2024, it is specifically applied to the NDVI time series. The coefficients are subsequently used for various operations in the process. The calculation requires input like those needed for quantile calculation. In this context, the number N represents the order of the harmonic series, with a default value of N=3. The model coefficients serve to approximate the full time series of a certain band or index. These coefficients are calculated using a weighted ordinary least squares approach. The output consists of a set of 3N+1 coefficients, which includes coefficients for the amplitude and phase of each mode, plus a constant term. This set of coefficients is abbreviated as “CA\\\phi\\” (Constant, Amplitude, Phase) (see Figure 4).

![Data processing flowchart illustrating the integration of satellite image time series and cloud masks to calculate harmonic coefficients or quantiles. The process involves two primary parallel input streams: 1. A series of spatial data frames representing a 'Timeseries' yielding a function \$f(t)\$. 2. A corresponding series of spatial data frames representing a 'Cloud Mask' yielding mask input 'MSK'. Both inputs feed into a central mathematical processing node that applies a summation equation containing variables \$N\$, \$C_k\$, \$\omega\$, and \$\phi\$. The processing node outputs a final resulting data layer designated as 'CA\$\Phi\$'.](High_Resolution_Layer_2024_ATBD_v1-media/img-684316b1256e22e2203dd28082660b29.jpeg)

Figure 4: Simplified workflow for the calculation of harmonic coefficients

### 4.2.2 Root mean squared deviation

The first derived interim layer is obtained by calculating the Root Mean Squared Deviation (RMSD) using the harmonic coefficients of the NDVI from two distinct years. This RMSD serves as a proxy for detecting possible land-cover changes and is used to derive a change mask which is consistently used throughout the production of every change layer provided with HRL Imperviousness 2024.

Figure 5 below shows the dependencies for the RMSD calculation from the pre-processed data: The pre-processed data of 2021 and 2024 (PP21 and PP24) is used to derive the RMSD of the NDVI time series of two years.

![Data processing flowchart illustrating the sequential steps for calculating root-mean-square deviation (RMSD) or quantiles from pre-processed satellite image time series data. The process involves two parallel input loading steps that feed into a central calculation process. 1. Step 1a: Load pre-processed data product PP_21. 2. Step 1b: Load pre-processed data product PP_24 in parallel with PP_21. 3. Step 2: Both input products (PP_21 and PP_24) are directed into the processing unit for RMSD calculation. 4. Final outcome: The processing unit executes the operation, resulting in output product RMSD_21_24.](High_Resolution_Layer_2024_ATBD_v1-media/img-db77caa47e6442b9b0f759ccf0bc5edf.jpeg)

Figure 5: Subgraph showing the dependencies for the Root Mean Squared Deviation (RMSD) calculation from the pre-processed data

For identifying changes in built-up and impervious areas, the NDVI time series is particularly sensitive and effective.

The RMSD is mathematically represented as follows:

\\\text{RMSD}^2 = \frac{1}{T} \int\_{0}^{T} (f_1(t) - f_2(t))^2 dt \propto \sum\_{k=0}^{N} (C\_{k,1} - C\_{k,2})^2\\

By using the harmonic model coefficients (\\C_k\\) as input, this calculation simplifies determining the Euclidean distance between the coefficients of the two years. This simplification allows for a fast and efficient computation of an independent change indicator (see Figure 6).

![Data processing flowchart illustrating the calculation of Root Mean Square Difference (RMSD) for Copernicus Land Monitoring Service (CLMS) High Resolution Layers (HRL) processing. 1. Input data consists of two time series or bands labeled 'CΑΦ 21' (representing Normalised Difference Vegetation Index, NDVI) and 'CΑΦ 24'. 2. The input data stream 'CΑΦ 21' feeds into the central RMSD calculation node as variable Y1. 3. The input data stream 'CΑΦ 24' feeds into the central RMSD calculation node as variable Y2. 4. The central RMSD node processes inputs Y1 and Y2 to compute the Root Mean Square Difference. 5. The output of the process generates the final layer labeled 'RMSD 21-24'.](High_Resolution_Layer_2024_ATBD_v1-media/img-802b4d46564f80af0a926122333e8e16.jpeg)

Figure 6: Calculation of the Root Mean Squared Deviation (RMSD) from the harmonic coefficients

### 4.2.3 Deep learning

Deep learning techniques are employed to develop models for classifying the fractional coverage of built-up and impervious pixels using a U-Net architecture.

#### 4.2.3.1 Training Data

The models are trained using high-quality built-up vector footprints and imperviousness outlines (see Chapter 4.1.5):

- **Built-up vector footprints** are sourced from OpenStreetMap (OSM), Microsoft buildings, and Google building footprints.
- **Imperviousness outlines** come from the 2021 datasets of CLCplus Backbone (class 1) and IMD.

#### 4.2.3.2 Data and Model Transferability

All models are trained exclusively with information from Sentinel-2 satellite images. No additional data is needed for making raw predictions. It has been verified that these models are transferable over the years. For instance, a model trained with 2018 image data can be applied to reliably and accurately predict IBU and IMD for the 2024 reference year.

#### 4.2.3.3 Input Features

![System architecture and data processing workflow diagram showing the inputs, dual U-Net neural network models, and outputs for generating built-up and imperviousness indicators. On the left, a dashed boundary encloses a set of twelve pre-processed spatial and spectral data inputs consisting of: - Four Sentinel-2 bands at 20 metre resolution: Q20 B02, Q20 B03, Q20 B04, and Q20 B08. - Seven additional spectral bands: Q20 B05, Q20 B06, Q20 B07, Q20 B8A, Q20 B11, and Q20 B12. - Two Normalised Difference Vegetation Index (NDVI) derived metrics: CAΦ NDVI and Q90 NDVI. The input data branches into two parallel U-Net deep learning architectures on the right: 1. The top U-Net model receives inputs governed by the IBUD_model configuration and produces the RIBUD (built-up) output. 2. The bottom U-Net model receives inputs governed by the IMD_model configuration and produces the RIMD (Imperviousness Density) output. Process logic operates as follows: - IF the input features within the dashed boundary are fed into the top U-Net architecture combined with the IBUD_model, THEN the system outputs the RIBUD product. - IF the input features are fed into the bottom U-Net architecture combined with the IMD_model, THEN the system outputs the RIMD product. - Both U-Net processing streams operate in parallel using the shared 20 metre resolution spectral bands and NDVI metrics as inputs.](High_Resolution_Layer_2024_ATBD_v1-media/img-a5af3d241119ee8dd2f739415837f376.jpeg)

Figure 7: Overview of the inputs used for the U-Net prediction

All inputs are generated using data that has been pre-processed by the Quantiles or Harmonics approach. An overview of these inputs is shown in Figure 7 and the according methodology for these calculations is outlined in the previous section (Chapter 4.2.1).

The harmonic coefficients and quantiles of specific bands and indices are used as input features:

- **10 m harmonic coefficients**: NDVI
- **10 m quantiles (20%)**: B02, B03, B04, B08
- **10 m quantiles (90%)**: NDVI
- **20 m quantiles (20%)**: B05, B06, B07, B08, B8A, B11, B12

#### 4.2.3.4 Model Outputs

Depending on the training data, the models produce the outputs summarized in Table 4.

Table 4: Overview of the model predictions

| Name | Trained on | Symbol/Abbreviation |
|----|----|----|
| RAW Impervious Built-Up density | building footprints | RIBUD |
| RAW Imperviousness density | CLCplus Backbone (class 1) 21, IMD 21 | RIMD |

### 4.2.4 Aggregation methods

The following methods are used for specific steps in the production process where a reduction of resolution is required. This is, for example, necessary to produce the change layers in a resolution of 20m, or to generate 100m aggregated products.

#### 4.2.4.1 Mean status aggregation

Denoted as “**aggregate_mean**” in the processing graph (Figure 2). This type of aggregation calculates the mean value of all valid pixels contributing to a lower resolution pixel and is implemented in the following way:

![Processing graph workflow diagram detailing the Mean Status Aggregation method. On the left, an 'Aggregate MEAN' node with a resolution input parameter (R) is equated to a multi-step sub-process enclosed in a dashed border. The sub-process operates on a 'Status' input and proceeds as follows: 1. The Status input branches into two parallel paths. 2. In the upper path, the Status data and a 'Resolution' parameter (R) enter an 'Aggregate SUM' process to produce output A. 3. In the lower path, the Status data passes through a 'Valid Pixel Mask', then combines with the Resolution parameter (R) in a second 'Aggregate SUM' process to produce output B. 4. Outputs A and B enter a division block (A/B) which incorporates the Resolution parameter. 5. The final output of the division block produces the 'Mean Aggregation' result.](High_Resolution_Layer_2024_ATBD_v1-media/img-89d4012ea496193477fe00d2eb720907.jpeg)

Figure 8: General approach for the mean status aggregation to lower resolutions (R)

Note that the mean value is only calculated using valid pixels. Valid pixels are all values other than the no data value (see Figure 8).

#### 4.2.4.2 Mean change aggregation

Denoted as “**aggregate_mean_change**” in the processing graph (Figure 2).

In principle, change layers can be aggregated using the mean aggregation on valid pixels as described above (even though the value range is shifted from \[-100, 100\] to \[0,200\]). However, there is a “special case” in the change layers, which makes the aggregation more complex. This case is denoted by the pixel value 201, marking pixels without change where IMD=0 in both contributing status layers (i.e., no imperviousness in both years) (see Figure 9):

- These pixels are first reset to the no change value (100)
- Then, the mean aggregation is applied
- Afterwards, aggregated pixels which had a 201 in all contributing 10m pixels are re-set to 201

![Processing graph workflow for aggregate change aggregation in Copernicus Land Monitoring Service (CLMS) data production, showing how input change data is processed into a lower resolution output. The workflow operates as follows: 1. The process begins with an input node labelled 'Change' (grey oval) entering a dashed container box, which is equivalent to an orange 'Aggregate CHANGE' node receiving input resolution R. 2. The 'Change' data branches into two parallel paths: - Upper path: Evaluates whether 'Both Years = 0' with a 'Mask (201)'. This splits further into a direct flow to an 'Aggregate SUM' node (pink trapezoid) and a condition where 'Both Years = 0 For all pixels' feeds into a final value setting step. - Lower path: The 'Change' data enters a 'Set Value' node (yellow trapezoid) with value V set to 100 and mask MSK. 3. The output of the lower 'Set Value' node splits into two processing routes: - One route feeds an 'Aggregate MEAN' node (green trapezoid) controlled by a 'Resolution' input parameter (R). - The other route passes directly into the 'Aggregate SUM' node (pink trapezoid), which also receives the 'Resolution' (R) input. 4. The output from the 'Aggregate MEAN' node and the processed upper path merge into a final 'Set Value' node (yellow trapezoid) with value V set to 201 and mask MSK. 5. The final output exits to a terminal node labelled 'Change Aggregation' (orange oval).](High_Resolution_Layer_2024_ATBD_v1-media/img-bfcee52388e8d9bd36399d2af19b3b41.jpeg)

Figure 9: General approach for the aggregation of changes to lower resolutions (R)

#### 4.2.4.3 Maximum status aggregation

Denoted as “**aggregate_max**” in the processing graph (Figure 2). This type of aggregation is required to implement the “touching rule” for binary layers (e.g., IBU), i.e., a pixel that contains at least one true value results in a true output at lower resolution. Maximum aggregation is available as a resampling method in the Geospatial Data Abstraction Library (GDAL). A slight modification is needed to ensure that only valid pixels are considered (see Figure 10).

![Data processing flowchart illustrating the 'aggregate_mean' method used in the Copernicus Land Monitoring Service (CLMS) High Resolution Layer processing to reduce raster resolution. The process operates as follows: 1. Input data enters from a 'Status' raster layer. 2. The Status layer splits into two parallel streams: one supplying raw pixel values (path A) and the other passing through a 'Valid Pixel Mask' filter to exclude no-data values (path B). 3. Both streams feed into a multiplication operation ('AxB') to isolate valid pixels. 4. The output combines with a target 'Resolution' parameter (R) and enters an 'Aggregate MAX (GDAL)' function \[Note: Although titled MAX in the diagram visual, the surrounding text defines this processing graph step as 'aggregate_mean' for calculating mean values of valid contributing pixels\]. 5. The process ends with the output of the aggregated raster product ('Max Aggregation').](High_Resolution_Layer_2024_ATBD_v1-media/img-022fbb34b1ba6dd3c0401b9cc279c112.jpeg)

Figure 10: General approach for the maximum aggregation to a lower resolution (R)

### 4.2.5 Intermediate layer: Change mask (CHM)

A general indicator of potential changes between the two production years is needed to distinguish between real and technical changes. This indicator is derived from the RMSD by applying a thresholding approach. The subgraph of the processing workflow (Figure 2), which leads to the final change mask, is shown in Figure 11.

![Processing graph workflow consisting of five sequential steps for raster data analysis and Canopy Height Model (CHM) generation: 1. Two input nodes, 'load PP_21' and 'load PP_24', feed into a processing node. 2. The data flows into the pink processing node 'RMSD_21_24' which calculates the root-mean-square deviation between inputs PP_21 and PP_24. 3. The output flows into the pink thresholding node 'CHM_raw', where the operation 'threshold: lower_th=97.5 upper_th=99' is applied. 4. The output flows into the green filtering node 'CHM', where the operation 'sieve: n=8' is applied to remove isolated pixels. 5. Finally, the data flows into the blue output node 'CHM_resampled', where the operation 'aggregate_mean: resolution=r' is executed to produce the aggregated CHM dataset at resolution r.](High_Resolution_Layer_2024_ATBD_v1-media/img-8bb39544d8dbfdd9c26e2dad2e28260e.png)

Figure 11: Creation of a unified change mask (CHM). This mask is derived from the RMSD calculation by applying a thresholding approach followed by a sieving

To derive this CHM, two types of thresholds are defined:

- **Lower Threshold**: This defines the extent of a change.
- **Upper Threshold**: Patches identified by the lower threshold are considered a change only if at least one pixel within the patch exceeds this threshold.

The resulting binary mask is then filtered using a sieving approach to enhance change reliability for small patches, which have a higher probability to reflect noise inherent to EO time series. The sieving size S is set to 8 pixels in the full 10m resolution (i.e., equivalent to 2 pixels in 20m resolution).

![Data processing and filtering workflow diagram for Root Mean Square Deviation (RMSD) layers (RMSD 21-24) involving thresholding, connected component analysis, filtering, sieving, and optional mean aggregation resulting in a Canopy Height Model (CHM) or similar output. The process executes as follows: 1. Input data (RMSD 21-24) splits into two parallel processing branches. 2. In the upper branch, data passes through a Threshold operation governed by a 'Lower Th.' condition, followed by an 'OpenCV connected components' analysis to generate 'Patches Set 1'. 3. In the lower branch, data passes through a Threshold operation governed by an 'Upper Th.' condition, followed by an 'OpenCV connected components' analysis to generate 'Patches Set 2'. 4. Both patch sets feed into a conditional filter step: IF a patch from Patches Set 1 contains at least one patch from Patches Set 2, THEN it is kept, OTHERWISE it is filtered out. 5. The filtered output passes through a Sieve operation (governed by parameter S). 6. Finally, the data passes through an optional Aggregate MEAN operation (governed by parameter R, enclosed in a dashed box labelled 'optional') before producing the final CHM output.](High_Resolution_Layer_2024_ATBD_v1-media/img-3c245544ddde363b1552cc1b064bd70f.jpeg)

Figure 12: Creation of the change mask using a thresholding approach and sieving

The main algorithm used for this process is OpenCV’s “connected components” \[4\], which identifies all spatially connected pixel patches in a binary layer and assigns a unique label (or component ID) to each group of connected pixels. This allows each contiguous feature to be individually referenced and processed in subsequent steps (see Figure 12).

#### 4.2.5.1 Implementation Details

1.  **Resolution and Aggregation**:
    - The CHM layer can be retrieved in any resolution down to 10 meters. This is achieved by incorporating the mean aggregation algorithm.
    - The layer can have values between 0 and 1, being binary only at the native 10-meter resolution. At lower resolutions, it represents the percentage change per pixel.
2.  **Thresholds**:
    - Thresholds are determined individually for each tile (based on the EEA 100 km reference grid) by calculating the 97.5th and 99th percentiles (quantiles) of the RMSD values within that tile. This results in tile-specific upper and lower thresholds in pixel value space.
    - The relative positions of the thresholds, set at the 97.5% (lower) and 99% (upper) levels, were established empirically via iterative testing and visual inspection during the 2021 production phase. To ensure methodological consistency, these values were applied unchanged in the 2024 production. This semi-automatic approach ensures consistent and reliable separation of outliers across diverse tile conditions.
3.  **Mask and Change Type Identification**:
    - The resulting mask highlights pixels where a real change between reference years of any kind has been detected.

The change mask is not specific to changes in impervious surfaces and includes, e.g., agricultural fields or forests that are subject to changes. The specific type of change (e.g., IBU loss, IMD increase) is determined only after combining CHM layer with the corresponding status layers (see chapter 4.5).

## 4.3 Production of the Imperviousness Density (IMD)

The production steps to derive the IMD layer contain three main steps:

1.  the retrieval of the non- / impervious surface mask through image classification

2.  the estimation and calibration of IMD 2024 values based on the 2024 satellite data input

3.  the harmonization with the previous production using the change analysis.

![Data processing and machine learning workflow diagram for generating Imperviousness Density (IMD) layers, specifically showing the pipeline for 2021 and 2024 data under the Copernicus Land Monitoring Service (CLMS). The actors and entities involved are data loading nodes (PP_21, PP_24, NDVI_p0_21, NDVI_p0_24, CLCP_21, CLCP_23, IBU_21, IMD_21), processing steps (unet_train, unet_predict, calibrate, mask, apply_calibration), and intermediate/final outputs (IMD_model, RIMD_24, IMD_MSK_21, IMD_MSK_24, IMD_24, IMD_calibration). The logical sequence and dependencies operate as follows: 1. Historical reference data is loaded: PP_21, NDVI_p0_21, CLCP_21 (CORINE Land Cover Plus 2021), IBU_21, and IMD_21. 2. If training is executed, then PP_21, CLCP_21, and IMD_21 feed into \`unet_train\` to produce the machine learning model \`IMD_model\`. 3. Historical data \`IMD_21\` and \`IBU_21\` feed into a masking step to generate \`IMD_MSK_21\`. 4. Historical inputs \`CLCP_21\`, \`IBU_21\`, and \`IMD_21\` also feed into the calibration module \`IMD_calibration\` to compute calibration parameters. 5. For the target year 2024, inputs \`PP_24\` and \`NDVI_p0_21\` (or \`NDVI_p0_24\`) combine with the \`IMD_model\` in \`unet_predict\` to generate raw predictions \`RIMD_24\`. 6. Raw predictions \`RIMD_24\` combine with reference data \`CLCP_23\` in a masking step to produce \`IMD_MSK_24\`. 7. Raw predictions \`RIMD_24\` and calibration parameters from \`IMD_calibration\` feed into the calibration process. 8. The final output \`IMD_24\` is produced by applying calibration (\`apply_calibration\`) using the calibrated parameters, \`IMD_MSK_24\`, and \`NDVI_p0_24\`.](High_Resolution_Layer_2024_ATBD_v1-media/img-1cc4f5a9a5e22b860b09046b357df507.png)

Figure 13: Processing graph for the IMD 2024 – New density calibration

The processing graph to calculate the IMD densities of the current production is shown in Figure 13 above. The first essential step is the collection of relevant input data (i.e., EO data, auxiliary geospatial dataset) for training and verification input. These datasets are then prepared for the following data analytics and processing steps:

- Creation of a training input: Time-series statistics and parametrization (Sentinel-2) through percentiles and harmonic functions (PP_21, PP_24, see Chapter 4.2.1).
- Creation of a training mask: Using available, high-quality ground-truth data of a specific year for direct training and prediction of the imperviousness densities from the satellite input.
- Pre-processing: All Input features (see 4.2.3), as well as the training mask, are prepared for the U-Net classification.
- U-Net training: All input features and training masks are used to train a U-Net. To speed up the training effort and improve results, a transfer learning approach is implemented, using pre-trained models from neighboring tiles (if available) to provide a better initialization of the model weights and enhance generalization.
- Prediction: The trained model is used to predict imperviousness densities on newly processed data from the prediction year.
- Post-processing: Calibration coefficients are first derived by fitting IMD 2021 to NDVI p0 (2021) within the imperviousness 2021 outline (IMD_MSK_21). Samples for fully impervious areas (i.e. 100% IMD pixels) are retrieved from the IBU_21 dataset (green box “calibrate” in Figure 13). These coefficients are then applied to NDVI p0 (2024) to recalibrate raw predictions. CLCplus Backbone 2023 is used to refine and enhance the imperviousness outline.

For the 2024 production cycle, an additional harmonization step was implemented to ensure consistency between newly calculated densities and the 2021 IMD baseline. Details regarding this process are provided in the ‘**Calibration refinement of the IMD 2024 layer**’ section below. Change and aggregated 100 m layers are described separately in sections 4.5 and 4.6.

### 4.3.1 Method selection, training, and prediction

To produce IMD, a highly efficient and noise-reducing time-series parameterization methodology (see Chapters 4.1.2 and 4.2.1) is combined with a modified deep convolutional neural network (CNN) called U-Net \[5\]. This has proven to work well for image segmentation tasks and has also successfully been demonstrated for previously released Global Human Settlement Layer (GHSL) products \[6\]. The U-Net model can assign classifications to each pixel while considering the surrounding shapes and edges. It has, therefore, proven superior to traditional pixel-based approaches like decision trees, Support Vector Machines, Random Forests, or other bootstrapping methodologies \[7\].

The U-Net, a convolutional auto-encoder network, is built in a classical way with equal resolution of input and output images. The training is carried out on an 80/20 train-validation-split of the data. Predictions are carried out on the reference year 2024 data, which are clipped into 256x256 pixel images. The U-Net architecture is optimized for an input set of 12 features, including spectral band statistics and derived features. To mitigate overfitting, a dropout rate of 10% is applied during training. The model employs binary cross-entropy as the loss function, enabling direct density prediction of imperviousness and built-up areas. Training and inference are implemented using [TensorFlow V2.18](https://www.tensorflow.org/), which provides an efficient and scalable framework for deep learning in high-dimensional remote sensing data. This setup ensures that the network effectively captures both spatial patterns and sub-pixel structures.

### 4.3.2 Mapping of Imperviousness Density

The IMD layer is a high-resolution map of the percentage of surface area covered by artificial sealing for the reference year 2024, produced using automatic image processing methods. As for previous productions, calibration of the resulting IMD values and consistency with the historical layers (2006-2009-2012-2015-2018-2021) are key requirements.

Due to the technical complexity of integrating binary auxiliary data with multi-temporal status layers, an extended workflow is required to ensure accurate density values.

#### 4.3.2.1 Summary of the Calibration Process

While the full methodology involves intricate technical optimizations to maintain scientific rigor, the core workflow consists of three primary phases:

- **Sealing Mask Creation**: A binary spatial outline is generated by combining raw 2024 predictions with auxiliary inputs (CLCplus Backbone) to define the extent of sealed surfaces.
- **Density Calibration**: To assign precise imperviousness percentages within the mask, the density is refined through two sub-steps:
  - **NDVI Calibration**: Values are mapped via linear regression against the IMD 2021 baseline.
  - **Density Re-scaling**: An optimization algorithm corrects historical inaccuracies by using 100% sealing samples from the built-up mask to re-scale densities without altering regional averages.
- **Calibration Refinement**: New to the 2024 production, this step minimizes artificial variance by “carrying over” stable density values from IMD 2021. This ensures that reported differences between years represent actual land-cover changes rather than technical artifacts.

The following sections provide a comprehensive technical breakdown of these procedures. This depth of documentation is provided to ensure full transparency of the development process and to support the long-term reproducibility of the IMD 2024 results

#### 4.3.2.2 Sealing mask creation

The first step in the calibration process is the creation of a binary sealing mask. This is needed for the production year 2021 to be able to calibrate only on values that are part of the sealed areas. Therefore, class 1 (Sealed areas) from CLCplus Backbone 2021 is combined with the sealing outline of the IMD 2021 layer to create the sealing mask for 2021 (IMD_MSK_21) (see Figure 14).

![Logic workflow diagram for generating the Imperviousness Density (IMD) mask (IMD_MSK) involving two parallel input processing paths and a logical OR gate. Key entities involved: CLCplus (CORINE Land Cover Plus), Mask Class 1, IMD/RIMD (Imperviousness Density / Reference Imperviousness Density), Threshold processor, and an OR gate. 1. The top path processes CLCplus data through a 'Mask Class 1' filter to generate input A for the logic gate. 2. The bottom path processes IMD/RIMD data through a 'Threshold' processor with a threshold condition of \>70 (Th) to generate input B for the logic gate. 3. Both inputs enter an OR logical operator. 4. If input A OR input B evaluates to true, the process outputs the final Imperviousness Density mask (IMD_MSK).](High_Resolution_Layer_2024_ATBD_v1-media/img-8c270e9e50f2ae6bacc75dba2d52a629.jpeg)

Figure 14: Derivation of a sealing mask based on a combination of IMD and CLCplus Backbone

The same procedure is used to obtain a sealing mask for 2024, using the Raw imperviousness prediction of 2024 (RIMD) and the CLCplus Backbone 2023 layer. This is used for the final step in producing the IMD 2024 layer.

The 2021 sealing mask is used specifically to calibrate the model on 2021 values, ensuring that the calibration is only applied to areas identified as sealed in that year. For the 2024 production, a similar procedure is followed, but the 2024 sealing mask, derived from the raw imperviousness prediction (RIMD) and the CLCplus Backbone 2023 layer, is used to apply the calibration that was based on the 2021 data.

Additionally, to prevent misclassification in areas with uncertain or borderline imperviousness, a threshold of 70% is applied to the inputs of the IMD layer (either the 2021 IMD layer or 2024 raw classification). This threshold is particularly important for the 2024 raw predictions, but to maintain consistency in the approach across both years, it is applied in the same manner as the 2021 data as well.

**Notes on using CLCplus Backbone 2023**

For the 2024 High-Resolution Layer Imperviousness production, the methodology for creating the sealing mask was refined. The previous 2021 workflow combined the CLCplus Backbone 2021 sealed class with raw predictions exceeding a strict 90% prediction probability threshold to minimize noise and misclassifications. In the current iteration, the CLCplus Backbone 2023 is used.

The 2024 prediction model leverages the validated 2021 production data for training, which offers improved semantic consistency compared to previous reference years. Specifically, the 2021 dataset incorporated street networks more comprehensively and applied re-calibrated densities to address regional biases, such as the underestimation of northern cities observed in 2018. Consequently, the overall detection rate of sealed areas increased. These improvements minimized confusion in the training data, leading to higher expected prediction accuracy and allowing for a reduced probability threshold of 70%.

The updated strategy incorporates the entire CLCplus Backbone 2023 sealed class as a baseline calibration area and supplements it with pixels predicted as sealed with a probability of 70% or greater. This adjustment not only accommodates the temporal difference of the CLCplus Backbone data but also improves the final product by capturing both omission errors and genuine land cover changes that occurred between 2023 and 2024.

#### 4.3.2.3 Absolute calibration

In previous productions until reference year 2018, calibration was performed using a sample point reference database. However, this approach often faced challenges with an insufficient number of calibration points, necessitating frequent manual adjustments and the inclusion of points from nearby regions, which occasionally resulted in incomplete or unreliable calibrations. To address these issues, the method has transitioned to a more stable and robust process, directly calibrating on the IMD 2021 layer.

This new method offers several key advantages:

- **Consistency**: By calibrating directly on previous IMD products, it ensures a higher level of consistency in the results. This method leverages the existing data infrastructure and aligns more closely with established production workflows.
- **Efficiency**: The new calibration process eliminates the need for time-consuming manual interactions associated with sample point reference databases. This streamlines the production process, reducing the likelihood of human error, and increasing overall efficiency.
- **Data Utilization**: Direct calibration allows for a massive increase in the number of data points used. This leads to more robust and reliable models, as they are trained on a larger and more representative dataset.
- **Cost-Effectiveness**: By removing the dependency on the sample point reference database, it reduces costs associated with database maintenance and manual data handling. This makes the production process more economical and sustainable in the long term.

The calibration procedure is divided into multiple steps that are described in the following subsections.

#### 4.3.2.4 Calibration on NDVI

The sealing mask (Figure 14) is used to extract density values from the IMD 2021 layer and calculate regression coefficients. For this, a linear regression model is used which maps Normalize Difference Vegetation Index (NDVI) values linearly to IMD. This mapping is performed on a densely sampled grid with a resolution of 60 meters. The output of this operation is the regression coefficient vector R (Figure 15).

![Imperviousness Density (IMD) calibration workflow for the 2021 reference year consisting of masking, sampling, and regression steps. 1. The inputs comprise the 2021 Imperviousness Density layer ('IMD 21') and the 2021 Normalised Difference Vegetation Index percentile 0 layer ('NDVI p_0 2021'). 2. A sealing mask ('IMD_MSK_21') is applied as a filter (labelled 'MSK') to both input streams. 3. Both 'IMD 21' and 'NDVI p_0 2021' undergo independent sampling processes constrained by the MSK boundary. 4. The sampled outputs are fed jointly into a 'Regression' processing step. 5. The regression process outputs a final calibrated result designated as 'R'.](High_Resolution_Layer_2024_ATBD_v1-media/img-a773a9d63af0851e2b89fe55a0e76e61.jpeg)

Figure 15: Retrieval of regression coefficients to calibrate the imperviousness outline on the mean NDVI values (NDVI p_0)

#### 4.3.2.5 High-density sealing areas

In some regions, particularly in northern cities, large impervious areas such as facilities and parking lots were inaccurately assigned a value well below 100% in the IMD 2021 layer. This underrepresentation of high-density sealing areas, especially in places like Iceland, is addressed through the method described in this section.

To enhance high-density sealed surfaces, the IBU 2021 is used to sample from the IMD 2021 and estimate the maximum value of predicted densities based on known areas of 100% density (see Figure 16). This value is then used as a subsequent optimization step for automatic re-scaling of the prediction.

![Data processing and spatial calibration workflow diagram with 4 sequential steps and inputs. 1. The inputs consist of IBU 21 (reference year 2021) and Imperviousness Density (IMD) 21 (reference year 2021). 2. IMD 21 data enters the Sampling step, where IBU 21 is applied as a mask (MSK). 3. The sampled data is processed through a Mean (x) calculation step. 4. The output from the Mean (x) step passes into a final maximum (max) aggregation step. The process flows sequentially from left to right, utilizing IBU 21 as a spatial constraint/mask on the IMD 21 dataset before statistical reduction.](High_Resolution_Layer_2024_ATBD_v1-media/img-cf281acb0f0371aa6e7fa1c715c61813.jpeg)

Figure 16: The Impervious Built-Up (IBU) 2021 layer is used as a mask to find the mean predicted sealing density of these high-density sealing areas

#### 4.3.2.6 Automatic density re-scaling

This step uses an optimization algorithm to find a new minimum IMD value, ensuring that rescaling the predicted values does not change the average imperviousness density in that area. In simple terms, this step adjusts a threshold in a feedback loop to find a lower threshold on imperviousness densities for re-scaling, making sure the average density of all impervious pixels stays close to the values obtained in 2021 (see Figure 17).

![Data processing and calibration workflow diagram for Imperviousness Density (IMD) layers, specifically incorporating IMD 21, RIMD 24, and IMD_MSK_21. The sequential processing steps are: 1. Inputs IMD 21 and RIMD 24 are processed through a sampling step (MSK) regulated by the mask input IMD_MSK_21. 2. The sampled output from IMD 21 is fed into an absolute difference operation (/A-B/), where it is compared against feedback input B. 3. The resulting absolute difference passes through a Mean(x) calculation, which then feeds into a 'Minimize A' operation initialized by an 'Initialization' parameter. 4. The output from 'Minimize A' flows into a Rescale function, which also receives the sampled RIMD 24 data as its primary input and a 'max' bounding value from a purple process box. 5. The output of the Rescale function splits: one path loops back as input B to the absolute difference operation (/A-B/) via a dashed feedback line, while the main path continues through a final Mean(x) calculation. 6. The process ends at a terminal output node yielding the final 'min' value.](High_Resolution_Layer_2024_ATBD_v1-media/img-8e93aec6c734cf54d002059c64e98431.jpeg)

Figure 17: An optimization algorithm used to find a new minimum value for rescaling such that the mean predicted density of 2024 remains consistent with the values from 2021

#### 4.3.2.7 Application to produce the IMD 2024 layer

The regression coefficients and re-scaling values obtained in the previous steps (R, min, max) are applied to data from 2024 to produce the IMD 2024 layer. For lower resolutions (e.g., IMD 100 m), mean aggregation is applied (see Figure 18). The parameters retrieved in the previous steps, i.e., the calibration coefficients (R) and the rescaling values (min, max), are used in the final steps to create IMD 2024.

![Data processing flowchart detailing the calibration workflow for calculating Imperviousness Density (IMD 24). The process follows a sequential path with parallel inputs: 1. Input data consists of the sealing mask layer (IMD_MSK_24) and mean Normalised Difference Vegetation Index values for 2024 (NDVI_P_0 2024). 2. The NDVI values are processed through an 'Apply Regression' step using regression coefficients (Coefs labelled R) to generate intermediate output B. 3. The sealing mask (IMD_MSK_24) provides input A. 4. Inputs A and B are multiplied together in an 'AxB' operation. 5. The resulting product passes through a 'Rescale' operation bounded by specified 'max' and 'min' threshold values. 6. The rescaled output enters an optional processing block enclosed in a dashed border, where it undergoes an 'Aggregate MEAN' operation using parameter R. 7. The process concludes with the final output of the Imperviousness Density layer (IMD 24).](High_Resolution_Layer_2024_ATBD_v1-media/img-38aa76492b3957ee8c9a923f55326dfd.jpeg)

Figure 18: Algorithm used for producing the IMD 2024 layer

#### 4.3.2.8 Calibration refinement of the IMD 2024 layer

To improve the consistency between the IMD 2021 and 2024 status layers, an additional processing step was implemented on top of the standard calibration of the 2024 production. This step specifically addresses systematic calibration offsets and minimizes artificial variance in pixel values across stable impervious areas. The primary objective is to mitigate mean density deviations between the reference years while maintaining the integrity of the existing 2024 binary outline.

This methodology employs a strict ruleset based on the intersection of the 2021 and 2024 binary outlines and the intermediate change mask (CHM). The logic for adopting specific density values is detailed in Table 5 and follows these core principles:

- **Stable Built-up Areas**: In regions where the 2021 and 2024 outlines overlap and the change mask indicates no physical transition, the density values from the 2021 production are integrated into the 2024 layer.
- **Physical Transitions**: The calibrated 2024 density values are retained in locations where a change has been detected to ensure that actual land-cover changes are accurately reported.
- **Outline Consistency**: The 2024 binary outline remains unchanged. If a pixel is present in the 2024 outline but was absent in 2021 (or vice versa), the 2024 density value is maintained. This ensures that the alignment only affects the internal density of shared, stable footprints rather than altering the spatial extent of the resultant IMD 24.

Table 5: Pixel refinement ruleset

| Change mask (CHM) | IMD24 \> 0 | IMD21 \> 0 | Resultant IMD24 pixel value |
|-------------------|------------|------------|-----------------------------|
| 0                 | 0          | 0          | 0                           |
| 0                 | 0          | 1          | 0                           |
| 0                 | 1          | 0          | IMD24                       |
| 0                 | 1          | 1          | IMD21                       |
| 1                 | 0          | 0          | 0                           |
| 1                 | 0          | 1          | 0                           |
| 1                 | 1          | 0          | IMD24                       |
| 1                 | 1          | 1          | IMD24                       |

By prioritizing the IMD 2021 calibrated values for stable pixels, the statistical histograms of the IMD 2024 are largely aligned with the IMD 2021 baseline.

## 4.4 Production of the Impervious Built-Up (IBU)

This section describes the approach to map Impervious Built-Up (IBU), which allows to differentiate above-ground built-up areas from all impervious and, specifically, the remaining flat impervious surfaces that are included in the IMD.

The processing graph of the production is shown in Figure 19, and the necessary steps for production are described in more detail in the following chapters.

![Processing workflow diagram for Impervious Built-up Density (IBUD) modelling involving data loading, model training, prediction, rescaling, thresholding, and resampling. The sequential steps and logic are as follows: 1. Data loading: Datasets \`IBUD_24_ref\` and \`PP_21\` are loaded as inputs. 2. Model training: IF \`IBUD_24_ref\` AND \`PP_21\` are provided, THEN they are processed through the \`unet_train\` function to produce the \`IBUD_model\`. 3. Prediction: IF \`IBUD_model\` AND a newly loaded dataset \`PP_24\` are provided, THEN they are fed into the \`unet_predict\` function to generate raw predictions designated as \`RIBUD_24\`. 4. Rescaling: IF \`RIBUD_24\` is generated, THEN it undergoes a \`rescale\` operation with parameters \`min=10\` and \`max=90\`, producing the scaled \`IBUD_24\` dataset. 5. Thresholding: IF \`IBUD_24\` is produced, THEN it passes through a \`threshold\` operation with parameter \`th=0\`, resulting in \`IBU_24\`. 6. Aggregation and resampling: IF \`IBU_24\` is produced, THEN it undergoes an \`aggregate_max\` operation with parameter \`th=0\`, resulting in the final output \`IBU_24_resampled\`.](High_Resolution_Layer_2024_ATBD_v1-media/img-fd0069ff389526923301da98413c3994.png)

Figure 19: The processing graph to produce the IBU layer

The processing follows a methodology very similar to that used to produce IMD. For IBU, no re-calibration is necessary, as superior training data, derived from high-quality ground-truth sources (i.e. OSM, MSB, and Google Open Buildings), is available. Additionally, the final output of IBU is a binary mask in which pixels representing buildings and other above-ground constructions are assigned a value of 1. It is important to note that a continuous layer (IBUD 24) is generated as an intermediate step to ensure consistency in the processing scheme across both IMD and IBU prediction workflows.

### 4.4.1 Model training and prediction

Built-up areas for the IBU are derived with the same U-Net classification approach as impervious areas (Chapters 4.2.3 and 4.3.1). Tests have shown that the input training data quality strongly affects the resulting output product, as demonstrated in Figure 20. The figure focuses on a test area around Poiniers in France. The ground-truth image was generated by using OSM building footprints. On the left-hand side, the IBU 2018 layer is shown for reference.

From visual comparisons, training based on GHSL (Global Human Settlement Layer) produces similar results to the IBU 2018 layer, while the model trained on OSM data captures reality more accurately.

Analysis of the test phase products, as well as the final production, confirmed that a consistent classification based on high-quality training data can be performed for the entire EEA38 region. It has been observed through both visual inspection and technical analysis that the classifier generalizes well. The results consistently demonstrate that the prediction quality remains high even when training is performed using data from areas surrounding the target area, typically covering larger regions with similar characteristics. This ensures reliable performance across different spatial contexts. Furthermore, the available training datasets cover large portions of the European continent and span across a large variety of different biogeographical regions.

![Comparison of Impervious Built-Up (IBU) 2018 spatial data against various training datasets and ground truth reference data, displayed in a two-row grid of binary spatial maps representing urban land cover. The top row shows full extent views of an urban area with a river network crossing diagonally, featuring a red bounding box indicating a specific subset region. The bottom row displays zoomed-in detail views corresponding to the red boxed area above. The columns represent four distinct datasets from left to right: (1) 'IBU 2018' showing generalized built-up pixel classifications; (2) 'GHSL Training' displaying Global Human Settlement Layer training data; (3) 'OSM Training' showing OpenStreetMap training data with finer linear feature delineation; and (4) 'Ground truth' showing high-resolution reference data with dense structural detail. Black pixels represent built-up structures and impervious surfaces, while white pixels represent non-built-up areas. The zoom-in views illustrate how different training inputs affect the spatial resolution and morphological accuracy of the resulting IBU mapping, with OSM Training and Ground truth showing sharper, more defined building footprints compared to the coarser GHSL Training and IBU 2018 outputs.](High_Resolution_Layer_2024_ATBD_v1-media/img-78b7ec5238e0e75b0b8013df73a6ad47.jpeg)

Figure 20: Examples of built-up prediction in a test area around Poiniers, France. From left to right: (1) The previous IBU product (2018), (2) a prediction carried out with a model trained on GHSL, (3) a prediction carried out with a model trained on OSM, (4) the ground truth, based on a rasterized version of OSM building footprints

### 4.4.2 Post-processing

The prediction output of the classification consists of built-up densities for each pixel (such as the IMD layer). Since the IBU product is binary, a simple threshold of 10% is applied to the predicted built-up densities. This is well seen in Figure 21 where the IBU 2024 is created using a threshold on the Raw Imperviousness Built-up (RIBUD) layer. Lower resolutions can be retrieved by applying maximum aggregation. This aligns with the definition that a pixel should be marked as built-up, if it contains a building.

![Processing workflow diagram for the production of the Impervious Built-Up (IBU) layer within the Copernicus Land Monitoring Service High Resolution Layer. The process takes the input dataset RIBUD (Raw Impervious Built-Up Density) and applies sequential processing steps. 1. RIBUD enters a thresholding step using the parameter 'IBU Th' (Threshold). 2. The output from the thresholding step enters an optional aggregation step, enclosed in a dashed box labelled 'optional', which performs an 'Aggregate MAX' operation using parameter 'R'. 3. The final output of the workflow is the binary Impervious Built-Up (IBU) layer.](High_Resolution_Layer_2024_ATBD_v1-media/img-86d5f1c4bc60e5b9dab9f48339814771.jpeg)

Figure 21: IBU 2024 created using a threshold on the Raw Imperviousness Built-up (RIBUD) layer

A 10% threshold has been selected as it offers a balanced trade-off between maintaining classification accuracy and minimizing false positives. Lower thresholds, such as values just above 0%, tend to overestimate built-up areas due to inherent numerical limitations, making 10% a practical and robust choice.

Note: The share of the built-up (SBU) layer is produced by using the above approach with an output resolution of 100 m and an average resampling instead of the maximum resampling.

## 4.5 Change layer generation

This section describes the approach to generating the change layer between the 2021 and 2024 status products (both IMD and IBU), including the classified change layer. Both change layers (continuous and classified) are accompanied by a support layer which outlines the technical changes between both years. The generation of the change products follows a unified processing scheme which is described in the following sections.

### 4.5.1 Generation of continuous change layers

This generalized approach is denoted as “**change_continuous**” and “**change_continuous support**” in the processing graphs. The continuous change is derived from two status products (IMD, IBU) by applying the change mask (see Chapter 4.2.5), followed by an averaging operation (see Figure 22). The change support layer is then generated by subtraction, ensuring that the total change (e.g., IMD 2024 - IMD 2021) is given by the sum of real and technical changes.

![Data processing flowchart for land monitoring change analysis and support generation involving status layers from two different reference years, a change mask, aggregation steps, and mathematical operations. 1. Input data consists of 'Status year2' (input A) and 'Status year1' (input B), alongside a separate 'Change Mask' input. 2. The initial difference between Status year2 and Status year1 is calculated using an 'A-B' subtraction operation. 3. The output of the initial A-B operation splits into two parallel paths: - Path 1 enters an 'Aggregate MEAN' process. - Path 2 enters an 'AxB' multiplication operation as input A, where it is combined with the 'Change Mask' input acting as input B. 4. The output of the 'AxB' operation passes into a second 'Aggregate MEAN' process. 5. Both 'Aggregate MEAN' processes incorporate a weighting or reference parameter (R) derived from a shared intermediate node. 6. The output from the first 'Aggregate MEAN' process routes as input A into a final 'A-B' subtraction operation. 7. The output from the second 'Aggregate MEAN' process routes as input B into the final 'A-B' subtraction operation, and also exits directly as the 'Change' output. 8. The final 'A-B' subtraction operation produces the 'Support' output. Process ends with two terminal data products: 'Support' and 'Change'.](High_Resolution_Layer_2024_ATBD_v1-media/img-acfd722c40f36c958ed8aa94090bf8a1.jpeg)

Figure 22: General workflow to compute change and change support layers for adjustable resolutions. In this case, the two status layer inputs are the IMD/IBU layers of the years 2024 and 2021, respectively

The creation of the change and change support layers is done in two steps: Step 1 aggregates the differences of both status layers from 10 to 20 m spatial resolution by applying a mean aggregation method. Step 2 involves filtering the result for real and technical changes. This is achieved by intersection with the change mask.

### 4.5.2 Generation of the classified change layers

In this step, the change is classified into the categories “new cover,” “loss of cover,” “unchanged,” “increased cover”, and “decreased cover.” This is done using a rule-based re-classification and applied to both the real- and technical change layers (Table 6). Classification of the change layers is denoted in processing graphs with the “**Classify_change**” operation.

Table 6: Rule base to create the Imperviousness Change Classified (IMCC), Impervious Built-Up Change (SBUC) and Share of Built-Up Change Classified (SBCC) layers

| Code | Class name | IMCC | IBUC | SBCC |
|:---|:---|----|----|----|
| 0 | Unchanged areas | Unchanged non-impervious areas | Unchanged non-built-up areas | Unchanged non-built-up areas |
|  |  | IMD(n-1) = 0, IMD(n) = 0 | IBU(n-1) = 0, IBU(n) = 0 | SBU(n-1) = 0, SBU(n) = 0 |
| 1 | New cover | Increased imperviousness density, no imperviousness at first reference date | Increased built-up density, no built-up at first reference date | Increased built-up density, no share of built-up at first reference date |
|  |  | IMD(n-1) = 0, IMD(n) \> 0 | IBU(n-1) = 0, IBU(n) \> 0 | SBU(n-1) = 0, SBU(n) \> 0 |
| 2 | Loss of cover | Decreasing imperviousness density, no imperviousness at second reference date | Decreased built-up density, no built-up at second reference date | Decreased built-up density, no share of built-up at second reference date |
|  |  | IMD(n-1) \> 0, IMD(n) = 0 | IBU(n-1) \> 0, IBU(n) = 0 | SBU(n-1) \> 0, SBU(n) = 0 |
| 10 | Unchanged cover | Unchanged impervious areas, imperviousness \> 0 at both reference dates | Unchanged built-up area, built-up \> 0 at both reference dates | Unchanged built-up areas, share of built-up \> 0 at both reference dates |
|  |  | IMD(n-1) \> 0, IMD(n) \> 0 | IBU(n-1) \> 0, IBU(n) \> 0 | SBU(n-1) \> 0, SBU(n) \> 0 |
| 11 | Increased cover | Increased imperviousness density, imperviousness \> 0 at both reference dates | Increased built-up density, built-up \> 0 at both reference dates | Increased share of built-up share of built-up \> 0 at both reference dates |
|  |  | IMD(n-1) \> 0, IMD(n) \> 0 & IMD(n) \> IMD(n-1) | IBU(n-1) \> 0, IBU(n) \> 0 & IBU(n) \> IBU(n-1) | SBU(n-1) \> 0, SBU(n) \> 0 & SBU(n) \> SBU(n-1) |
| 12 | Decreased cover | Decreased imperviousness density, imperviousness \> 0 at both reference dates | Decreased built-up density, built-up \> 0 at both reference dates | Decreased share of built-up, share of built-up \> 0 at both reference dates |
|  |  | IMD(n-1) \> 0, IMD(n) \> 0 & IMD(n) \< IMD(n-1) | IBU(n-1) \> 0, IBU(n) \> 0 & IBU(n) \< IBU(n-1) | SBU(n-1) \> 0, SBU(n) \> 0 & SBU(n) \< SBU(n-1) |
| 255 | Outside area |  |  |  |

### 4.5.3 Imperviousness Change (IMDC) and Imperviousness Density Change Classified (IMCC)

The layers representing the change in imperviousness between 2021 and 2024 continue the legacy of the 20 m IMDC/IMCC products generated in the previous HRL implementations (2006, 2009, 2012, 2015, 2018, 2021). As such, the spatial resolution of 20 m for IMDC and IMCC is kept. Both the imperviousness change, and its classified version are derived as shown in Figure 23.

![Data processing and machine learning workflow diagram for generating Imperviousness Density (IMD) layers, change detection, and support layers for Copernicus Land Monitoring Service (CLMS). The sequential processing steps and logic rules are defined as follows: 1. Initial data loading and masking: - IF inputs IMD_21, CLCP_21, and PP_21 are loaded, THEN they feed into the mask process to generate IMD_MSK_21. - Simultaneously, CLCP_21 and PP_21 feed into the unet_train process to generate the IMD_model. 2. Prediction and calibration: - The IMD_model and PP_24 feed into unet_predict to generate RIMD_24. - IF IMD_21 and IMD_MSK_21 are combined with the output of IBU_21, THEN they process through calibrate to generate IMD_calibration. 3. 2024 IMD generation: - RIMD_24 and CLCP_23 feed into a mask process to generate IMD_MSK_24. - IF IMD_MSK_24, IMD_calibration, the output of apply_calibration (using NDVI_p0_24 and sieved CHM), and PP_24 are processed, THEN the final IMD_24 layer is produced. 4. Canopy Height Model (CHM) processing: - PP_21 and PP_24 feed into RMSD_21_24. - IF RMSD_21_24 exceeds threshold values (lower_th=97.5, upper_th=99), THEN CHM_raw is generated. - CHM_raw passes through a sieve process (n=8) to produce the final CHM layer. 5. Resampling: - IMD_21, IMD_24, and CHM are each processed through aggregate_mean at resolution r to generate IMD_21_resampled, IMD_24_resampled, and CHM_resampled. 6. Change detection and classification: - IF IMD_21_resampled and IMD_24_resampled are combined, THEN change_continuous produces IMDC (Continuous Imperviousness Change). - IF IMD_21_resampled, IMD_24_resampled, and CHM_resampled are combined, THEN change_continuous_support produces IMDCS (Continuous Imperviousness Change Support). - Finally, IMDC passes through classify_change to yield IMCC (Imperviousness Change Class), and IMDCS passes through classify_change to yield IMCCS (Imperviousness Change Class Support).](High_Resolution_Layer_2024_ATBD_v1-media/img-88c860bc075436cf8b99ccc82c4f2ab1.jpeg)

Figure 23: Full processing graph to obtain IMDC and IMCC products along with their support layers (IMDCS and IMCCS). The resampling resolution is set to R = 20m.

The change and corresponding support layers are derived from the aggregated versions of the IMD 2021 and IMD 2024 with the help of the change mask (see 4.2.5). This is done in a consistent manner to ensure that the total change of each pixel value (i.e., IMD 2024 - IMD 2021) is equal to the sum of real changes (IMDC) and technical changes (IMDCS).

### 4.5.4 Impervious Built-Up Change (IBUC)

The IBUC is derived using a similar generalized workflow to that employed in the creation of the IMDC and IMCC layers (Figure 24).

![Processing workflow diagram illustrating the generation of the Impervious Built-Up Change (IBUC) product, its support layers (IBUDCS), and intermediate layers from reference data, prediction models, and multitemporal inputs. The workflow contains the following sequential and parallel steps: 1. Load inputs IBUD_24_ref (reference impervious built-up density data for 2024) and PP_21 (probabilistic predictions or features for 2021). 2. Train a U-Net model (\`unet_train\`) using IBUD_24_ref and PP_21 to generate \`IBUD_model\`. 3. Load PP_24 (features for 2024) and apply the \`unet_predict\` function using \`IBUD_model\` and PP_24 to produce \`RIBUD_24\` (raw impervious built-up density for 2024). 4. Rescale \`RIBUD_24\` with parameters min=10, max=90 to obtain \`IBUD_24\`. 5. Apply a threshold (\`th=0\`) to \`IBUD_24\` to create binary or thresholded layer \`IBU_24\`. 6. Simultaneously, load PP_21 and PP_24 to compute root mean square difference (\`RMSD_21_24\`). 7. Apply a threshold to \`RMSD_21_24\` with \`lower_th=97.5\` and \`upper_th=99\` to produce \`CHM_raw\` (change-history mask raw). 8. Apply a sieve filter (\`n=8\`) to \`CHM_raw\` to generate the final change-history mask \`CHM\`. 9. Aggregate \`IBU_24\` with \`aggregate_mean\` at resolution \`r\` to produce \`IBU_24_mean\`. 10. Load \`IBU_21\` (reference data for 2021) and aggregate with \`aggregate_mean\` at resolution \`r\` to produce \`IBU_21_mean\`. 11. Aggregate \`CHM\` with \`aggregate_mean\` at resolution \`r\` to produce \`CHM_resampled\`. 12. Combine \`IBU_24_mean\`, \`IBU_21_mean\`, and \`CHM_resampled\` in the \`change_continuous\` process to generate continuous change layer \`IBUDC\`. 13. Combine \`IBU_24_mean\`, \`IBU_21_mean\`, and \`CHM_resampled\` in the \`change_continuous_support\` process to generate continuous change support layer \`IBUDCS\`. 14. Process \`IBUDC\` through \`classify_change\` to produce the final categorical Impervious Built-Up Change layer (\`IBUC\`). 15. Process \`IBUDCS\` through \`classify_change\` to produce the final change support layer (\`IBUDCS\` categorized as \`IBUCS\`).](High_Resolution_Layer_2024_ATBD_v1-media/img-f12f21dc32789ada20f945f7ce6e8cd2.jpg)

Figure 24: Full processing graph to obtain IBUC along with the support layer (IBUCS). The resampling resolution is set to R = 20m

This approach ensures consistency between the two products and allows for the unified implementation of the necessary methods. Additionally, the use of 20 m mean aggregation (see 4.2.4) supports a consistent definition of classified changes by considering the full 10 m resolution for detecting changes. This means that both classes, increase and decrease, are accessible and clearly defined.

## 4.6 Derived layers based on aggregation

This section describes the production of the aggregated layers IMD 2024, IMDC 2124, IBU 2024 with a 100m spatial resolution. Geometric aggregation rules follow the aggregation approach applied to the HRL Imperviousness 2021 production. Please also refer to Chapter 4.2.4 for a general description of the aggregation methods.

### 4.6.1 Generation of the 100m status layers (IMD 2024, SBU 2024)

The 100m aggregated layers are generated using the mean aggregation method described in Chapter 4.2.4. The IMD 2024 100m dataset uses the mean aggregation method on the 10m IMD 2024 product (Figure 25).

![Processing workflow diagram for generating the Copernicus Land Monitoring Service (CLMS) Imperviousness Density (IMD) 2024 product. The graph details the data inputs, machine learning model training, prediction, calibration, masking, and spatial aggregation steps: 1. Data loading inputs include: PP_21 (probabilistic product 21), CLCP_21 (CORINE Land Cover plus 21), IMD_21 (Imperviousness Density 21), PP_24, NDVI_p0_21 (Normalised Difference Vegetation Index percentiles 21), IBU_21 (Impervious Built-Up 21), CLCP_23, and PP_24. 2. Model Training: Inputs PP_21, CLCP_21, and IMD_21 feed into the \`unet_train\` node to generate the \`IMD_model\`. 3. Masking (2021): Inputs CLCP_21 and IMD_21 feed into the \`mask\` node to produce \`IMD_MSK_21\`. 4. Calibration: Inputs from \`IMD_model\`, \`IMD_21\`, \`IBU_21\`, and \`IMD_MSK_21\` feed into the \`calibrate\` node to produce \`IMD_calibration\`. 5. Prediction (2024): Inputs PP_24, NDVI_p0_21, and \`IMD_model\` feed into \`unet_predict\` to generate \`RIMD_24\` (raw IMD 24). 6. Masking (2024): Inputs \`RIMD_24\` and CLCP_23 feed into a \`mask\` node to produce \`IMD_MSK_24\`. 7. Calibration Application: Inputs NDVI_p0_24, \`RIMD_24\`, \`IMD_MSK_24\`, and \`IMD_calibration\` feed into \`apply_calibration\` to generate the final unresampled \`IMD_24\` product. 8. Spatial Aggregation: The \`IMD_24\` product passes through an \`aggregate_mean\` node (with resolution=r) to produce the final output \`IMD_24_resampled\`.](High_Resolution_Layer_2024_ATBD_v1-media/img-7641bcb48272604c24e9b9248cf37539.jpg)

Figure 25: Processing graph of the 100m aggregated IMD 24 layer. The target resolution is set to R = 100m.

Similarly, the SBU is derived from a mean aggregation to 100m from the binary IBU 2024 layer (see Figure 26).

![Processing workflow diagram for generating Impervious Built-Up Density (IBUD) and related layers using a U-Net machine learning model. The process involves the following sequential steps and inputs: 1. Load reference data 'IBUD_24_ref' and predictor features 'PP_21'. 2. Feed both inputs into the model training step ('unet_train') to produce the trained model 'IBUD_model'. 3. Feed 'IBUD_model' along with predictor features 'PP_24' into the prediction step ('unet_predict') to generate the raw prediction output 'RIBUD_24'. 4. Rescale the raw prediction ('rescale: min=10, max=90') to produce the Impervious Built-Up Density layer 'IBUD_24'. 5. Apply a threshold ('threshold: th=0') to 'IBUD_24' to generate the binary or filtered layer 'IBU_24'. 6. Perform mean aggregation ('aggregate_mean: resolution=100') on 'IBU_24' to produce the final aggregated product 'SBU_24'.](High_Resolution_Layer_2024_ATBD_v1-media/img-4d08304fbee11a023f5ca11b829d64df.jpeg)

Figure 26: Processing graph for the creation of the SBU layer as 100m mean aggregation from the the 10m IBU layer

### 4.6.2 Generation of 100m change layers (IMDC 2124, SBUC 2124)

A unified workflow for producing products at lower resolutions has been applied consistently across all products. Consequently, the aggregated 100m change products adhere to the same concept as detailed in sections 4.2.4 and 4.6.1.

## 4.7 Confidence layers

Confidence layers are derived from deviations in the 10m status layer predictions (IMD and IBU). For this, the U-Net classification is applied multiple times using different models from nearby tiles (up to 10 predictions, depending on the availability of trained models). The resulting standard deviation of the predictions is directly used as an indicator for the classification of confidence per pixel.

To create an intuitive confidence scale ranging from 0 to 100, the standard deviation of each pixel prediction is used as the basis. A standard deviation of 0 indicating full agreement across all model predictions is always mapped to the maximum confidence value of 100. Conversely, the minimum confidence value of 50 is assigned when there is maximum disagreement, specifically when half of the binary classified predictions (based on a 50% density threshold) are 0 and the other half are 1. This ensures the confidence values reflect the level of consensus among models in a consistent and interpretable way.

# 5 Recognized technical issues

The production of HRL Imperviousness 2024 addressed several technical constraints to ensure high-quality output. A primary challenge remains in the absence of harmonized, high-quality ground-truth data (e.g., artificial imperviousness densities). Consequently, calibration relied on the validated IMD 2021. While this approach proved superior to using sparsely distributed sample points, it inherently propagates certain characteristics from the previous production.

## 5.1 Density calibration

In terms of statistical consistency, the core calibration methodology applied was identical to that of the 2021 production. Despite this, a systematic mean deviation of approximately 5% was observed, reflecting the current limits of achievable consistency within this methodological paradigm. To mitigate these discrepancies, it was determined after extensive technical review to align the reported densities for 2024 with the previously calibrated 2021 values (section 4.3.2). This adjustment is applied specifically to the common spatial extent (i.e. the intersection of the 2021 and 2024 binary IMD outlines) in areas where the change detection layer indicates no physical transition. By adopting this approach, the technical change layer is significantly streamlined, effectively isolating systematic noise without compromising the integrity of the real change layer. To ensure accurate reporting, it is still advised to use the dedicated Density Change (**IMDC**) layer. Remaining technical changes are still present in areas where the IMD outline has shifted. Therefore, a simple subtraction of status layers would still incorporate these residual artifacts rather than purely physical changes.

## 5.2 Reference data

Regarding reference data, the CLCplus Backbone 2023 was utilized to refine the 2024 outlines. Although this introduced a slight temporal offset relative to the 2024 imagery, extensive testing confirmed that this combination yielded higher consistency than predictions generated without external references. However, the dependency on external datasets introduces constraints, such as the potential transfer of commission errors from the Backbone to the IMD product. Future product advancements should therefore aim to reduce dependencies on auxiliary datasets, moving toward a fully automated, Sentinel-2-driven workflow.

## 5.3 Small-scale change

While the classifier has significantly improved, residual commission errors can still occur, particularly in regions with spectral characteristics resembling impervious surfaces, such as beaches, gravel fields, bare soil, or construction sites. An additional complication arises from the presence of semi-impervious surfaces, such as cobblestones, permeable pavements, and other porous materials used in urban design. These materials introduce sub-pixel level variability and spectral ambiguity, making them difficult to distinguish from fully sealed surfaces using remote sensing data alone. This poses a specific challenge when assessing imperviousness decreases, as urban redesign strategies often replace fully sealed surfaces with partially permeable alternatives rather than removing them entirely.

Change detection remains a complex task, particularly regarding the detection of imperviousness losses. These events are statistically rare, often small-scale and hence, difficult to capture accurately, leading to challenges in ensuring precise calibration. Furthermore, the cumulative nature of errors across different operations poses additional challenges. To mitigate this, the change detection methodology relies on the rigorous statistical filtering described in previous sections to ensure that the change maps remain reliable despite these inherent difficulties.

## 5.4 Imperviousness decrease

The occurrence of imperviousness decrease is rare and, when it does happen, it is more likely due to re-greening (complete de-sealing) of an impervious surface rather than an actual decrease in imperviousness. Such changes typically produce a very high signal in the derived change mask. To address the issue, the sensitivity for detecting imperviousness losses was reduced by a factor of 10 by implementing an additional check based on the status layers. This adjustment lowers the model’s sensitivity to smaller changes in the data, helping to minimize false positives, where non-impervious areas are incorrectly identified as having undergone imperviousness changes. Despite this reduction, the model still responds appropriately to clear instances of actual imperviousness losses, ensuring that significant changes are accurately detected while avoiding over-detection of minor or irrelevant changes.

Please note that the reliable detection of imperviousness loss (i.e. de-sealing) remains a methodological challenge. While an increase in loss signals was recorded in the current production, this is attributed to statistical effects arising from the extremely low (and usually small-scale) real-world occurrence of de-sealing processes (i.e. the ‘rare class’ phenomenon). Without a dedicated reference map for imperviousness losses to serve as a training layer, distinguishing these statistical anomalies from genuine changes remains challenging.

## 5.5 GDAL library

Finally, a technical note regarding the GDAL library remains relevant for end-users. The software may prioritize pre-generated pyramids over full-resolution data during resampling, potentially causing artifacts. While this behavior was strictly managed during production by enforcing full-resolution processing, users are advised to exercise caution when resampling HRL data (or other data containing overviews) to avoid introducing unintended errors into derived datasets.

# 6 Terms of use and product technical support

## 6.1 Terms of use

The Terms of Use for the product(s) described in this document, acknowledge that:

“Free, full and open access to the products and services of the Copernicus Land Monitoring Service is made on the conditions that:

1.  When distributing or communicating Copernicus Land Monitoring Service products and services (data, software scripts, web services, user and methodological documentation and similar) to the public, users shall inform the public of the source of these products and services and shall acknowledge that the Copernicus Land Monitoring Service products and services were produced “with funding by the European Union”.
2.  Where the Copernicus Land Monitoring Service products and services have been adapted or modified by the user, the user shall clearly state this.

Users shall make sure not to convey the impression to the public that the user’s activities are officially endorsed by the European Union.

The user has all intellectual property rights to the products he/she has created based on the Copernicus Land Monitoring Service products and services.”

## 6.2 Citation

When **planning to publish a publication (scientific, commercial, etc.)**, it shall explicitly mention:

> “This publication has been prepared using European Union’s Copernicus Land Monitoring Service information; \<insert all relevant DOI links here, if applicable\>” \[8\]

When developing a **product or service using the products or services of the Copernicus Land Monitoring Service**, it shall explicitly mention:

> “Generated using European Union’s Copernicus Land Monitoring Service information; \<insert all relevant DOI links here, if applicable\>”

When **redistributing a part of the Copernicus Land Monitoring Service (product, dataset, documentation, picture, web service, etc.)**, it shall explicitly mention:

> “European Union’s Copernicus Land Monitoring Service information; \<insert all relevant DOI links here, if applicable\>” \[8\]

\<insert all relevant DOI links here, if applicable\>” \[8\]

## 6.3 Product technical support

Product technical support is provided by the product custodian through Copernicus Land Monitoring Service desk \[9\]. Product technical support does not include software specific user support or general GIS or remote sensing support.

More information on the product can be found on the Copernicus Land Monitoring Service product page \[10\].

# 7 List of abbreviations & acronyms

| Abbreviation | Name |
|----|----|
| AI | Artificial Intelligence |
| ATBD | Algorithm Theoretical Basis Document |
| AWS | Amazon Web Services |
| BOA | Bottom-Of-Atmosphere |
| CAφ | Harmonic coefficients (Constant, Amplitude, phase. Pre-processing output) |
| CHM | Refined change mask with sieving applied |
| CHM_raw | Threshold RMSD_21_24 to create a change mask |
| CHM_resampled | Aggregated version of the change mask (mean aggregation) |
| CL | Confidence layer |
| CLC | CORINE Land Cover |
| CLCP_21 | CLCplus Backbone 2021 |
| CLCP_23 | CLCplus Backbone 2023 |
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
| IBU_21 | Impervious Built-Up 2021 update |
| IBU_21_mean | Aggregated version of the binary built-up 2021 (mean) |
| IBU_24 | Impervious Built-Up 2024 update |
| IBU_24_mean | Aggregated version of the binary built-up 2024 (mean) |
| IBUC | Impervious Built-Up Change |
| IBUCL | Confidence layer for Impervious Built-Up (10m) |
| IBUCS | Impervious Built-Up Change Support layer |
| IBUD_24 | Calibrated built-up-densities derived from raw predictions |
| IBUD_24_ref | Reference built-up density |
| IBUD_24_resampled | Aggregate mean of IBUD to lower resolution |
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
| IMD_21 | Imperviousness Density 2021 update |
| IMD_24 | Imperviousness Density 2024 update |
| IMD_24_resampled | Imperviousness Density, 100m |
| IMD_MSK_21 | Mask IMD_21 and CLCP_21 for 2024 imperviousness density calibration |
| IMD_MSK_24 | Mask RIMD_24 and CLCP_23 for 2024 imperviousness density calibration |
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
| NDVI_p0_21 | NDVI reference for 2021 |
| NDVI_p0_24 | NDVI reference for 2024 |
| OSM | Open Street Map |
| PP_21 | Sentinel-2 pre-processing: Harmonic coefficients and quantiles for 2021 |
| PP_24 | Sentinel-2 pre-processing: Harmonic coefficients and quantiles for 2024 |
| PUM | Product User Manual |
| Q\[N\] | N% Quantile (e.g. Q20) (Pre-processing output) |
| R | Resolution |
| RIBUD | RAW imperviousness built-up density (AI model output) |
| RIBUD_24 | Direct predictions from the U-NET model for 2024 (built-up) |
| RIBUD_24_sd | Standard deviations of RIBUD |
| RIMD | RAW imperviousness density (AI model output) |
| RIMD_24 | Direct predictions from the U-NET model for 2024 (imperviousness) |
| RIMD_24_sd | Standard deviations of RIMD |
| RMSD | Root mean squared deviation |
| RMSD_21_24 | Root mean squared deviation between 2021 and 2024 |
| SAR | Synthetic-Aperture Radar |
| SBCC | Share of Built-Up Change Classified |
| SBCCS | Share of Built-Up Change Classified Support layer |
| SBU | Share of Built-Up |
| SBU_24 | Share of Built-Up 2024 update |
| SBUC | Share of Built-Up Change |
| SBUCS | Share of Built-Up Change Support layer |
| SCL | Scene Classification Layer |
| U-Net | Convolutional Neural Network |
| UK | United Kingdom |
| UTM | Universal Transverse Mercator |
| VHR | Very High Resolution |

# 8 References

\[1\] European Space Agency. Sentinel-2 Processing Documentation (2023). <https://sentiwiki.copernicus.eu/web/s2-processing>, accessed on May 6, 2026.

\[2\] Copernicus Sentinel Hub. Sentinel-2 Processing Collection: Processing Baseline (2023). <https://sentiwiki.copernicus.eu/web/s2-processing#S2Processing-Collection-1ProcessingBaselineS2-Processing-Collection-Processing-Baseline>, accessed on May 6, 2026.

\[3\] Copernicus Space Component Data Access. Optical VHR Coverage Over Europe: VHR Image 2021 (2023). <https://dataspace.copernicus.eu/explore-data/data-collections/copernicus-contributing-missions/collections-description/VHR-IMAGE-2021> , accessed 2026-05-06

\[4\] OpenCV Documentation. Image Processing: Shape Transformation Functions (Version 3.4). OpenCV (2023). <https://docs.opencv.org/3.4/d3/dc0/group__imgproc__shape.html>, accessed on May 6, 2026.

\[5\] Ronneberger, O., Fischer, P., & Brox, T. (2015). U-net: Convolutional networks for biomedical image segmentation. In *International Conference on Medical image computing and computer-assisted intervention* (pp. 234-241). Springer, Cham.

\[6\] Corbane, C., Syrris, V., Sabo, F., Politis, P., Melchiorri, M., Pesaresi, M., … & Kemper, T. (2021). Convolutional neural networks for global human settlements mapping from Sentinel-2 satellite imagery. *Neural Computing and Applications*, 33(12), 6697-6720.

\[7\] Tong, X.-Y., Xia, G.-S., Lu, Q., Shen, H., Li, S., You, S., & Zhang, L. (2020). Land-cover classification with high-resolution remote sensing images using transferable deep models. *Remote Sensing of Environment*, 237(111322), 111322. doi:10.1016/j.rse.2019.111322.

\[8\] Copernicus Land Monitoring Service. Data Policy (2025). <https://land.copernicus.eu/en/data-policy>, accessed on May 6, 2026.

\[9\] Copernicus Land Monitoring Service (CLMS). Contact Service Helpdesk (2025) <https://land.copernicus.eu/en/contact-service-helpdesk>, accessed on May 6, 2026.

\[10\] Copernicus Land Monitoring Service. High Resolution Layer Imperviousness (2025). <https://land.copernicus.eu/en/products/high-resolution-layer-imperviousness>, accessed on May 6, 2026.

\[11\] Imperviousness density 2015 (Raster 20 m and 100 m), Europe, 3-yearly. Copernicus Land Monitoring Service. <https://land.copernicus.eu/en/products/high-resolution-layer-imperviousness/imperviousness-density-2015>, accessed on May 6, 2026.

# 9 Annex 1 - Cloud mask weighting

All processes relying on weighted approaches (Ordinary least squares and quantiles calculations) use the following assigned weighting based on the Sen2Cor cloud masks that come along with Sentinel-2 L2A products.

Table 7: Summary of weights applied during pre-processing. Class code and class name refer to the Sen2Cor Scene-classification Layer (SCL)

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

Back to top

## Reuse

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)
