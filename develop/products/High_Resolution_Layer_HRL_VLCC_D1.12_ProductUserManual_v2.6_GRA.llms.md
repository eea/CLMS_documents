# High Resolution Layer Grasslands – Product User Manual (PUM)

Copernicus Land Monitoring Service

This Product User Manual provides comprehensive documentation for the High-Resolution Layer (HRL) Grasslands product within the Copernicus Land Monitoring Service portfolio. It outlines product characteristics, processing methodologies, validation results, and file specifications for pan-European datasets covering the EEA38 region and the United Kingdom. Designed for environmental scientists, policy analysts, and data engineers, the manual details annual status layers for herbaceous cover and permanent grassland, alongside advanced indicators for ploughing, mowing events, and temporal changes, supporting applications such as the Common Agricultural Policy and environmental reporting.

Published

October 8, 2026

Keywords

Copernicus Land Monitoring Service, High Resolution Layer, grassland monitoring, herbaceous cover, product user manual, thematic accuracy, Sentinel-2 time series, grassland management, agricultural monitoring, change detection

  
**Contact:**

European Environment Agency (EEA)  
Kongens Nytorv 6  
1050 Copenhagen K  
Denmark  
[**https://land.copernicus.eu/**](https://land.copernicus.eu/)

# 1 Executive summary

Copernicus is the European Union’s Earth Observation Programme. It offers information services based on satellite Earth observation and in situ (non-space) data. These information services are freely and openly accessible to its users through six thematic Copernicus services (Atmosphere Monitoring, Marine Environment Monitoring, Land Monitoring, Climate Change, Emergency Management and Security).

The Copernicus Land Monitoring Service (CLMS) provides geographical information on land cover and its changes, land use, vegetation state, water cycle and earth surface energy variables to a broad range of users in Europe and across the world in the field of environmental terrestrial applications.

CLMS is jointly implemented by the European Environment Agency (EEA) and the European Commission’s DG Joint Research Centre (JRC).

The High-Resolution Layer (HRL) vegetated land cover characteristics are a set of harmonised yearly maps dedicated to the thematic themes Tree Cover & Forests, Grasslands and Croplands. Those include a rich suite of raster products mapping the yearly status of those land cover types at a spatial resolution of 10 meters and change layers at 3-yearly interval and 20-meter resolution. HRL vegetated land cover characteristics extends the time-series of the existing HRL’s Tree Cover & Forests and Grasslands and complements the CLMS portfolio with new layer dedicated to the mapping of crop types and agricultural practices such as mowing, harvest and cover crops.

# 2 Background of the document

## 2.1 Scope

This Product User Manual is the primary document that users are recommended to read before using the product. It provides a description of the product characteristics, production methodologies and workflows, and information about the product quality of the annual provision of HRL Grasslands. Furthermore, it gives information on the terms of use and product technical support. More detailed information on the methodologies and processing workflows that were used to produce the products can be found in the Algorithm Theoretical Baseline Document (ATBD) \[7\].

## 2.2 Content and structure

In more detail, the document is structured as follows:

- Chapter 3 provides an overview of the lineage of the products in relation to previous productions;
- Chapter 4 contains a review of user requirements;
- Chapter 5 provides on overview of what is included in the High Resolution Layers vegetated land cover characteristics and how the comprised products relate to each other;
- Chapter 6 presents potential application areas and example use cases;
- Chapter 7 provides a description of the products including the nomenclature and class definitions, file naming, spatial resolution format(s), etc.;
- Chapter 8 summarizes the quality assessment, validation procedure and the results;
- Chapter 9 provides information about product access and use conditions as well as the technical product support.

# 3 Lineage of HRL Tree Cover and Forests, Grasslands, and Croplands

High Resolution Layers (HRL)s on Tree Cover & Forests had already been established in the Copernicus Land Monitoring Service (CLMS) portfolio since the reference years 2012 producing initially a Dominant Leaf Type, a Tree Cover Density, and a Forest Type map at a spatial resolution of 20 meters (Figure 3-1). Change layers and reference datasets were included with the reference year 2015. At the same time the accuracy targets were raised towards at least 90% user’s and producer’s accuracy. A further important step followed with the first production for the reference years 2018 (further referred to as Historic HRL Forest 2018) where the spatial resolution of the status layers was raised to 10 meters, the implementation of the change layers was partially reconsidered and target accuracies for the change layers were defined. In addition, new aggregated layer depicting the density of coniferous and broadleaved tree cover was introduced. With the HRL Tree Cover & Forests starting from the reference year 2018 the product specifications have been kept largely in line with the definitions used for the Historic HRL Forest 2018 whereas major changes concerned in particular the move to a yearly update cycle for the status layers and changes to some confidence layers (not shown in Figure 3-1). The new HRL Tree Cover & Forests therefore replace and extend the Historic HRL Forest 2018. This does not include an update of the change layer 2015 – 2018; the new status layers for 2018 are therefore not consistent with the original change layers 2015 – 2018.

HRL’s on Grasslands had already been established in the Copernicus Land Monitoring Service (CLMS) portfolio since the reference year 2015 initially producing a status layer on the absence / presence of grassland (Figure 3-1) with a target Overall Accuracy of 85%. With the reference year 2018, the spatial resolution of the status layers was increased to 10 meters and a change layer with a target Overall Accuracy of 80% was introduced. With the HRL Grasslands starting from the reference year 2017, the product specifications have been largely maintained to ensure consistency with the definitions used for the Historic HRL Grassland 2018 \[9\]. However, several key improvements have been implemented in the current production cycle. In particular, the HRL Grassland (GRA) layer has been transitioned to an annual update cycle for the status layers, complemented by an additional yearly Herbaceous Cover layer that also includes temporary grassland in the reference year. A major methodological enhancement concerns the removal of the Minimum Mapping Unit (MMU) from both the PLOUGH and GRA. While this change enhances the internal coherence and spatial detail of the current HRL Grassland layers, it may lead to minor differences when compared to historic layers where MMU thresholds were still applied. Consequently, users should be aware that apparent discrepancies in small-area grassland dynamics may partly result from the updated processing methodology rather than from true land cover changes. New layers on the count and timing of Grassland Mowing (Minimum Mapping Unit of 0.25 ha) and changes to some confidence layers Figure 3-1 have been introduced. The new HRL Grasslands therefore replaces and extends the Historic HRL Grassland 2018. This does not include an update of the change layer 2015 – 2018; the new status layers for 2018 are therefore not consistent with the original change layers 2015 – 2018.

The HRL Croplands is a new set of layers dedicated to agriculture and comprises several yearly layers mapping crop types (10-metre spatial resolution) and agricultural practices such as harvest, fallow land and secondary crops (10-metre spatial resolution, Minimum Mapping Unit of 0.25 ha).

![This architectural and historical evolution diagram outlines the production periods, status layers, aggregated layers, change layers, reference years, target accuracies, and product transitions for Copernicus Land Monitoring Service (CLMS) High-Resolution Layer (HRL) Forest, Grassland, and Cropland themes across production years 2012, 2015, and 2018. The diagram is divided into three main thematic sections: 1. HRL Forest: - Production 2012: Status layers include Tree Cover Density (TCD) 20m, Dominant Leaf Type (DLT) 20m, and Forest Type (FTY) 20m. Aggregated layers include TCD 100m and FTY 100m. Reference year is 2012 +/- 1 year with a target accuracy of 90% overall accuracy for status layers. - Production 2015: Status layers include TCD 20m, DLT 20m, FTY 20m, and TCD Raw Data Base (RDB). Aggregated layers include TCD 100m and FTY 100m. Change layers include Tree Cover Density Change (TCDC) 20m (marked as \* discontinued) and Dominant Leaf Type Change (DLTC) 20m. Reference year is 2015 +/- 1 year with a target accuracy of minimum 90% user's/producer's accuracy for status layers. - Production 2018: Status layers include TCD 10m, DLT 10m, FTY 10m, and TCD RDB. Aggregated layers include TCD 100m, FTY 100m, Broadleaved Cover Density (BCD) 100m, and Coniferous Cover Density (CCD) 100m. Change layers include Tree Cover Change Mask (TCCM) 20m\*\* (noted as \*\* continued as Tree Cover Presence Change), DLTC 20m, and TCCM RDB. Reference year is 2018 +/- 1 year with a target accuracy of minimum 90% user's/producer's accuracy for status and change layers. - Transition note: From 2018 onward, replaced by yearly updates of HRL Tree Cover & Forests. - Legend mapping: TCD = Tree Cover Density; FTY = Forest Type; DLT = Dominant Leaf Type; TCDC = Tree Cover Density Change; DLTC = Dominant Leaf Type Change; TCCM = Tree Cover Change Mask; BCD = Broadleaved Cover Density; CCD = Coniferous Cover Density. 2. HRL Grassland: - Production 2015: Status layer is Grassland (GRA) 20m. Aggregated layer is GRA 100m. Reference year is 2015 +/- 1 year with a target accuracy of minimum 85% overall accuracy (OA) of status layer per biogeographical regions. - Production 2018: Status layer is GRA 10m. Aggregated layer is GRA 100m. Change layer is Grassland Change (GRAC) 20m. Reference year is 2018 +/- 1 year with a target accuracy of minimum 85% OA for status layer and minimum 80% OA for change layer per biogeographical regions. - Transition note: From 2017 onward replaced by yearly updates of HRL Grasslands. - Legend mapping: GRA = Grassland; GRAC = Grassland Change. 3. HRL Croplands: - Transition note: From 2017 onward yearly updates of HRL Croplands.](High_Resolution_Layer_HRL_VLCC_D1.12_ProductUserManual_v2.6_GRA-media/img-4aeaa54ffdc482ead8ba01c2c0ebe4ad.jpeg)

Figure 3-1: Evolution of HRL Forest and Grassland towards the three product groups HRL Tree Cover & Forests, HRL Grasslands, HRL Croplands.

# 4 Review of User Requirements

In the frame of the Horizon 2020 (H2020) project ECoLaSS a survey \[5\] of key stakeholders has been performed in order to evaluate the user requirements towards the evolution of existing and future Copernicus products. This survey also made use of the results from the Nextspace User Study \[6\] and revealed that HRL users like European institutions, service industry, research and academia, national agencies, regional administrations, NGS or private users would in general appreciate:

- High thematic quality/meaningful and application-oriented product definitions;
- Sufficient spatial and timely resolution concerning both, status layer and change layer;
- Short update cycles;
- Change monitoring;
- Free and open access;
- High technical quality;
- Standardized and comparable nomenclature;
- Transparent and scientific workflows and state-of-the-art methodology;
- Detailed documentation of these workflows and the respective methodology;
- Consistency of the Pan-European products enabling synergistic use of all products;
- Streamlining the pan-European product with global ones;
- Availability of historic data and compatibility of time series;
- Open access to the original Copernicus Sentinel data;
- Sophisticated product presentation and visualisation possibilities in an online viewer on the Copernicus platform;
- IPCC conformity.

While many of these requirements had already been satisfied with previous HRL reference years some could only be implemented within the current update:

- A long-standing thematic gap in the European CLMS portfolio concerning the monitoring of agriculture has been addressed though new products on crop types and agricultural activities. This also improves the separation between grassland and cropland and the IPCC conformity;
- Yearly update cycle for status layer;
- Grassland use intensity (or the dynamics of intensification/ extensification) is partially addressed through a new product on Grassland mowing.

Further requirements that remain to be considered for future updates are for example:

- More fine-grained differentiation among species-rich (extensively used) and separation from species-poor (intensively used) and managed grassland;
- Tree-species compositions and shifts between extensive and intensive management;
- Increased timeliness of availability of the products: The mid-term goal is a product provision at latest 12 months after the end of the reference year.

# 5 Product structure - What are the High Resolution Layers?

The High Resolution Layers (HRL) vegetated land cover characteristics portfolio consists of Tree Cover & Forests, Grasslands and Croplands products (Figure 5-1), which together cover most of what is defined as the Biotic component of the EAGLE Land Cover Components[^1]. More specifically, the mapping is focused on surfaces with a vegetation cover above 30%; an exception to this is tree cover where the objective is to map tree cover with a continuous range of 1-100% Tree Cover Density (TCD), i.e. also below 30%, as far as detectable from 10-metre resolution satellite imagery. This definition is also in line with the Sparsely Vegetated class in the CLCplus Backbone Raster[^2] and considers that detection / classification of vegetation below this threshold is typically more error prone. The definition also aims at largely avoiding overlaps with the non-vegetated land cover characteristics such as HRL Imperviousness, which is focused on areas with less than 10% vegetation cover during any time of the year, for a reference period of 3 year.

Some overlaps between the three product groups are allowed by definition, for example areas with tree crops (i.e. olive, fruit and nut trees) which are included in both the Tree Cover & Forests and the Croplands products. Furthermore, specific vegetations types are not included in the HRL-VLCC portfolio; this concerns areas dominated by natural shrubs (i.e. shrubs that are not under agricultural use) and associations of lichens and mosses.

![System architecture and product hierarchy diagram showing the categorization of Copernicus Land Monitoring Service (CLMS) High Resolution Layers (HRL) for vegetated land cover characteristics. The top-level root node is 'High Resoluton Layers \[sic\] vegetated land cover characteristics'. This root node branches downward into three specific product categories: 1. 'Tree Cover & Forest Products', with a temporal coverage specification of 'yearly since 2018'. 2. 'Grasslands Products', with a temporal coverage specification of 'yearly since 2017'. 3. 'Cropland Products', with a temporal coverage specification of 'yearly since 2017'.](High_Resolution_Layer_HRL_VLCC_D1.12_ProductUserManual_v2.6_GRA-media/img-c975f781e216ad396a6c4d4d4d3d2da9.jpeg)

Figure 5-1: Products within the HRL vegetated land cover characteristics.

Given several interdependencies and potential overlaps among the Grasslands, Croplands and Tree Cover & Forests products, the overall workflow starts with the classification of Base Vegetation Layer (BVL). A high-level description is provided for the overall workflow in Figure 5-2. The yearly BVL classification initially targets the separation of five basic land cover classes being:

1.  *herbaceous vegetation*;
2.  *cropland*;
3.  *tree cover*;
4.  *tree crops* (i.e. nomenclature overlap between broadleaved tree cover and permanent crops in the Croplands product);
5.  *background class* (including bare and sparsely vegetated areas and non-agricultural shrubs);

In a subsequent post-processing step two further classes are derived to delineate the:

6.  *potential overlap herbaceous – cropland* (i.e. pixels which are classified as cropland and herbaceous at least once in the time-series);
7.  The second derived class is derived from the intersection of all areas classified as tree cover and a preliminary version of the Tree Cover Density to delineate areas with low Tree Cover Density and hence allowed overlaps of *herbaceous* and *tree cover*.

The derived yearly BVL is considered for the downstream productions of Grasslands, Croplands and Tree Cover & Forests products as follows:

- For the production of the Grasslands layers: all areas classified as *herbaceous*, *overlap herbaceous – tree cover*, or *overlap herbaceous – Cropland* are considered as the potential maximum extent for the **Herbaceous Cover (HER)** layer. In addition, the BVL classification probabilities for the herbaceous class are used as the main input for the derivation of the **HER** layer.
- For the Croplands layers: the areas delineated as *cropland*, *overlap herbaceous – cropland*, or *Tree Crops* are considered as the maximum extent for the **CTY** classification and further refinement.
- For the Tree Cover & Forests layers: the areas classified as *tree cover*, *overlap herbaceous – tree cover*, *tree crops* and the respective probabilities are used directly to derive the respective change layers and yearly **DLT** and **TCD** status layers.

Within the areas identified as *overlap herbaceous – cropland*, a further harmonization step is carried out downstream. To this end the **CTY** classification initially includes a class for *fodder crops* which are transferred to the **HER** layer if occurring in the designated overlap class.

![System architecture diagram showing the data processing flow and product generation for the Copernicus Land Monitoring Service High Resolution Layers Vegetated Land Cover Characteristics portfolio. The diagram comprises three main components: a Base Vegetation Layer Service, three intermediate Product Services, and stacks of output raster and vector products. 1. Base Vegetation Layer Service (left box): Integrates four primary classes with defined thematic overlaps: - Herbaceous cover (light green, top) - Tree Cover (dark green, bottom) - Cropland (orange, right) - Overlap Herbaceous - Tree Cover (TCD 1-10%) (olive green block on the left) - Overlap Herbaceous - Cropland (e.g., Fodder crops) (yellow-green block in the centre) - Overlap Tree Cover - Cropland (Tree crops) (brown-green block on the right) 2. Intermediate Product Services (middle boxes): - IF processing data from the Herbaceous component, THEN maximum extent and probabilities are fed into Grassland Product Services. - IF processing data from the Cropland component, THEN maximum extent feeds into Cropland Product Services, AND fodder crops feed upwards into Grassland Product Services. - IF processing data from the Tree Cover component, THEN maximum extent and probabilities feed into Forest Product Services. 3. Final Product Stacks (right boxes): - Grassland Product Services generates: Herbaceous Cover (10 m), Grassland (10 m, 100 m), Grassland Change (20 m, Minimum Mapping Unit 1 ha), Grassland Mowing Events (10 m, Minimum Mapping Unit 0.25 ha), and additional subordinate products. - Cropland Product Services generates: Crop Types (10 m, Minimum Mapping Unit 0.25 ha), Cropping patterns (10 m, Minimum Mapping Unit 0.25 ha) including Main Crops, Bare Soil, Secondary Crops, Fallow Land, Annual Crop Characteristics, and additional subordinate products. - Forest Product Services generates: Dominant Leaf Type (10 m), Tree Cover Density (10 m, 100 m), Forest Type (10 m, 100 m), Forest Change (20 m, Minimum Mapping Unit 1 ha), and additional subordinate products.](High_Resolution_Layer_HRL_VLCC_D1.12_ProductUserManual_v2.6_GRA-media/img-f58e34a180f0cb412870cf71e82c7435.jpeg)

Figure 5-2: High-level overview of the relationship between the Base Vegetation Layer and the subsequent production of Grasslands, Croplands and Tree Cover & Forests products

# 6 Product application areas and examples of use cases

The **HRL Tree Cover & Forests, Grasslands** and **Croplands** set of products is designed for use by a broad user community as basis for environmental and regional analysis and for supporting European policies, such as the **Common Agricultural Policy (CAP)**, **LULUCF (Land Use, Land Use Change and Forestry)** regulation, the **Nature Restoration Regulation (NRR)** or the **EU Forest Strategy for 2030**. With this product the **EEA** ensures continuity and further densification of the well-established HRL Tree Cover & Forests, Grasslands and Croplands product time series. Those include a rich suite of raster products at a yearly interval mapping the status, management and dynamics of vegetated lands with a spatial resolution of 10-meter and change layers at 20-meter spatial resolution.

As an example, the following sections provide short information on (potential) use cases at national level, for which the **Copernicus HRL Grasslands** product represent a fundamental input.

## 6.1 Use case: Using Grassland Mowing data for CAP

The **Grassland Mowing Events** are derived using a **Sentinel-2** time-series analysis by identifying vegetation disturbances in the **Herbaceous Cover (HER)** layer. Those disturbances usually show a sharp drop of biophysical signal compared to a previously defined reference.

The information on mowing events can support the implementation of the European **Common Agricultural Policy (CAP)**, in particular, for evaluating its environmental impacts related to grassland management. It is especially relevant to requirements linked to the maintenance and management of permanent grassland, including GAEC 1 on the maintenance of permanent grassland and, in environmentally sensitive contexts, GAEC 9 concerning the protection of environmentally sensitive permanent grassland in Natura 2000 areas. Depending on the national CAP Strategic Plan, mowing-event information may also support the verification of management commitments under eco-schemes or agri-environment-climate interventions where mowing timing, mowing frequency, or the preservation of habitat structure are relevant.

![Two-panel spatial comparison map over an urban and airport landscape, part of the Copernicus Land Monitoring Service (CLMS) High Resolution Layer (HRL) Grassland (GRA) product line (specifically product ID CLMS_HRLVLCC_GRAME_S2021_R10m_E44N26_03035_V01_R00). The geographic extent displays an airport runway, surrounding urban infrastructure, river, and vegetated patches overlaid on an aerial orthophoto. The left panel shows grassland phenology represented by Day of Year (DOY) colour coding ranging from DOY 1 (light cream) to DOY 366 (dark rust red) mapped via a vertical gradient legend labelled 'DOY'. The right panel displays grassland management practices (mowing frequency) colour-coded across five distinct classes mapped via an explicit categorical legend: white indicates all non-mowing areas, light blue indicates all grassland areas that have been mowed once, medium cyan indicates all grassland areas that have been mowed twice, light green indicates all grassland areas that have been mowed three times, and dark green indicates all grassland areas that have been mowed four times. Both panels include a spatial scale bar at the bottom showing increments from 0 m to 600 m (0 m, 100 m, 200 m, 300 m, 400 m, 500 m, 600 m).](High_Resolution_Layer_HRL_VLCC_D1.12_ProductUserManual_v2.6_GRA-media/img-e54512521af2d53bc48ec4405392c9a7.jpeg)

Figure 6-1: Left side: First Grassland Mowing Dates (GRAMD_1) 2021 displaying the start date of a mowing event at Airport Innsbruck, Austria Right side: Grassland Mowing Events (GRAME) 2021 displaying up to 4 mowing events at Airport Innsbruck, Austria. Background: ESRI World Imagery.

## 6.2 Use case: EO-based policy indicators for agricultural monitoring and evaluation

The HRL Croplands and Grasslands layers can support the derivation of EO-based indicators for ex-post agricultural policy evaluation. The Joint Research Centre (JRC) is using these products to develop indicators on crop diversity, crop rotation, secondary crops, crop phenology, and grassland age potentially relevant in different policy domains including the CAP, LULUCF, the Nature Restoration Regulation and the Soil Monitoring Law \[10\]. In this context, the HRLs serve as input data to a broader workflow including quality assessment, correction of selected inconsistencies, indicator computation, and comparison with conventional sources where available. This work shows the strong policy potential of the HRLs, while also underlining the importance of spatial, temporal, and cross-layer consistency for their reliable uptake in policy evaluation.

## 6.3 Use case: Land cover specific monitoring and grassland productivity applications

Detailed and dynamic information on the state of the land provided by the **Grasslands** layers enables the analysis of regional trends in the area occupied by these land covers, which can be relevant for authorities and policy makers. In addition, applications that require information on land-cover status can benefit from the Grasslands layers, particularly where land-cover-specific parameterisation is needed, such as biomass mapping and related productivity applications. This use case is also consistent with the Evoland[^3] C05 cropland/grassland GPP monitoring prototype, which delivers 10 m, 10-daily GPP data for European croplands and grasslands and extends high-resolution productivity monitoring to agricultural areas where such information was previously not available at pan-European scale. The availability of the Grasslands layers supports the identification and spatial delineation of grassland locations where grassland-specific parameterisation can be applied in biomass and productivity models, thereby providing a more detailed and dynamic basis for downstream applications. This is also relevant in the context of HR-VPP-related applications, where vegetation phenology and productivity metrics are used to monitor seasonal dynamics, habitat condition and grassland management intensity. However, the use of the Grasslands layers in downstream productivity or biomass applications should consider the thematic definitions and intended scope of the product, as these layers primarily provide status information on grassland extent and related mowing activity rather than direct biophysical estimates. Users are therefore encouraged to consider the product definition together with the specific requirements of the target application when using the Grasslands layers as input to biomass, productivity or ecosystem-monitoring workflows.

# 7 Product description

The **HRL Grasslands** layers are generally provided in 100km LAEA tiles as shown in Figure 7-1. The five French Oversea Territories are provided in UTM with the layout of the respective territory. The layers are available as Cloud-Optimized GeoTIFFs (COG) per reference year and 100km LAEA tile aligned with the **EEA reference grid**. Each raster file is accompanied by a Persistent Auxiliary metadata (PAM) XML and an INSPIRE XML.

![Geographic coverage map showing the spatial extent for EU-27 and EEA-38 (European Environment Agency 38 member countries) monitoring datasets, divided into standardized grid cells. The legend designates two categories: green grid outlines indicate areas included in EU-27 coverage, while blue grid outlines indicate areas included only in EEA-38 coverage (such as the United Kingdom, Norway, Iceland, Switzerland, Turkey, and Western Balkan countries). Outermost regions and overseas territories such as the Azores, Madeira, and Canary Islands are displayed in inset boxes along the left margin. A linear scale bar at the bottom right ranges from 0 km to 1600 km with 400 km increments. The map illustrates the complete spatial domain covered by Copernicus Land Monitoring Service High Resolution Layers.](High_Resolution_Layer_HRL_VLCC_D1.12_ProductUserManual_v2.6_GRA-media/img-71d020bb68a56a1815ff6c21be2ef2f3.jpeg)

Figure 7-1: LAEA tile layout incl. distinction between tiles to cover EU27 and EEA38 + UK.

The primary layers of the **HRL Grasslands** portfolio (Figure 7-4) include the produced **Grassland (GRA)** status layer and the **Herbaceous Cover (HER)** status layer at a 10-meter resolution. Within the extent of the yearly **HER** layer, **Grassland Mowing Events (GRAME)** and **Grassland Mowing Dates (GRAMD)** are provided on a yearly basis and at a 10-meter resolution. Further layers are the **Ploughing Indicator (PLOUGH)**, the **Grassland Change layer (GRAC)** as well as three accompanying confidence layers, the **Grassland Confidence Layer (GRACL)**, the **Grassland Change Confidence Layer (GRACCL)**, as well as the **Grassland Mowing Events Confidence Layer (GRAMECL)**.

The **Herbaceous Cover (HER)** is a yearly binary layer at a 10-metre spatial resolution displaying information on the presence / absence of herbaceous vegetation cover starting from the reference year 2017. It adheres to the below definition of herbaceous cover and constitutes the basis for all other **HRL Grasslands** layers. A high-level overview of the dependencies among the HRL Grasslands layers is provided in Figure 7-2. The **HER** layer contains permanent and temporary grasslands (e.g. seeded grassland and fodder crops), in case it was the dominant land cover in the respective reference year.

The **HER** layer enables advanced users to derive temporary grasslands according to the different definitions by combining the **Ploughing Indicator (PLOUGH)** and **Grassland (GRA)** layers (see description below). Together with the **PLOUGH** layer, the **HER** layer forms the basis for deriving the **GRA** status layer by excluding all areas where a ploughing event has been detected within the 5-year period preceding the reference year. It is important to note that an area may be classified as both **HER** and **PLOUGH** within the same reference year. This is because the **HER** layer represents the land cover observed during the reference year, whereas the **PLOUGH** layer records the occurrence of a ploughing event at any point during that year. In agricultural practice, temporary herbaceous vegetation cover is often ploughed as part of a crop rotation and subsequently re-sown with herbaceous vegetation within the same growing season. Consequently, such fields may exhibit a herbaceous land cover at the end of the reference year while still having experienced a ploughing event during that year. When deriving the **GRA** status layer, these areas are therefore excluded, ensuring that only grasslands without recent ploughing events are classified as grassland according to the adopted definition.

![Data processing flowchart for generating Copernicus Land Monitoring Service (CLMS) grassland products (yearly 2017–2024). The workflow consists of two parallel input branches feeding into intermediate and final product layers. Branch 1 (Top): Inputs from S-2 (Sentinel-2) archive 2017–2024, High Resolution (HR) Vegetation Phenology & Productivity Start and End of Season, and VLCC (Vegetation Land Cover Characteristics) Herbaceous cover 2017–2024 undergo 'Data preparation and time series analysis' (including an NDVI time-series graph tracking day of year against NDVI value with true mowing events and mowing events algorithm markers). This processing yields Grassland Mowing Dates (yearly 2017–2024), which then feed into Grassland Mowing Events (yearly 2017–2024), subsequently producing Grassland Mowing confidence (yearly 2017–2024). Branch 2 (Bottom): Inputs from Base Vegetation Layer probabilities 2017–2024, HR Vegetation Phenology & Productivity (VPP) Plant Phenology Index timeseries, and Auxiliary Data (CORINE Land Cover, existing GRA2018, etc.) undergo 'HR VPP RMSD analysis and probability refinement' to produce Herbaceous cover (yearly 2017–2024). The Herbaceous cover product combines with auxiliary data to generate the Ploughing Indicator (yearly 2017–2024). Additionally, Herbaceous cover combines with Grassland Mowing outputs to produce Grassland (yearly 2017–2024). Grassland products feed into Grassland confidence (yearly 2017–2024). Furthermore, multi-temporal Grassland layers (GRA 2018/21 and 2021/24) process into Grassland Change (2018/21 & 2021/24), which finally produces Grassland Change confidence (yearly 2017–2024).](High_Resolution_Layer_HRL_VLCC_D1.12_ProductUserManual_v2.6_GRA-media/img-8d875d4ba0640b049c0d3b04ab6f8590.jpeg)

Figure 7-2: Worflow dependencies of HRL Grasslands layers

Before generating the **GRA** layer, the **Ploughing Indicator (PLOUGH)** is derived at 10 metre spatial resolution to define the permanent grassland area. For each pixel in the **HER** layer, the **PLOUGH** layer tracks the time since the most recent ploughing event or the last time it was not covered by herbaceous vegetation. It consists of codes *0* to *6*, which represent the number of years that have passed since the last disruption of herbaceous cover (for reference year 2017: 1 = 2016 and 6 = 2011).

With the introduction of the **HER** layer, some changes were applied to the historical **PLOUGH** layers from the previous 2015 and 2018 HRL Grassland productions to maintain consistency between the **PLOUGH**, **GRA** and **HER** layers. These historical **PLOUGH** layers were originally generated using the methodology and input datasets available at the time and therefore differ from the more recent **VLCC PLOUGH** products (2017–2024), which were produced using an updated processing chain and include the newly introduced **HER** layer as a core component for deriving **GRA** status. To harmonize the historical products with the current product specification, class code *0* now indicates ploughing detected in the current year, while the former class *0* (*no ploughing information*) has been reassigned to class code *253*. Class *100* has been introduced to contain all pixels that changed between two years due to variations in the **HER** layer, while no ploughing event was detected. This harmonization enables users to interpret the historical and recent **PLOUGH** layers consistently while preserving compatibility across the complete time series.

The **Grassland (GRA)** status layer at 10 metre spatial resolution is a direct derivative of the corresponding **HER** and **PLOUGH** layer. All herbaceous areas that indicate ploughing events or herbaceous disruptions in the current and previous five years are masked out, resulting in the permanent grassland areas.

The **HRL Grasslands** portfolio also includes the **Grassland Change (GRAC)** layer at 20 metre resolution, indicating *gain* and *loss* of permanent grassland vegetation between two reference years (e.g. 2018 and 2021) with a Minimum Mapping Unit of 1ha. The **GRAC** layer is derived from the two corresponding 10m **GRA** status layers of the respective reference years. Each **GRA** layer is first resampled from 10m to 20m spatial resolution using a majority rule: a 20m pixel is classified as grassland if at least two of the four constituent 10m pixels are classified as **GRA**. The two resampled 20m layers are then compared on a pixel-by-pixel basis to identify stable grassland, stable non-grassland, grassland gain, and grassland loss.

The **Grassland Mowing (GRAM)** layers map the number of (up to four) detected mowing events per year and their respective start dates. The **Grassland Mowing Events (GRAME)** layer provides annual pixel-based information, starting from 2017, and contains the number of mowing events (*0, 1, 2, 3, 4*) within the detected permanent and temporary grassland extent of the **Herbaceous Cover (HER)**.

The **Grassland Mowing Dates (GRAMD)** layers provides the day-of-year (DOY) for the start of each mowing event. Since up to four mowing events can be detected, **GRAMD** is provided in four individual raster datasets, each depicting the DOY for the first, second, third and fourth mowing event (**GRAMD_1**, **GRAMD_2**, **GRAMD_3**, **GRAMD_4**), respectively. This results in four **GRAMD** layer per reference year/per **GRAME** layer (Figure 7-3).

![Classification event hierarchy and branching logic diagram for GRAME. Key actors, entities, or components involved: GRAME, Event 1, Event 2, Event 3, Event 4, GRAMD_1, GRAMD_2, GRAMD_3, and GRAMD_4. Logic encoded in the diagram: 1. If Event 1 occurs, the process transitions from GRAME to GRAMD_1. 2. If Event 2 occurs, the process transitions from GRAME to GRAMD_2. 3. If Event 3 occurs, the process transitions from GRAME to GRAMD_3. 4. If Event 4 occurs, the process transitions from GRAME to GRAMD_4. The process ends with the respective outcome state: GRAMD_1, GRAMD_2, GRAMD_3, or GRAMD_4 depending on which event is triggered.](High_Resolution_Layer_HRL_VLCC_D1.12_ProductUserManual_v2.6_GRA-media/img-bb84d7f1e8bb08fb91dd65f7dd5dbbcf.jpeg)

Figure 7-3: Grouping of GRAME and GRAMD for one reference year.

To reduce noise in the **GRAMD** layer, a GDAL sieve[^4] filter is applied independently to each of the four **GRAMD** layers. This filter ensures that patches of DOY-values smaller than the threshold of 0.25 ha (25 pixels) is replaced by the value of the largest neighbouring patch, but only if the size of the neighbouring patch is larger than the threshold. Since this filtering is applied individually to each **GRAMD** layer (**GRAMD_1**, **GRAMD_2**, …), in some cases, the newly assigned value is already present in one of the other mowing event date layers at the same location (i.e. the same pixels). In such cases, it results in date duplication, where timing of, for instance, the first mowing event (**GRAMD_1**) and the second mowing event (**GRAMD_2**) share the same DOY. This occurs in approximately 0.4 % of the herbaceous pixels. For further information, please refer to the ATBD \[7\].

Additional layers complementing the **HRL Grasslands** portfolio are the **Confidence Layers (CL)** for which there are three: **Grassland Confidence Layer (GRACL)**, **Grassland Mowing Events Confidence Layer (GRAMECL)** and **Grassland Change Confidence Layer (GRACCL)**. These indicate on the reliability of the classifications by providing additional information on the degree of separability of each grassland/change/mowing pixel from other land cover types. They show the *confidence* of the classifier for each pixel in the grassland/change/mowing classification with values ranging from *0-100% confidence*. This layer may be of interest e.g. for scientific value-added applications, where a-priori confidence of all input data is needed for overall error margin calculation.

![Structural hierarchy diagram of the Copernicus Land Monitoring Service High Resolution Layer Grasslands product portfolio, produced yearly since 2017. The portfolio branches into four main categories: Status, Change, Ancillary, and Reference. Under the Status category, the layers are: Grassland (GRA) at 10 m and 100 m resolution, and Herbaceous Cover (HER) at 10 m resolution. Under the Change category, the layer is: Grassland Change (GRAC) at 20 m resolution. Under the Ancillary category, the layers are: Ploughing indicator (PLOUGH) at 10 m resolution, Grassland Confidence Layer (GRACL) at 10 m resolution, Grassland Change Confidence Layer (GRACCL) at 20 m resolution, and Grassland Mowing at 10 m resolution. The Grassland Mowing category further branches into Grassland Mowing Events (GRAME), Grassland Mowing Dates (GRAMD), and Confidence Layer (GRAMECL). Under the Reference category, the layer is: Samples for internal accuracy assessment (GRAREF).](High_Resolution_Layer_HRL_VLCC_D1.12_ProductUserManual_v2.6_GRA-media/img-53aba53ed972d820ede00b6f48d8ee7c.jpeg)

Figure 7-4: HRL Grasslands product portfolio

## 7.1 Thematic characteristics of the HRL Grasslands Product

In terms of thematic definition of the annual **Grassland (GRA)** status layer has been largely aligned with the **HRL Grassland 2015** and the **Historic HRL Grassland 2018** definition, ensuring consistency and comparability across the time series. Several key improvements have been introduced in the current production cycle. The HRL Grassland (GRA) layer now follows an annual update cycle for the status layers, complemented by a yearly **Herbaceous Cover (HER)** layer that also includes temporary grasslands. The Minimum Mapping Unit (MMU) has been removed from both the **PLOUGH** and **GRA** layers to improve consistency across products and eliminate artificial gains and losses caused by MMU filtering. Table 7-1 provides an overview of the **Land Cover (LC)** and **Land Use (LU)** features that shall be included or excluded in the HRL Grasslands. The definition encompasses natural, semi-natural and managed or cultivated grasslands (according to their origin and utilization) as well as all types of grassland (permanent or seasonal) under highly heterogeneous biogeographic conditions (wet or dry climate, fertile or poor soil).

**Herbaceous cover** within the context of the product is understood as herbaceous vegetation with at least 30% ground cover and with at least 30% graminoid species such as Poaceae, Cyperaceae and Juncaceae. The rate of 30% ground cover density shall be understood as a benchmark implicating that grasslands with \\\ge 30\\\\ ground cover can usually be distinguished clearly from bare ground using 10 meters resolution optical images.

Coastal grasslands, such as grey dunes and salt meadows with at least 30 % cover of graminoids cover, are included. The definition also tolerates non-woody plants such as lichens, mosses, sedges and herbs but excludes wetlands and other peat-forming ecosystems dominated by sedges, reed beds and helophytes dominated systems, tall forbs, fern, and shrub dominated vegetation. The definition includes extensive areas of agricultural grasslands (pastures and meadows) or herbaceous fodder crops and managed recreational grasslands (e.g. lawns). Arable fields with graminoids like winter wheat, barley and rye are explicitly excluded.

Table 7-1: Elements to be included/ excluded in the Herbaceous Cover and Grassland Status Layers

| Elements included | Elements excluded |
|----|----|
| ▪ Natural, semi-natural, agricultural / managed grass-covered surfaces ▪ Grasslands with scattered trees and shrubs covering a maximum 10% ▪ Heathland with high grass cover, maximum of 10% non-grass cover ▪ Coastal grasslands, such as grey dunes and salt meadows located in intertidal flat areas with at least 30% graminoid species of vegetation cover ▪ Sparsely vegetated grasslands (≥30% vegetation cover) ▪ Grasslands in urban areas: parks, urban green spaces in residential and industrial areas ▪ Semi-arid steppes with scattered Artemisia scrub ▪ Meadows: grasslands which are not regularly grazed by domestic livestock, but rather allowed to grow unchecked in order to produce hay ▪ Grasslands in urban areas: sport fields, golf courses ▪ Grasslands on land without use ▪ Natural grasslands on military sites | ▪ Peat forming ecosystems dominated by sedges ▪ Reed beds and helophytes dominated systems ▪ Tall forbs, fern, shrub dominated vegetation ▪ Grasslands that have been observed as tilled in the reference year or the 6 years before (applicable for GRA but not for HER) ▪ Rice fields ▪ Vineyards, orchards, olive groves (if more than 10% shrubs or trees) ▪ Tundra dominated by shrubs and lichens ▪ Grasslands on fresh (and older) clear-cuts in the woods ▪ Sparsely vegetated grasslands with \<30% vegetation cover\\ |

The two main yearly status layers are the **Herbaceous Cover (HER)** layer and the **Grassland (GRA)** layer. They reflect the important distinction between permanent and temporary grassland.

While the criteria for the distinction of permanent and temporary grasslands vary across Europe, the CAP framework defines permanent grassland as land covered by grasses or other herbaceous forage that has not been included in the crop rotation for five years or more. The specification of the **GRA** layer follows this convention and defines permanent Grassland as stable, continuously herbaceous vegetation for at least six years, with no ploughing events occurring during that period. **HER** on the other hand, still includes both permanent and temporary grasslands (e.g. seeded grassland and fodder crops that might have been tilled within the reference year) if it was the dominant land cover in the respective reference year.

The **PLOUGH** layer records detected tilling events annually for the respective reference year and the previous six years, serving as the primary input for distinguishing between temporary herbaceous cover and permanent grassland and thus allows the derivation of the **GRA** from the **HER** layer.

The **Grassland Mowing (GRAM)** layers provide information on timing and number of mowing events where mowing is defined as the cutting of the herbaceous cover with mowing machines or scythes. Such interventions leave typical drops in the time-series of the **Normalized Difference Vegetation Index (NDVI)** which can be detected automatically (Figure 7-5). The **Grassland Mowing Dates (GRAMD)** layers records the **Day of Year (DOY)** of up to four mowing events for all pixels marked as *permanent and temporary grassland in reference year* in the **HER** layer of the respective year. The Minimum Mapping Unit for the **GRAMD** is set to 0.25ha (see section 7. for further details on the implementation of the sieving mechanism). The **GRAME** layer is providing the total count of mowing events recorded per year.

![Line chart with a connected scatter series showing Normalised Difference Vegetation Index (NDVI) values across the Day of year. The Y-axis represents NDVI, scaled from 0.0 to 1.5 with major grid ticks at 0.0, 0.5, 1.0, and 1.5. The X-axis represents Day of year, ranging from approximately 50 to 275. Legend entries: - NDVI Sen2Cor + FMask (represented by blue circular markers connected by a solid orange line) - True mowing events (represented by solid green vertical lines) - Mowing events Sen2Cor + FMask (represented by dashed blue vertical lines) Key data points and series values: - The NDVI series starts around Day 65 with a value of approximately 0.53, rises steadily to a peak near 0.96 around Day 140–150, drops sharply to approximately 0.47 around Day 173, recovers to approximately 0.94 by Day 211, experiences a sharp drop around Day 223, and fluctuates between 0.77 and 0.91 through the remainder of the year up to Day 268. Vertical event markers: - Solid green vertical lines (True mowing events) are located near Day 168, Day 223, and Day 268. - Dashed blue vertical lines (Mowing events Sen2Cor + FMask) are located near Day 173 and Day 223 (coinciding with the second true mowing event). The chart compares detected mowing events derived from Sentinel-2 Sen2Cor and FMask processing against ground-truth mowing events over an annual vegetation cycle.](High_Resolution_Layer_HRL_VLCC_D1.12_ProductUserManual_v2.6_GRA-media/img-3433f6f05ad91460c83c2ada399c664a.png)

Figure 7-5: Exemplary NDVI time-series illustrating the typical drops after mowing events.

## 7.2 Download content, file naming convention and file format(s)

Table 7-2: Download content, file naming convention and file format(s) for HRL Grasslands layers

[TABLE]

## 7.3 Versioning

The **GRAME** and **GRAMD** products were updated from Version 01 (V01) to Version 02 (V02) following the identification of a processing issue during quality assurance.

The issue was caused by the use of an incorrect **HER** extent during the derivation of the **GRAM** layers. As the **HER** layer is one of the primary input datasets used to calculate the **GRAM** layers, this resulted in inconsistencies in the spatial extent of the derived products.

The processing workflow was subsequently corrected, and the affected products were fully reprocessed using the appropriate **HER** extent. Version 02 therefore supersedes Version 01 and should be considered the authoritative release for all **GRAME** and **GRAMD** products. Users are advised to use V02 for all analyses and applications.

## 7.4 Projection and spatial coverage

Table 7-3: Projection and spatial coverage for HRL Grasslands layers

[TABLE]

## 7.5 Spatial resolution

Table 7-4: Spatial resolution for HRL Grasslands layers

|  |  |  |  |
|----|----|----|----|
| Name of layer | Acronym | Pixel size | MMU |
| Grassland | GRA | 10 m | N/A |
| Ploughing Indicator | PLOUGH | 10 m | N/A |
| Herbaceous Cover | HER | 10 m | N/A |
| Grassland Change | GRAC | 20 m | 1.0 ha for classes 1 and 2 only; no MMU for all other classes |
| Grassland Density | GRA | 100 m | N/A |
| Grassland Mowing Events | GRAME | 10 m | 0.25 ha, smaller patches and isolated pixels can still be encountered in neighbourhoods where all patches are below the MMU |
| Grassland Mowing Dates | GRAMD | 10 m | 0.25 ha, smaller patches and isolated pixels can still be encountered in neighbourhoods where all patches are below the MMU |
| Grassland Confidence Layer | GRACL | 10 m | N/A |
| Grassland Change Confidence Layer | GRACCL | 20 m | N/A |
| GRAME Confidence Layer | GRAMECL | 10 m | N/A |

## 7.6 Temporal information

Table 7-5: Temporal information for HRL Grasslands layers

|  |  |  |
|----|----|----|
| **Name of layer** | **Acronym** | **Reference year** |
| Grassland | GRA | 2017, 2018, 2019, 2020, 2021, 2022, 2023, 2024 |
| Ploughing Indicator | PLOUGH |  |
| Herbaceous Cover | HER |  |
| Grassland Mowing Events | GRAME |  |
| Grassland Mowing Dates | GRAMD |  |
| Grassland Confidence Layer | GRACL |  |
| GRAME Confidence Layer | GRAMECL |  |
| Grassland Change | GRAC | 2018 vs. 2021 |
| Grassland Change Confidence Layer | GRACCL | 2021 vs. 2024 |

## 7.7 Product characteristics and class codes

Table 7-6: Characteristics of HRL Grasslands layers

[TABLE]

# 8 Production quality assessment

The aim of this chapter is to inform about the procedures for internal validation and accuracy assessment for the status and change layer with full **EEA38 + UK** coverage. While the different layers have their own quality requirements, all have in common an assessment of the thematic quality which relies on comparing mapped information within the layers with reference data at selected locations.

This procedure contains 3 steps that will be described in the following sections:

- Sampling design
- Response design
- Statistical Analysis

The internal validation of the different **HRL Grasslands** layers follows scientifically accepted and operationally proven validation design, applied in previous productions of various HRL’s of reference years 2012, 2015 and 2018. According to the product specifications, results will be presented in the form of **Overall Accuracies (OA)**, **Producer’s** and **User’s Accuracies**.

## 8.1 Layers to be verified

While the full portfolio on **HRL Grasslands** includes numerous layers and reference years, only a subset of them is concerned by the internal verification exercise. The focus of the assessment has been set on the primary layer being the **Grassland (GRA)** status layer and the **Grassland Change (GRAC)** layer. Furthermore, to keep the effort for the verification manageable the reference years 2018, 2021 and 2024 have been selected to align with the availability of important reference datasets such as **LUCAS 2018** \[2\], the VHR IMAGE coverages of 2018, 2021 and 2024 and readily harmonised GSAA datasets. Since the reference years 2022 and 2023 as well as 2024 have been produced in a separate production cycle, 2022 and 2024 have been considered in addition to check the consistency of the quality over time. An overview of the verified layers and their target accuracies is given in Table 8-1.

Table 8-1: Layers to be verified and target accuracies

| Layer    | Reference year or period | Target accuracy      |
|----------|--------------------------|----------------------|
| GRA 10m  | 2018, 2021, 2022, 2024   | 85% overall accuracy |
| GRAC 20m | 2018-2021, 2021-2024     | 80% overall accuracy |

## 8.2 Sampling Design

The sampling approach is dedicated to assessing the accuracies of the **HRL Grasslands** layers at pan-European level and corresponds to a non-stratified, systematic and random sampling approach based on the 2 km by 2 km LUCAS grid. For the assessment of status products, 10 000 samples are randomly selected over the extended **LUCAS** grid. It is likely that this initial drawing will not overlap many **Grassland changes** due to the “rarity” of changes. The same is true for the HRL **Tree Cover & Forest changes** which have been validated with the same point set. Therefore, 8 000 additional samples were randomly drawn specifically in the changes’ strata of Tree Cover & Forests and Grasslands products. Another 750 samples have been allocated to assess the accuracies for the added coverage of the UK using similar ratios of random samples for the status layers (450) and dedicated samples for Tree Cover Changes (150) and Grassland Change (150). The distributions of the samples are summarized in Table 8-2 and Figure 8-1.

Table 8-2: Overview of sample allocation per subsample

| Subsample purpose | PSU count |
|----|----|
| Initial base sample, non-stratified, systematic and random sampling | ~10000 |
| Change commission – stratified systematic random sampling on areas with Tree Cover Change | changes 2018-2021: ~2000; changes 2021-2024: ~2000 |
| Change commission – stratified systematic random sampling on areas with Grassland Change | changes 2018-2021: ~2000; changes 2021-2024: ~2000 |
| UK – non-stratified, systematic and random sampling | ~450 |
| UK – stratified systematic random sampling on areas with Tree Cover Change | changes 2018-2021: ~150 |
| Change commission – stratified systematic random sampling on areas with Grassland Change | changes 2018-2021: ~150 |
| Total | 18 738 |

![Geographic distribution map showing the pan-European sampling design for the Copernicus Land Monitoring Service High Resolution Layer Grasslands verification. The geographic area covers the European Union Member States, United Kingdom, and neighbouring regions, forming the shape of the European continent through a dense cluster of individual point markers. No legend, scale bar, or coordinate reference system grid lines are visible in the image. The spatial pattern displays a dense, near-continuous field of green and blue circular sample points distributed across continental Europe, the British Isles, Scandinavia, Iceland, and outlying European territories (such as the Canary Islands and Azores or similar archipelagos in the lower left), reflecting the stratified random or systematic sampling approach used for assessing the accuracy of Grassland (GRA) and Grassland Change (GRAC) layers.](High_Resolution_Layer_HRL_VLCC_D1.12_ProductUserManual_v2.6_GRA-media/img-3ed23a2ea70567750ae4848c22e3906d.jpeg)

Figure 8-1: Spatial distribution of 18 738 Primary Sampling Units.

## 8.3 Response Design

The response design is the protocol used for retrieval of the validation/reference information for all sample units. Two types of datasets are used to perform the interpretation of samples units: guiding data and reference data.

Guiding data are those used for production of **HRL Grasslands** layers and consist mainly of time-series of **Sentinel-2** data.

Reference data are complementary and independent data that can provide more spatial details and landscape context:

- **VHR_IMAGE_2018**, **VHR_IMAGE_2021** and **VHR_IMAGE_2024**[^5]: very high resolution optical earth observation imagery, covering **EEA38+UK** for the reference years 2018, 2021 and 2024 (+-1 year).
- Other external datasets:
  - Bing maps image/ cartography layer
  - Open Street Map data
  - Google Earth Image / cartography data
  - Sentinel-2 imagery from January / March / May and July

The interpretation workflow consists of thematic plausibility analysis of a sample units. This means that the class assigned by the layer is known by the interpreter during the interpretation. Depending on the layer, the interpretation workflow can differ in ways described below.

Each point sample (Primary Sampling Unit - PSU) is interpreted for each layer using the reference and guiding data. The use of **Sentinel-2** time series allows to assess the “permanent” characteristic of the herbaceous coverage over the previous years. For the **Grassland (GRA)** status layer, the interpretation is focused on the reference pixel in which the point sample is allocated. The interpretation of a grassland change considers the wider spatial context (typically parcel level) to consider the MMU of 1 ha when evaluating the **Grassland Change (GRAC)** layer. No Secondary Sample Unit (SSU) is used for the interpretation of the samples with respect to grasslands.

## 8.4 Statistical Analysis

For the **HRL Grasslands** product the thematic accuracy levels are defined in terms of **Overall Accuracy**, **Producer’s Accuracy** and **User’s Accuracy** are computed as well and provided for information.

- The **Overall Accuracy (OA)** or **Recognition Rate (\\R_r\\)** is measured by the sum of the diagonal of the Confusion Matrix divided by the total number of controlled points: \\OA \text{ or } R_r = \sum\_{a=1}^{k} \alpha\_{aa} / T\\. The Overall Accuracy assesses the overall agreement between classified and reference data sets. However, for single class themes, it does not necessarily provide a realistic assessment of the quality of the map produced because there can be substantial unbalance between omission and commission errors.
- The row and column totals and the diagonal of the Matrix are used to assess two further types of accuracy, the User’s and Producer’s Accuracy:
  - **Producer’s Accuracy (PA)** for a given class = \\\alpha\_{aa} / C_a\\, representing an (inversely proportional) measure of Omission Error. For instance, an observation has been identified as tree-covered in the validation dataset but was actually classified as another class: it has been omitted from the target class.
  - **User’s Accuracy (UA)** for a given class = \\\alpha\_{aa} / R_a\\, representing an (inversely proportional) measure of the Commission Error (or contamination risk), i.e. errors due to the wrong allocation of an observation (i.e. mapped landcover) to a landcover class. For instance, an observation is classified as broadleaved tree cover but identified as belonging to another class during the validation process: this observation has contaminated another class.

As mentioned in section 8.2, unequal sampling intensity resulting from the stratified systematic sampling approach for change layers will be accounted for by applying a weight factor (\\p\\) to each Sample Unit, based on the ratio between the number of samples and the size of the stratum considered:

\\\hat{p}\_{ij} = \left( \frac{1}{N} \right) \sum\_{x \in (i,j)} \frac{1}{\pi\_{uh}^\*}\\

Where \\i\\ and \\j\\ are the columns and rows in the matrix, \\N\\ is the total number of possible units (population) and \\\pi\\ is the sampling intensity for a given stratum.

This is because the samples from the smaller strata (i.e. change layers) show a higher sampling intensity than those from the larger strata (i.e. status layers). Therefore, a correction for the sampling intensity will be applied to the error matrices produced following the procedure described by \[3\] and applied by \[4\], leading to a weighting factor inversely proportional to the inclusion probability of samples from a given stratum. Not applying this correction could result in underestimating or overestimating map accuracies. In the following sections, the confusion matrices generally contain the statistically correct weighted matrices. For the **Grassland Change (GRAC)** the unweighted matrices, are presented in addition to provide information on the actual number of samples per category and the impact of statistical weights. While the weighted versions provide statistically corrected results for accuracy figures, the application of weights make the matrix cells number difficult to read: the cells contain the number of validation samples for each category with their respective weights applied. The unweighted matrices, on the other hand, present accuracy figures that are less accurate (as the over-representation of change samples is not corrected), but the matrix cells contain number of samples for each category without their weights applied, making it far easier to understand how many validation samples falls into each category.

## 8.5 Verification Results

### 8.5.1 Grassland

The **HRL Grasslands** status layers for the reference years 2018, 2021, 2022 and 2024 should reach an overall accuracy of 85%. Figures derived from this verification exercise show that this target is largely exceeded, where overall accuracies are above 95%, reflecting the high level of quality of the **Grassland (GRA)** status layer, both at **EU27** (Table 8-3) and **EEA38** (Table 8-4) level. For **UK** the required overall accuracy target is met as well, but with slightly lower numbers compared to **EU27** or **EEA38** (Table 8-5).

Table 8-3: GRA validation results at EU27 Level

[TABLE]

[TABLE]

[TABLE]

[TABLE]

Table 8-4: GRA validation results at EEA38 Level

[TABLE]

[TABLE]

[TABLE]

[TABLE]

Table 8-5: GRA validation results for UK

[TABLE]

[TABLE]

[TABLE]

### 8.5.2 Grassland Change

The **Grassland Change (GRAC)** layers largely exceed their **Overall Accuracy** targets of 80% for **EU27**, **EEA38** and **UK** (Table 8-6, Table 8-7, Table 8-8). However, especially for UK the numbers should be interpreted with caution, because some subclasses may be present in a very limited proportion, impacting the robustness of the thematic accuracies at this reporting level.

The Assessment of rare classes, and especially change classes, remains challenging similar to HRL **Tree Cover & Forest changes**. The necessary sample stratification to capture rare change events impacts sampling balance and weighting factors. This means that samples can have different impacts on the accuracy figures depending on the strata they belong to. When comparing the **User’s/ Producer’s accuracies** of subclasses in the **Grassland Change (GRAC)** layers 2018-2021 and 2021-2024 this is shown quite well, with some classes failing to reach the 80% threshold.

Table 8-6: GRAC validation results at EU27 Level - GRAC1821 - EU27 Weighted

[TABLE]

[TABLE]

[TABLE]

[TABLE]

Table 8-7: GRAC validation results at EEA38 level - GRAC1821 - EEA38 Weighted

[TABLE]

[TABLE]

[TABLE]

[TABLE]

Table 8-8: GRAC validation results for UK - GRAC1821 – UK Weighted

[TABLE]

[TABLE]

# 9 Terms of use and product technical support

## 9.1 Terms of use

The product(s) described in this document is/are created in the frame of the Copernicus programme of the European Union by the European Environment Agency (product custodian) and is/are owned by the European Union. The product(s) can be used following Copernicus full free and open data policy, which allows the use of the product(s) also for any commercial purpose. Derived products created by end users from the product(s) described in this document are owned by the end users, who have all intellectual rights to the derived products.

## 9.2 Citation

In cases of re-dissemination of the product(s) described in this document or when the product(s) is/are used to create a derived product it is required to provide a reference to the source. A template is provided below:

“© European Union, Copernicus Land Monitoring Service \<year\>, European Environment Agency (EEA)”

## 9.3 Product technical support

Product technical support is provided by the product custodian through Copernicus Land Monitoring Service helpdesk at <copernicus@eea.europa.eu>. Product technical support does not include software specific user support or general GIS or remote sensing support.

# 10 List of Abbreviations & Acronyms

| Abbreviation | Name                                                         |
|--------------|--------------------------------------------------------------|
| ATBD         | Algorithm Theoretical Basis Document                         |
| BVL          | Base Vegetation Layer                                        |
| CAP          | Common Agricultural Policy                                   |
| CL           | Confidence Layer                                             |
| CLC          | CORINE Land Cover                                            |
| CLMS         | Copernicus Land Monitoring Service                           |
| CLS          | Collecte Localisation Satellites                             |
| COG          | Cloud-Optimized GeoTIFFs                                     |
| CORINE       | Coordination of information on the environment               |
| DOY          | Day Of Year                                                  |
| EAGLE        | EIONET Action Group on Land monitoring in Europe             |
| ECoLaSS      | Evolution of Copernicus Land Services based on Sentinel Data |
| EEA          | European Environment Agency                                  |
| EEA38        | The 32 member and 6 cooperating countries of the EEA         |
| EIONET       | European Environment Information and Observation Network     |
| EO           | Earth Observation                                            |
| EU           | European Union                                               |
| EU27         | The 27 member states of the EU                               |
| GIS          | Geographic Information System                                |
| GRA          | Grassland Status Layer                                       |
| GRAC         | Grassland Change Layer                                       |
| GRACCL       | Grassland Change Confidence Layer                            |
| GRACL        | Grassland Confidence Layer                                   |
| GRAM         | Grassland Mowing                                             |
| GRAMD        | Grassland Mowing Dates                                       |
| GRAME        | Grassland Mowing Events                                      |
| GRAMECL      | Grassland Mowing Events Confidence Layer                     |
| GSAA         | GeoSpatial Aid Application                                   |
| H2020        | Horizon2020                                                  |
| HER          | Herbaceous Cover Layer                                       |
| HR           | High Resolution                                              |
| HRL / HRLs   | High Resolution Layer / High Resolution Layers               |
| HRL VLCC     | High Resolution Layer – Vegetated Land Cover Characteristics |
| ID           | Identification Number                                        |
| IPCC         | Intergovernmental Panel on Climate Change                    |
| JRC          | Joint Research Centre                                        |
| LAEA         | Lambert Azimuthal Equal Area projection                      |
| LC           | Land Cover                                                   |
| LU           | Land Use                                                     |
| LUCAS        | Land Use / Cover Area frame Survey                           |
| LULUCF       | Land Use, Land Use Change and Forestry                       |
| MMU          | Minimum Mapping Unit                                         |
| NDVI         | Normalized Difference Vegetation Index                       |
| NVLCC        | Non-Vegetated Land Cover Characteristics                     |
| OA           | Overall Accuracy                                             |
| PA           | Producer Accuracy                                            |
| PAM          | Permanent Auxiliary metadata                                 |
| PLOUGH       | Ploughing Indicator                                          |
| Rr           | Recognition Rate                                             |
| SSU          | Secondary Samples Units                                      |
| UA           | User’s Accuracy                                              |
| UK           | United Kingdom                                               |
| UTM          | Universal Transverse Mercator                                |
| VHR          | Very High Resolution                                         |
| VITO         | Vlaamse Instelling voor Technologisch Onderzoek              |
| XML          | Extensible Markup Language                                   |

# 11 References

\[1\] T. Duan et al., NGBoost: Natural Gradient Boosting for Probabilistic Prediction (2020), ICML 2020

\[2\] Eurostat. (2018). LUCAS Survey 2018. \[Data set\]. <https://ec.europa.eu/eurostat/web/lucas/data/primary-data>.

\[3\] Selkowitz, D. J., & Stehman, S. V. (2011). Thematic accuracy of the National Land Cover Database (NLCD) 2001 land cover for Alaska. *Remote Sensing of Environment*, 115(6), 1401-1407.

\[4\] Olofsson, P., Foody, G. M., Stehman, S. V., & Woodcock, C. E. (2013). Making better use of accuracy data in land change studies: Estimating accuracy and area and quantifying uncertainty using stratified estimation. *Remote Sensing of Environment*, 129, 122-131.

\[5\] ECoLaSS (2019). Deliverable D3.2 - Service Evolution Requirements Report Vol. 2 <https://www.ecolass.eu/_files/ugd/c90769_5a431f06039141a6b4db4d6b4596d272.pdf> (accessed 28 October 2024)

\[6\] Nextspace (2018). Work performed by the Nextspace consortium – Observation Requirements (February 2018); <https://www.copernicus.eu/en/documentation/technical-documents/technical-documents> (accessed 28 October 2024)

\[7\] CLMS Vegetated HRL ATBD (2026). HRL Algorithm Technical Basis Document

\[8\] CLMS HRL Grassland 2015 (2017). HRL Grassland 2015 Product Specifications

\[9\] CLMS HRL Grassland 2018 (2021). Grassland 2018 and Grassland change 2015-2018 User Manual, <https://land.copernicus.eu/en/technical-library/hrl-grassland-2018-product-user-manual>

\[10\] Urraca R, Claverie M, Iordanov M, Martinez-Sanchez L, Van der Velde M (2026), Evaluating agricultural policies from space,Publications Office of the European Union, European. Commission, Ispra, 2026, JRC146242

# 12 Annex I – Colour tables for HRL Grasslands

Table 0-1: Colour palette and attributes of GRA layer

| Class Code | Class Name          | Red | Green | Blue | Color Preview |
|------------|---------------------|-----|-------|------|---------------|
| 0          | all non-grass areas | 240 | 240   | 240  |               |
| 1          | grassland           | 163 | 199   | 56   |               |
| 255        | outside area        | 0   | 0     | 0    |               |

Table 0-2: Colour palette and attributes of HER layer

| Class Code | Class Name | Red | Green | Blue | Color Preview |
|----|----|----|----|----|----|
| 0 | non-grassland in reference year | 240 | 240 | 240 |  |
| 1 | permanent and temporary grassland in reference year | 116 | 151 | 11 |  |
| 255 | outside area | 0 | 0 | 0 |  |

Table 0-3: Colour palette and attributes of PLOUGH layer

| Class Code | Class Name | Red | Green | Blue | Color Preview |
|----|----|----|----|----|----|
| 0 | Indication of ploughing in current year | 66 | 0 | 0 |  |
| 1 | 1 year since last indication of ploughing | 128 | 0 | 0 |  |
| 2 | 2 years since last indication of ploughing | 199 | 60 | 18 |  |
| 3 | 3 years since last indication of ploughing | 230 | 107 | 37 |  |
| 4 | 4 years since last indication of ploughing | 247 | 153 | 59 |  |
| 5 | 5 years since last indication of ploughing | 252 | 201 | 91 |  |
| 6 | 6 years since last indication of ploughing | 255 | 236 | 140 |  |
| 100 | Change of herbaceous cover | 229 | 251 | 17 |  |
| 253 | no ploughing information | 240 | 240 | 240 |  |
| 255 | outside area | 0 | 0 | 0 |  |

Table 0-4: Colour palette and attributes of GRAC layer

| Class Code | Class Name | Red | Green | Blue | Color Preview |
|----|----|----|----|----|----|
| 0 | unchanged non-grassland in both years | 240 | 240 | 240 |  |
| 1 | grassland gain | 0 | 141 | 246 |  |
| 2 | grassland loss | 255 | 0 | 0 |  |
| 10 | unchanged grassland in both years | 163 | 199 | 56 |  |
| 254 | unclassifiable in any of parent status layers | 153 | 153 | 153 |  |
| 255 | outside area | 0 | 0 | 0 |  |

Table 0-5: Colour palette and attributes of GRACL layer

| Class Code | Class Name | Red | Green | Blue | Color Preview |
|----|----|----|----|----|----|
| 0 | 0% grassland confidence | 194 | 82 | 60 |  |
| 1-49 | 1-49% grassland confidence | colour shades in between |  |  |  |
| 50 | 50% grassland confidence | 123 | 237 | 0 |  |
| 51-99 | 51-99% grassland confidence | colour shades in between |  |  |  |
| 100 | 100% grassland confidence | 12 | 47 | 122 |  |
| 253 | all non-grassland areas | 240 | 240 | 240 |  |
| 255 | outside area | 0 | 0 | 0 |  |

Table 0-6: Colour palette and attributes of GRACCL layer

| Class Code | Class Name | Red | Green | Blue | Color Preview |
|----|----|----|----|----|----|
| 0 | change confidence (0-100): 0 | 194 | 82 | 60 |  |
| 1-49 | change confidence (0-100): 01-49 | colour shades in between |  |  |  |
| 50 | change confidence (0-100): 50 | 123 | 237 | 0 |  |
| 51-99 | change confidence (0-100): 51-99 | colour shades in between |  |  |  |
| 100 | change confidence (0-100): 100 | 12 | 47 | 122 |  |
| 253 | all non-change areas | 240 | 240 | 240 |  |
| 255 | outside area | 0 | 0 | 0 |  |

Table 0-7: Colour palette and attributes of GRAMECL layer

| Class Code | Class Name | Red | Green | Blue | Color Preview |
|----|----|----|----|----|----|
| 0 | confidence value (0-100): 0 | 194 | 82 | 60 |  |
| 1-49 | confidence value (0-100): 1-49 | colour shades in between |  |  |  |
| 50 | confidence value (0-100): 50 | 123 | 237 | 0 |  |
| 51-99 | confidence value (0-100): 51-99 | colour shades in between |  |  |  |
| 100 | confidence value (0-100): 100 | 12 | 47 | 122 |  |
| 253 | non-herbaceous area | 240 | 240 | 240 |  |
| 255 | outside area | 0 | 0 | 0 |  |

Table 0-8: Colour palette and attributes of GRAME layer

| Class Code | Class Name | Red | Green | Blue | Color Preview |
|----|----|----|----|----|----|
| 0 | all non-mowing areas | 240 | 240 | 240 |  |
| 1 | all grassland areas that have been mowed once | 237 | 248 | 251 |  |
| 2 | all grassland areas that have been mowed twice | 178 | 226 | 226 |  |
| 3 | all grassland areas that have been mowed three times | 102 | 194 | 164 |  |
| 4+ | all grassland areas that have been mowed four times or more times | 35 | 139 | 69 |  |
| 253 | all non-herbaceous areas | 240 | 240 | 240 |  |
| 255 | outside area | 0 | 0 | 0 |  |

Table 0-9: Colour palette and attributes of GRAMD layer

| Class Code | Class Name | Red | Green | Blue | Color Preview |
|----|----|----|----|----|----|
| 0 | no mowing detected | 240 | 240 | 240 |  |
| 1 | Mowing date (DOY) 1 | 255 | 237 | 195 |  |
| 2-181 | Mowing date (DOY) 2-181 | colour shades in between |  |  |  |
| 182 | Mowing date (DOY) 182 | 175 | 74 | 51 |  |
| 183-365 | Mowing date (DOY) 183-365 | colour shades in between |  |  |  |
| 366 | Mowing date (DOY) 366 | 113 | 12 | 2 |  |
| 65533 | all non-herbaceous areas | 240 | 240 | 240 |  |
| 65535 | outside area | 0 | 0 | 0 |  |

Table 0-10: Colour palette and attributes of GRA100 layer

| Class Code | Class Name | Red | Green | Blue | Color Preview |
|----|----|----|----|----|----|
| 0 | all non-grassland areas | 245 | 255 | 200 |  |
| 1-49 | grassland cover density of 1-49 % | colour shades in between |  |  |  |
| 50 | grassland cover density of 50 % | 205 | 228 | 129 |  |
| 51-99 | grassland cover density of 51-99% | colour shades in between |  |  |  |
| 100 | grassland cover density of 100 % | 163 | 199 | 56 |  |
| 255 | outside area | 0 | 0 | 0 |  |

Back to top

## Footnotes

## Reuse

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

[^1]: https://land.copernicus.eu/en/eagle?tab=technical_implementation

[^2]: https://land.copernicus.eu/en/technical-library/product-user-manual-clc-backbone-2021

[^3]: https://www.evo-land.eu/method/biomass-mapping/

[^4]: GDAL Documentation – Sieve Filter

[^5]: https://dataspace.copernicus.eu/explore-data/data-collections/copernicus-contributing-missions/ccm-collections-availability
