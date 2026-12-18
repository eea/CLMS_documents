# High Resolution Layer Tree Cover & Forests 2018-present – Product User Manual (PUM)

Copernicus Land Monitoring Service

This Product User Manual provides comprehensive documentation for the Copernicus High Resolution Layer Tree Cover and Forests product portfolio. It details product characteristics, production workflows, nomenclature standards, and data access methods for pan-European raster datasets including Tree Cover Density, Dominant Leaf Type, and Forest Type maps. Designed for environmental scientists, policy analysts, and data engineers, the manual supports applications in forest monitoring, biomass estimation, and European policy compliance such as the Common Agricultural Policy and LULUCF regulations.

Published

October 8, 2026

Keywords

Tree Cover Density, Dominant Leaf Type, Forest Type, High Resolution Layer, Copernicus Land Monitoring Service, Sentinel-2 imagery, land cover classification, thematic accuracy assessment, cloud-optimized geotiff, spatial resolution

**Website:** [**https://land.copernicus.eu/**](https://land.copernicus.eu/)  
**License:** [**CC BY 4.0creative-commonshttps://creativecommons.org/licenses/by/4.0/**](https://creativecommons.org/licenses/by/4.0/)

# 1 Executive summary

Copernicus is the European Union’s Earth Observation Programme. It offers information services based on satellite Earth observation and in situ (non-space) data. These information services are freely and openly accessible to its users through six thematic Copernicus services (Atmosphere Monitoring, Marine Environment Monitoring, Land Monitoring, Climate Change, Emergency Management and Security).

The Copernicus Land Monitoring Service (CLMS) provides geographical information on land cover and its changes, land use, vegetation state, water cycle and earth surface energy variables to a broad range of users in Europe and across the world in the field of environmental terrestrial applications.

CLMS is jointly implemented by the European Environment Agency (EEA) and the European Commission’s Directorate General (DG) Joint Research Centre (JRC).

The High Resolution Layer (HRL) vegetated land cover characteristics are a set of harmonised yearly maps dedicated to the thematic themes Tree Cover & Forests, Grasslands and Croplands. These include a rich suite of raster products mapping the yearly status of those land cover types at a spatial resolution of 10 metres and change layers at 3-yearly interval and 20-metre resolution. HRL vegetated land cover characteristics extends the time-series of the existing HRL’s Tree Cover & Forests and Grasslands and complements the CLMS portfolio with new layer dedicated to the mapping of crop types and agricultural practices such as mowing, harvest and cover crops.

# 2 Background of the document

## 2.1 Scope

This Product User Manual is the primary document that users are recommended to read before using the product. It provides a description of the product characteristics, production methodologies and workflows, and information about the product quality of the annual provision of HRL Tree Cover & Forests. Furthermore, it gives information on the terms of use and product technical support. More detailed information on the methodologies and processing workflows that were used to produce the products can be found in the Algorithm Theoretical Baseline Document (ATBD) \[7\].

## 2.2 Content and structure

In more detail, the document is structured as follows:

- Chapter 3 provides an overview of the lineage of the products in relation to previous HRL productions;
- Chapter 4 contains a review of user requirements;
- Chapter 5 provides on overview of what is included in the High Resolution Layers Vegetated Land Cover Characteristics and how the comprised products relate to each other;
- Chapter 6 presents potential application areas and example use cases;
- Chapter 7 provides a description of the products including the nomenclature and class definitions, file naming, spatial resolution format(s), etc.;
- Chapter 8 summarizes the quality assessment, validation procedure and the results;
- Chapter 9 provides information about product access and use conditions as well as the technical product support.

# 3 Lineage of HRL Tree Cover and Forests, Grasslands, and Croplands

High Resolution Layers (HRL) on Tree Cover & Forests had already been established in the Copernicus Land Monitoring Service (CLMS) portfolio since the reference years 2012 producing initially a Dominant Leaf Type (DLT), a Tree Cover Density (TCD), and a Forest Type (FTY) map at a spatial resolution of 20 metres (Figure 3-1). Change layers and reference datasets were included with the reference year 2015. At the same time the accuracy targets were raised towards at least 90% user’s and producer’s accuracy for the DLT and TCD status layers. A further important step followed with the first production for the reference years 2018 (further referred to as Historic HRL Forest 2018) where the spatial resolution of the status layers was raised to 10 metres, the implementation of the change layers was partially reconsidered and target accuracies of 90% user’s and producer’s accuracy for the change layers were defined. In addition, new aggregated layers depicting the density of coniferous and broadleaved tree cover were introduced. With the HRL Tree Cover & Forests starting from the reference year 2018 the product specifications have been kept largely in line with the definitions used for the Historic HRL Forest 2018 \[8\] whereas major changes concerned in particular the move to a yearly update cycle for the status layers and changes to some confidence layers (not shown in Figure 3-1). The new HRL Tree Cover & Forests therefore replace and extend the Historic HRL Forest 2018. This does not include an update of the change layer 2015 – 2018; the new status layers for 2018 are therefore not consistent with the original change layers 2015 – 2018.

HRL’s on Grasslands had already been established in the Copernicus Land Monitoring Service (CLMS) portfolio since the reference years 2015 initially producing a status layer on the absence / presence of grassland (Figure 3-1) with a target Overall Accuracy of 85%. With the reference year 2018, the spatial resolution of the status layers was increased to 10 metres and a change layer with a target Overall Accuracy of 80% was introduced. With the HRL Grasslands starting from the reference year 2017, the product specifications have been largely maintained to ensure consistency with the definitions used for the Historic HRL Grassland 2018 \[9\]. However, several key improvements have been implemented in the current production cycle. In particular, the HRL Grassland (GRA) layer has been transitioned to an annual update cycle for the status layers, complemented by an additional yearly Herbaceous Cover layer that also includes temporary grassland in the reference year. A major methodological enhancement concerns the removal of the Minimum Mapping Unit (MMU) from both the PLOUGH and GRA. While this change enhances the internal coherence and spatial detail of the current HRL Grassland layers, it may lead to minor differences when compared to historic layers where MMU thresholds were still applied. Consequently, users should be aware that apparent discrepancies in small-area grassland dynamics may partly result from the updated processing methodology rather than from true land cover changes. New layers on the count and timing of Grassland Mowing (Minimum Mapping Unit of 0.25 ha) and changes to some confidence layers (not shown in detail in Figure 3-1) have been introduced. The new HRL Grasslands therefore replaces and extends the Historic HRL Grassland 2018. This does not include an update of the change layer 2015 – 2018; the new status layers for 2018 are therefore not consistent with the original change layers 2015 – 2018.

The HRL Croplands is a new set of layers dedicated to agriculture and comprises several yearly layers mapping crop types (10-metre spatial resolution) and agricultural practices such as harvest, fallow land and secondary crops (10-metre spatial resolution, Minimum Mapping Unit of 0.25 ha).

![This architectural and historical evolution diagram outlines the production periods, status layers, aggregated layers, change layers, reference years, target accuracies, and product transitions for Copernicus Land Monitoring Service (CLMS) High-Resolution Layer (HRL) Forest, Grassland, and Cropland themes across production years 2012, 2015, and 2018. The diagram is divided into three main thematic sections: 1. HRL Forest: - Production 2012: Status layers include Tree Cover Density (TCD) 20m, Dominant Leaf Type (DLT) 20m, and Forest Type (FTY) 20m. Aggregated layers include TCD 100m and FTY 100m. Reference year is 2012 +/- 1 year with a target accuracy of 90% overall accuracy for status layers. - Production 2015: Status layers include TCD 20m, DLT 20m, FTY 20m, and TCD Raw Data Base (RDB). Aggregated layers include TCD 100m and FTY 100m. Change layers include Tree Cover Density Change (TCDC) 20m (marked as \* discontinued) and Dominant Leaf Type Change (DLTC) 20m. Reference year is 2015 +/- 1 year with a target accuracy of minimum 90% user's/producer's accuracy for status layers. - Production 2018: Status layers include TCD 10m, DLT 10m, FTY 10m, and TCD RDB. Aggregated layers include TCD 100m, FTY 100m, Broadleaved Cover Density (BCD) 100m, and Coniferous Cover Density (CCD) 100m. Change layers include Tree Cover Change Mask (TCCM) 20m\*\* (noted as \*\* continued as Tree Cover Presence Change), DLTC 20m, and TCCM RDB. Reference year is 2018 +/- 1 year with a target accuracy of minimum 90% user's/producer's accuracy for status and change layers. - Transition note: From 2018 onward, replaced by yearly updates of HRL Tree Cover & Forests. - Legend mapping: TCD = Tree Cover Density; FTY = Forest Type; DLT = Dominant Leaf Type; TCDC = Tree Cover Density Change; DLTC = Dominant Leaf Type Change; TCCM = Tree Cover Change Mask; BCD = Broadleaved Cover Density; CCD = Coniferous Cover Density. 2. HRL Grassland: - Production 2015: Status layer is Grassland (GRA) 20m. Aggregated layer is GRA 100m. Reference year is 2015 +/- 1 year with a target accuracy of minimum 85% overall accuracy (OA) of status layer per biogeographical regions. - Production 2018: Status layer is GRA 10m. Aggregated layer is GRA 100m. Change layer is Grassland Change (GRAC) 20m. Reference year is 2018 +/- 1 year with a target accuracy of minimum 85% OA for status layer and minimum 80% OA for change layer per biogeographical regions. - Transition note: From 2017 onward replaced by yearly updates of HRL Grasslands. - Legend mapping: GRA = Grassland; GRAC = Grassland Change. 3. HRL Croplands: - Transition note: From 2017 onward yearly updates of HRL Croplands.](High_Resolution_Layer_Tree_Cover_and_Forests_2018-present_PUM_v2-media/img-4aeaa54ffdc482ead8ba01c2c0ebe4ad.jpeg)

Figure 3-1: Evolution of HRL Forest and Grassland towards the three product groups HRL Tree Cover & Forests, HRL Grasslands, HRL Croplands.

# 4 Review of User Requirements

In the frame of the Horizon 2020 (H2020) project ECoLaSS a survey \[5\] of key stakeholders has been performed in order to evaluate the user requirements towards the evolution of existing and future Copernicus products. This survey made also use of the results from the Nextspace User Study \[6\] and revealed that HRL users like European institutions, service industry, research and academia, national agencies, regional administrations, NGOs or private users would in general appreciate:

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
- IPCC (Intergovernmental Panel on Climate Change) -compliant land-use categories.

While many of these requirements had already been satisfied with previous HRL reference years some could only be implemented within the current update:

- A long-standing thematic gap in the European CLMS portfolio concerning the monitoring of agriculture has been addressed though new products on crop types and agricultural activities. This also improves the separation between grassland and cropland and the IPCC conformity;
- Yearly update cycle for status layer;
- Grassland use intensity (or the dynamics of intensification/ extensification) is partially addressed through a new product on Grassland mowing.

Further requirements that remain to be considered for future updates are for example:

- More fine-grained differentiation among species-rich (extensively used) and separation from species-poor (intensively used) and managed grassland;
- Tree-species compositions and shifts between extensive and intensive management;
- Increased timeliness of availability of the products: The mid-term goal is a product provision at latest 12 months after the end of the reference year.

# 5 Product structure - What are the High Resolution Layers?

The High Resolution Layers (HRL) vegetated land cover characteristics portfolio consists of Tree Cover & Forests, Grasslands and Croplands products (Figure 5-1), which together cover most of what is defined as the Biotic component of the EAGLE Land Cover Components[^1]. More specifically, the mapping is focused on surfaces with a vegetation cover above 30%; an exception to this is tree cover where the objective is to map tree cover with a continuous range of 1-100% Tree Cover Density (TCD), i.e. also below 30%, as far as detectable from 10-metre resolution satellite imagery. This definition is also in line with the Sparsely Vegetated class in the CLCplus Backbone Raster[^2] and considers that detection / classification of vegetation below this threshold is typically more error-prone. The definition also aims at largely avoiding overlaps with the non-vegetated land cover characteristics such as HRL Imperviousness, which is focused on areas with less than 10% vegetation cover during any time of the year, for a reference period of 3 year.

Some overlaps between the three product groups are allowed by definition, for example areas with tree crops (i.e. olive, fruit and nut trees) which are included in both the Tree Cover & Forests and the Croplands products. Furthermore, specific vegetations types are not included in the HRL Vegetated Land Cover Characteristics (VLCC) portfolio; this concerns areas dominated by natural shrubs (i.e. shrubs that are not under agricultural use) and associations of lichens and mosses.

![Structural hierarchy diagram showing the Copernicus Land Monitoring Service (CLMS) High Resolution Layers (HRL) vegetated land cover characteristics portfolio. The top-level category is 'High Resoluton Layers vegetated land cover characteristics'. This branches downward into three distinct product categories: 1. Tree Cover & Forest Products, with the temporal coverage specification 'yearly since 2018'. 2. Grasslands Products, with the temporal coverage specification 'yearly since 2017'. 3. Cropland Products, with the temporal coverage specification 'yearly since 2017'. The process flow branches from the single parent category to all three child categories simultaneously in a parallel hierarchical structure.](High_Resolution_Layer_Tree_Cover_and_Forests_2018-present_PUM_v2-media/img-a5cefda6587445e6c21f2e0009b9fdd3.jpeg)

Figure 5-1: Products within the HRL vegetated land cover characteristics.

Given several interdependencies and potential overlaps among the Grasslands, Croplands and Tree Cover & Forests products, the overall workflow starts with the classification of Base Vegetation Layer (BVL). A high-level description is provided for the overall workflow in Figure 5-2. The yearly BVL classification initially targets the separation of five basic land cover classes being:

1.  *herbaceous vegetation*;
2.  *cropland*;
3.  *tree cover*;
4.  *tree crops* (i.e. nomenclature overlap between broadleaved tree cover and permanent crops in the Croplands product);
5.  *background class* (including bare and sparsely vegetated areas and non-agricultural shrubs);

In a subsequent post-processing step two further classes are derived to delineate the:

6.  *potential overlap herbaceous – cropland* (i.e. pixels which are classified as cropland and herbaceous at least once in the time-series);
7.  The second derived class is derived from the intersection of all areas classified as tree cover and a preliminary version of the Tree Cover Density to delineate areas with low Tree Cover Density and hence allowed overlaps of herbaceous and tree cover.

The derived yearly BVL is considered for the downstream productions of Grasslands, Croplands and Tree Cover & Forests products as follows:

- For the production of the Grasslands layers: all areas classified as herbaceous, overlap herbaceous – tree cover, or overlap herbaceous – Cropland are considered as the potential maximum extent for the Herbaceous Cover (HER) layer. In addition, the BVL classification probabilities for the herbaceous class are used as the main input for the derivation of the HER layer.
- For the Croplands layers: the areas delineated as cropland, overlap herbaceous – cropland, or Tree Crops are considered as the maximum extent for the Crop Type (CTY) classification and further refinement.
- For the Tree Cover & Forests layers: the areas classified as tree cover, overlap herbaceous – tree cover, tree crops and the respective probabilities are used directly to derive the respective change layers and yearly DLT and TCD status layers.

Within the areas identified as overlap herbaceous – cropland, a further harmonization step is carried out downstream. To this end the CTY classification initially includes a class for fodder crops which are transferred to the HER layer if occurring in the designated overlap class.

![System architecture diagram showing the data processing flow and product generation for the Copernicus Land Monitoring Service High Resolution Layers Vegetated Land Cover Characteristics portfolio. The diagram comprises three main components: a Base Vegetation Layer Service, three intermediate Product Services, and stacks of output raster and vector products. 1. Base Vegetation Layer Service (left box): Integrates four primary classes with defined thematic overlaps: - Herbaceous cover (light green, top) - Tree Cover (dark green, bottom) - Cropland (orange, right) - Overlap Herbaceous - Tree Cover (TCD 1-10%) (olive green block on the left) - Overlap Herbaceous - Cropland (e.g., Fodder crops) (yellow-green block in the centre) - Overlap Tree Cover - Cropland (Tree crops) (brown-green block on the right) 2. Intermediate Product Services (middle boxes): - IF processing data from the Herbaceous component, THEN maximum extent and probabilities are fed into Grassland Product Services. - IF processing data from the Cropland component, THEN maximum extent feeds into Cropland Product Services, AND fodder crops feed upwards into Grassland Product Services. - IF processing data from the Tree Cover component, THEN maximum extent and probabilities feed into Forest Product Services. 3. Final Product Stacks (right boxes): - Grassland Product Services generates: Herbaceous Cover (10 m), Grassland (10 m, 100 m), Grassland Change (20 m, Minimum Mapping Unit 1 ha), Grassland Mowing Events (10 m, Minimum Mapping Unit 0.25 ha), and additional subordinate products. - Cropland Product Services generates: Crop Types (10 m, Minimum Mapping Unit 0.25 ha), Cropping patterns (10 m, Minimum Mapping Unit 0.25 ha) including Main Crops, Bare Soil, Secondary Crops, Fallow Land, Annual Crop Characteristics, and additional subordinate products. - Forest Product Services generates: Dominant Leaf Type (10 m), Tree Cover Density (10 m, 100 m), Forest Type (10 m, 100 m), Forest Change (20 m, Minimum Mapping Unit 1 ha), and additional subordinate products.](High_Resolution_Layer_Tree_Cover_and_Forests_2018-present_PUM_v2-media/img-f58e34a180f0cb412870cf71e82c7435.jpeg)

Figure 5-2: High-level overview of the relationship between the Base Vegetation Layer and the subsequent production of Grasslands, Croplands and Tree Cover & Forests products

# 6 Product application areas and examples of use cases

The HRL Tree Cover & Forests, Grasslands and Croplands set of products is designed for use by a broad user community as basis for environmental and regional analysis and for supporting political decision-making, such as the Common Agricultural Policy (CAP), LULUCF (Land Use, Land Use Change and Forestry) regulation, the Nature Restoration Regulation (NRR), or the EU Forest Strategy for 2030. Notably, the NRR (Regulation (EU) 2024/1991) explicitly refers to the Tree Cover Density dataset as the basis for determining urban tree canopy cover, thereby establishing a direct legal reference to the HRL framework within EU legislation. With this product the EEA ensures continuity and further densification of the well-established HRL Tree Cover & Forests, Grasslands and Croplands product time series. Those include a rich suite of raster products at a yearly interval mapping the status, management and dynamics of vegetated lands with a spatial resolution of 10-metre and change layers at 20-metre spatial resolution. As an example, the following sections provide short information on (potential) use cases at national level, for which the Copernicus HRL Tree Cover & Forests product represent a fundamental input.

## 6.1 Use Case: Monitoring of Tree Cover Change and Dominant Leaf Type

The Tree Cover Presence Change (TCPC) layer documents losses and gains of tree cover area larger or equal to 1 ha every three years since 2018 and can serve as a reliable information source for forest authorities. The example shown in Figure 6-1 is also confirmed by the Dominant Leaf Type (DLT) layer pictured in Figure 6-2.

![Satellite imagery comparison and change detection map from the Copernicus Land Monitoring Service High Resolution Layers vegetated land cover portfolio. The visual consists of three panels displaying a forested and agricultural landscape containing a linear water body: two satellite imagery panels on the left and a classified change detection map on the right. The top-left panel shows a reference satellite image of the area with a scale bar at the bottom indicating distances of 0 m, 400 m, 800 m, 1200 m, 1600 m, and 2000 m. The bottom-left panel shows a target satellite image with two annotated zones: a red ellipse highlighting an area of upper landscape change and a yellow ellipse highlighting an area of lower landscape change. The right panel displays a categorical change detection raster map corresponding to the same geographic extent, with a scale bar matching the left panels and a four-class legend transcribed verbatim: • White (Class 0): unchanged no tree cover • Green (Class 1): new tree cover \[not visible in raster\] • Red (Class 2): loss of tree cover • Grey (Class 10): unchanged tree cover The water body and associated non-vegetated features appear in white running diagonally across the centre of the classified map. The spatial distribution indicates extensive areas of tree cover loss (red patches) interspersed within large tracts of unchanged tree cover (grey background).](High_Resolution_Layer_Tree_Cover_and_Forests_2018-present_PUM_v2-media/img-6c310aa38b527483678b0dd594f9f2d8.jpeg)

Figure 6-1: Right: Tree Cover Presence Change documenting tree cover loss areas between 2018-2021 in Harz mountains, Germany. Left side shows S2 scenes (top left: 2018, bottom left: 2021) with clearly visible clear cut sides (yellow circle) and dead trees (red circle), caused by drought and bark beetle infestation

![A four-panel comparison of High Resolution Layer Vegetated Land Cover Characteristics (HRL VLCC) maps for the years 2018, 2019, 2020, and 2021, illustrating changes in tree cover and disturbance over time. Each panel displays a spatial extent divided into three land cover classes indicated by a legend in the bottom-left corner: Class 0 (white) representing no tree cover, Class 1 (light green) representing broadleaved trees, and Class 2 (dark green) representing coniferous trees. A prominent linear white feature representing a non-forested corridor, such as a river valley or infrastructure corridor, runs diagonally from the lower-left to the upper-right across all four panels. Comparing the temporal sequence reveals a significant increase in white areas (no tree cover / disturbance) appearing across the landscape in the 2020 and 2021 panels compared to the relatively stable forest cover shown in the 2018 and 2019 panels.](High_Resolution_Layer_Tree_Cover_and_Forests_2018-present_PUM_v2-media/img-34a9c110296add09afc4285a4c724d09.jpeg)

Figure 6-2: DLT time series showing the gradual decrease of coniferous tree cover from 2018 to 2021

## 6.2 Use case: Land cover specific monitoring and parametrization for biomass monitoring.

Detailed and dynamic information on the state of the land as provided by the HRL Tree Cover & Forests layers allows to analyse regional trends in the area occupied by these land covers, which could be relevant information for authorities and policy makers. Furthermore, applications which require information on the status of lands can benefit from the HRL Tree Cover & Forests.

Within the EvoLand3 project, HRL Tree Cover & Forest products are relevant in particular for the forest biomass mapping activities, which support the expansion of CLMS products by developing, among other prototypes, spatio-temporally consistent estimates of above-ground woody biomass (AGB) and forest canopy height (FCH). In this context, HRL Tree Cover and Forests layers support the delineation of tree-covered and forested areas, the stratification of modelling domains, and the assignment of forest-specific parameterisations in biomass-related workflows. HRL Tree Cover & Forest products are also used in the context of HR-VPP-related applications, where they support land-cover-specific parameterisation in downstream productivity applications. Dominant Leaf Type (DLT) is used to distinguish between tree-covered and non-tree-covered areas and between broadleaved and coniferous forest environments, in workflows related to gross primary productivity (GPP), net primary productivity (NPP) estimation.

## 6.3 Use Case: Feasibility study for tree species mapping

Umweltbundesamt (UBA), Germany: Explorative use of the HRL Tree Cover & Forests as base information and further analysis towards derivation of tree species from Sentinel-2 data in the frame of a feasibility study with German and Austrian partners. Results from 5 case study sites show that a number of 8-16 tree species could be detected using multi-temporal Sentinel-2 data. The study showed that a high number of available cloud-free satellite scenes and the availability of additional adequate local reference data for algorithm training are required for retrieval of the results.

There is such demand for a tree species map in Germany at:

- Umweltbundesamt (UBA - Environmental Protection Agency): Assessment and risk analysis of forest ecosystems, assessment of material discharges (critical loads), monitoring of indicators in the framework of the German Strategy for Adaptation to Climate Change.
- Bundesamt für Naturschutz (BfN – Federal Agency for Nature Conservation): renewable energy planning, requiring tree species composition to identify valuable habitats; considering adaptation to climate change.
- Thünen-Institut (TI – Federal Research Institute for Rural Areas, Forestry and Fisheries): Tree species accounting for the German State-of-Forest report („Wald-Zustandsbericht“).

# 7 Product description

The HRL Tree Cover & Forests layers are generally provided in 100km LAEA tiles as shown in Figure 7-1. The five French Oversea Territories are provided in UTM with the layout of the respective territory. The layers are available as Cloud-Optimized GeoTIFFs (COG) per reference year and 100km LAEA tile aligned with the EEA reference grid. Each raster file is accompanied by a Persistent Auxiliary metadata (PAM) XML and an INSPIRE XML.

The HRL Tree Cover & Forests layers comprise two yearly primary status layers: Dominant Leaf Type (DLT) and Tree Cover Density (TCD). The status layers at 10-metre spatial resolution share the same spatial extent and provide information on the leaf type (DLT) and the proportional tree cover at pixel level (TCD). These layers map trees wherever they occur, also outside of what is (technically) a forest.

In the HRL Tree Cover & Forests product there is an additional status layer that applies the Food and Agriculture Organization (FAO) forest definition[^3], and can therefore be called a (sensu stricto) forest product: the Forest Type (FTY) layer (in 10 metres and 100 metres resolution). The fact that TCD and DLT do not have a forest definition and filtering applied, makes it possible for users to adapt the existing tree cover density / dominant leaf type layers to their own forest definition (if different from the FAO definition). Following the FAO definition, the FTY excludes tree cover with a density of less than 10%, trees located in urban areas or under agricultural use, and group of trees smaller than 0.5 ha. This information is sourced from Corine Land Cover and the HRL Imperviousness datasets and is made available in the auxiliary Forest Additional Support Layer (FADSL). The Minimum Mapping Width (MMW) of 20 metres suggested by the FAO definition is not enforced and thinner tree cover elements mapped in the DLT are retained as long as they satisfy the MMU of 0.5ha.

The yearly status layers classifications at a spatial resolution of 10 metres represent the input for two change layers which follow a 3-yearly update cycle. Those are a Tree Cover Presence Change (TCPC)[^4] and a Dominant Leaf Type Change (DLTC) layers in 20-metre spatial resolution and with a Minimum Mapping Unit of 1 ha. The TCPC layer includes four thematic classes out of which two indicate changes (new tree cover/loss of tree cover) over a 3-year period. The DLTC is derived by dedicated GIS operations from TCPC and the primary status layer (DLT) for the respective reference years. It includes 6 thematic classes, thereof 4 change classes.

![Geographic coverage map showing the spatial extent for EU-27 and EEA-38 (European Environment Agency 38 member countries) monitoring datasets, divided into standardized grid cells. The legend designates two categories: green grid outlines indicate areas included in EU-27 coverage, while blue grid outlines indicate areas included only in EEA-38 coverage (such as the United Kingdom, Norway, Iceland, Switzerland, Turkey, and Western Balkan countries). Outermost regions and overseas territories such as the Azores, Madeira, and Canary Islands are displayed in inset boxes along the left margin. A linear scale bar at the bottom right ranges from 0 km to 1600 km with 400 km increments. The map illustrates the complete spatial domain covered by Copernicus Land Monitoring Service High Resolution Layers.](High_Resolution_Layer_Tree_Cover_and_Forests_2018-present_PUM_v2-media/img-71d020bb68a56a1815ff6c21be2ef2f3.jpeg)

Figure 7-1: LAEA tile layout including distinction between tiles to cover EU27 and EEA38.

Further, aggregated layers of the status layers at 100-metre resolution are provided, as well as additional auxiliary layers and some reference datasets (Figure 7-2). The TCD at 100-metre spatial resolution is derived through spatial aggregation from the 10-metre TCD status layer for the respective reference year. Broadleaved Cover Density (BCD) and Coniferous Cover Density (CCD) layers depict respectively the percentage of broadleaved and coniferous pixel at 100-metre spatial resolution. They are derived through aggregation of the 10-metre DLT for the respective reference year.

![Product hierarchy diagram showing the Copernicus Land Monitoring Service (CLMS) High Resolution Layer (HRL) for Tree Cover & Forests, produced yearly since 2018. The portfolio is categorised into four main branches: Status, Change, Ancillary, and Reference. Under the Status category, five products are listed: 1. Dominant Leaf Type (DLT) at 10 m resolution. 2. Tree Cover Density (TCD) at 10 m and 100 m resolution. 3. Forest Type (FTY) at 10 m and 100 m resolution. 4. Broadleaved Cover Density (BCD) at 100 m resolution. 5. Coniferous Cover Density (CCD) at 100 m resolution. Under the Change category, two products are listed: 1. Tree Cover Presence Change (TCPC) at 20 m resolution. 2. Dominant Leaf Type Change (DLTC) at 20 m resolution. Under the Ancillary category, four products are listed: 1. Dominant Leaf Type Confidence Layer (DLTCL) at 20 m resolution. 2. Tree Cover Density Confidence Layer (TCDCL) at 20 m resolution. 3. Tree Cover Presence Change Confidence Layer (TCPCCL) at 20 m resolution. 4. Forest Additional Support Layer (FADSL) at 10 m resolution. Under the Reference category, one dataset is listed: 1. Samples for internal accuracy assessment (FORREF).](High_Resolution_Layer_Tree_Cover_and_Forests_2018-present_PUM_v2-media/img-3320c448f7d4607f3cc0b15b6c2519a3.jpeg)

Figure 7-2: HRL Tree Cover & Forests product portfolio

## 7.1 Thematic characteristics of the Tree Cover & Forests Product

Table 7-1 provides an overview of the Land Cover (LC) and Land Use (LU) features that shall be included or excluded in the “tree cover” mapping, if detectable from the satellite imagery. In general, this definition has been kept consistent with previous productions since the initial reference year 2012.

The Tree Cover Density (TCD) is defined as the „vertical projection of tree crowns to a horizontal earth’s surface“ and provides information on the proportional crown coverage per pixel. Reference TCD values have originally been derived using Very High Resolution (VHR) satellite data and/or aerial ortho-imagery as reference data. Thereby TCD is assessed on different VHR sources by visual interpretation following a 10x10 point grid approach, resulting in proportional density information on a 100 x 100 metres grid level. This density information can be linked with the average spectral values from the input satellite data to train regression models which are subsequently used to estimate the TCD for areas where no reference data is available.

TCD shows a natural sensitivity towards phenology and radiometric influences (e.g. haze). Consequently, the magnitude of TCD values strongly relies on the availability and quality of adequate satellite input data and reference data and may vary regionally. Furthermore, extreme weather events and climate conditions (e.g. European droughts since 2018) show a negative influence on the magnitude of density values due to leaf colouring and leaf shedding.

Table 7-1: Elements to be included/excluded in tree cover

[TABLE]

## 7.2 Download content, file naming convention and file format(s)

Table 7-2: Download content, file naming convention and file format(s) for HRL Tree Cover & Forests layers

[TABLE]

## 7.3 Projection and spatial coverage

Table 7-3: Projection and spatial coverage for HRL Tree Cover & Forests layers

[TABLE]

## 7.4 Spatial resolution

The native spatial resolution of the Tree Cover & Forests products DLT, TCD and FTY is 10 metres and linked to the highest resolution of Sentinel-2 (red, blue, green and near-infrared bands) as the primary input data source. For products at 20 metres and 100 metres, aggregation rules are defined in the ATBD \[7\]. The spatial resolution should, however, not be confused with the size and location-precision of the elements that can be represented in the maps. The latter is limited by certain factors that are intrinsic to the available input data:

- Ground Resolved Distance (GRD) is a metric that better reflects the spatial resolution of a satellite sensor than the spatial resolution of the image. For Sentinel-2 recent estimates suggest a GRD around 12.5 metres \[10\]
- To fully leverage Sentinel-2, the analyses of the time-series are essential. Since the completion of the reprocessing of Sentinel-2 Collection-1 the multi-temporal co-registration is better than 4m in most cases[^5] whereas observations until August 2021 only had a co-registration accuracy of 12 metres before the reprocessing[^6].
- Most other input data have a coarser spatial resolution (e.g. Sentinel-1 ~20 metre, Sentinel-2 short wave infrared at 20 metre).
- The detectability of land cover elements can be further limited by the intensity of their reflectance. This concerns for example vegetation on very bright soils or in urban areas where the reflectance of the brighter non-vegetated surfaces easily dominates the recorded reflectance within one pixel.

While it is difficult to quantify the cumulative effect and variability of these factors, limited detectability and spatial uncertainty of elements at a scale from 10-20 metres should probably be considered for the usage and validation of the maps.

Table 7-4: Spatial resolution for HRL Tree Cover & Forests layers

| Name of layer | Acronym | Pixel size | MMU |
|----|----|----|----|
| Tree Cover Density | TCD | 10 m / 100 m | N/A |
| Dominant Leaf Type | DLT | 10 m | N/A |
| Tree Cover Presence Change | TCPC | 20 m | MMU 1.0 ha per change classes (incl. hole filling of no-change patches inside change areas) |
| Dominant Leaf Type Change | DLTC | 20 m | Inherited from TCPC no further MMU on leaf type classes applied |
| Forest Type | FTY | 10 m / 100 m | 0.5 ha |
| Forest Additional Support Layer | FADSL | 10 m | N/A |
| Broadleaved Cover Density | BCD | 100 m | N/A |
| Coniferous Cover Density | CCD | 100 m | N/A |
| Tree Cover Density Confidence Layer | TCDCL | 10 m | N/A |
| Dominant Leaf Type Confidence Layer | DLTCL | 10 m | N/A |
| Tree Cover Presence Change Confidence Layer | TCPCCL | 20 m | 1.0 ha inherited from TCPC |

## 7.5 Temporal information

Table 7-5: Temporal information for HRL Tree Cover & Forests layers

| Name of layer | Acronym | Reference year |
|----|----|----|
| Tree Cover Density | TCD | 2018, 2019, …, 2024 |
| Dominant Leaf Type | DLT | 2018, 2019, …, 2024 |
| Broadleaved Cover Density | BCD | 2018, 2019, …, 2024 |
| Coniferous Cover Density | CCD | 2018, 2019, …, 2024 |
| Tree Cover Density Confidence Layer | TCDCL | 2018, 2019, …, 2024 |
| Dominant Leaf Type Confidence Layer | DLTCL | 2018, 2019, …, 2024 |
| Forest Type | FTY | 2018, 2021, 2024 |
| Forest Additional Support Layer | FADSL | 2018, 2021, 2024 |
| Tree Cover Presence Change Confidence Layer | TCPCCL | 2018 – 2021, 2021 – 2024 |
| Tree Cover Presence Change | TCPC | 2018 – 2021, 2021 – 2024 |
| Dominant Leaf Type Change | DLTC | 2018 – 2021, 2021 – 2024 |

## 7.6 Product characteristics and class codes

Table 7-6: Characteristics of HRL Tree Cover & Forests layers

[TABLE]

# 8 Production quality assessment

The aim of this chapter is to inform about the procedures for internal validation and accuracy assessment for the status and change layer across the full EEA38 area. While the different layers have their own quality requirements, all have in common an assessment of the thematic quality which relies on comparing mapped information within the layers with reference data at selected locations.

This procedure contains 3 steps that will be described in the following sections:

- Sampling design
- Response design
- Statistical Analysis

The internal validation of the HRL Tree Cover & Forests layers follows scientifically accepted and operationally proven validation design, applied in previous productions of various HRL’s of reference years 2012, 2015 and the initial version for 2018. According to the product specifications, results will be presented in the form of Overall Accuracies (OA), Producer’s and User’s Accuracies.

## 8.1 Layers to be verified

While the full portfolio on HRL Tree Cover & Forests includes numerous layers and reference years, only a subset of them is concerned by the internal verification exercise. The focus of the assessment has been set on the primary layers being the Dominant Leaf Type (DLT), Tree Cover Density (TCD) and change layers: Tree Cover Presence Change (TCPC) and Dominant Leaf Type Change (DLTC). Furthermore, to keep the effort for the verification manageable the reference years 2018, 2021 and 2024 have been selected to align with the availability of important reference datasets such as the VHR IMAGE coverages of 2018, 2021 and 2024. Since the reference years 2022 and 2023 as well as 2024 have been produced in a separate production cycle, 2022 and 2024 have been considered in addition to check the consistency of the quality over time. An overview of the verified layers and their target accuracies is given in Table 8-1.

Table 8-1: Layers to be verified and target accuracies

| Layer     | Reference year or period | Target accuracy                       |
|-----------|--------------------------|---------------------------------------|
| DLT 10 m  | 2018, 2021, 2022, 2024   | Min. 90% user’s / producer’s accuracy |
| TCD 10 m  | 2018, 2021, 2022, 2024   | Min. 90% user’s / producer’s accuracy |
| TCPC 20 m | 2018-2021, 2021-2024     | 90% user’s / producer’s accuracy      |

## 8.2 Sampling Design

The sampling approach to assess the accuracies of the HRL Tree Cover & Forests product at pan-European level is a non-stratified, systematic and random sampling approach based on the 2 km by 2 km LUCAS grid. For the assessment of status layers, 10 000 samples are randomly selected over the extended LUCAS grid. It is likely that this initial drawing will not overlap many Tree Cover Changes due to the “rarity” of changes. The same is true for the HRL Grasslands Changes which have been validated with the same point set. Therefore, 8 000 additional samples were randomly drawn specifically in the changes’ strata of Tree Cover & Forests and Grasslands products. Another 750 samples have been allocated to assess the accuracies for the added coverage of the UK using similar ratios of random samples for the status layers (450) and dedicated samples for Tree Cover Changes (150) and Grassland Change (150). The distributions of the samples are summarized in Table 8-2 and Figure 8-1.

Table 8-2: Overview of sample allocation per subsample

[TABLE]

![Geographic map covering the European continent and surrounding regions, displaying the spatial distribution of green circular marker points representing sampling locations used for the Base Vegetation Layer classification. The geographic extent spans from Iceland in the northwest, across the main European landmass from Scandinavia down to the Mediterranean, including the Iberian Peninsula, Italy, Greece, and eastern European territories extending towards the Black Sea and parts of western Turkey, as well as outlying island groups such as the Canary Islands and Madeira in the southwest. The distribution consists of densely packed, uniform green circular points that delineate the overall land boundary contour of Europe. Axis labels, scale bar, compass, and legend are not present.](High_Resolution_Layer_Tree_Cover_and_Forests_2018-present_PUM_v2-media/img-2137abd2ba4cbd31d69603a1541f8d3e.jpeg)

Figure 8-1: Spatial distribution of 18 738 Primary Sampling Units.

## 8.3 Response Design

The response design is the protocol used for retrieval of the validation/reference information for all sample units. Two types of datasets are used to perform the interpretation of samples units: guiding data and reference data.

Guiding data are those used for production of the HRL Tree Cover & Forests product and consist mainly of time-series of Sentinel data.

Reference data are complementary and independent data that can provide more spatial details and landscape context:

- VHR_IMAGE_2018, VHR_IMAGE_2021 and VHR_IMAGE_2024[^7]: very high resolution optical earth observation imagery, covering EEA38+UK for the reference years 2018, 2021 and 2024 (+-1 year).
- Other external datasets:
  - Bing maps image/ cartography layer
  - Open Street Map data
  - Google Earth Image / cartography data
  - Sentinel-2 imagery from January / March / May and July

The interpretation workflow consists of thematic plausibility analysis of a sample units. This means that the class assigned by the layer is known by the interpreter during the interpretation. Depending on the layer, the interpretation workflow can differ in ways described below.

Given the difficulty to assess the Tree Cover Density (TCD) or the Dominant Leaf Type (DLT) within a 10-metre pixel using the available guiding and reference data, it has been decided, for the status products of 2024, to opt for an approach already used for the validation of previous HRL Tree Cover & Forests layers. This approach consists of using Secondary Samples Units (SSU) distributed on a 5x5 grid around the initial sample unit (Figure 8-2). During the reference interpretation of each year, each SSU is assigned a code depicting if it overlaps a tree or not. If yes, the leaf type is to be identified. An SSU can then be labelled 0 (not tree), 1 (broadleaf tree) or 2 (coniferous tree).

SSU information is aggregated to derive TCD or the DLT around the initial sample unit, which will collect this aggregated information. Reference tree density information is the ratio between tree labelled SSUs (code 1 or 2) over the 25 SSUs. Reference Dominant Leaf Type information consists of the label majority (or relative majority) within the 25 SSUs: if 13 or more SSUs are labelled “no tree”, the initial sample unit gets the reference DLT label “no tree”. If less than 13 SSUs are labelled “no tree”, the initial sample unit gets the reference DLT label which corresponds to the majority of tree labelled SSUs (coniferous or broadleaved).

![High-resolution satellite imagery fragment overlaid with a regular spatial sampling grid bounded by a solid green outer border. A 6x6 grid structure is visible, defined by white grid lines. Intersecting grid nodes are marked by small white dots across the area. A single central grid node, positioned at the intersection of the middle grid lines, is highlighted by a larger red and white circular marker representing the primary sampling or validation point. The underlying background displays heterogeneous land cover features, including dark vegetative tree cover and lighter bare or herbaceous patches.](High_Resolution_Layer_Tree_Cover_and_Forests_2018-present_PUM_v2-media/img-a3700f6ac706ffb9069a5565e2bdca18.jpeg)

Figure 8-2: Secondary Sample Units used for 2024 Tree Cover & Forests reference layers. Red dot: initial sample; white dot: secondary sample unit; green outline: area around the initial sample that is used to derived product statistics.

To compare this reference information with the layers, an extraction is performed over the SSU extent (green outline in Figure 8-2): the average value of the TCD pixels is assigned to the initial sample; and the count of “no tree”, “broadleaved tree cover” and “coniferous tree cover” DLT pixels is used to assigned a DLT value to the initial sample. The initial sample can thus present TCD and DLT information as long as trees are present over the 5x5 SSU grid, even if the initial sample is not covering a tree-covered area. This explains why the percentage of samples labelled as tree cover can be systematically higher than the percentage of tree covered area.

For change layers, the initial sample is interpreted without using the SSU grid, as change layer specifications (existence of an MMU for example) are not compatible with the direct comparison of status SSU values to detect changes. The MMU is considered during the sample interpretation.

Regarding the interpretation of the samples for 2022 there are some specificities that require further explanations. Since the VHR_IMAGE_2021 contains mostly images from 2020 and 2021 the interpretation requires a stronger reliance on Sentinel-2 data from 2022. Given the coarser spatial resolution of Sentinel-2 compared to VHR, this leads to slightly higher uncertainties during visual interpretation compared to verification exercises for years 2018 and 2021.

The analysis for the year 2022 builds on results from the 2021 verification activity. As the amount of landcover changes between 2021 and 2022 is expected to be minimal, the reference dataset 2021 is expected to still be mostly valid in 2022. Thus, the response design focusses on a plausibility approach: reference dataset from 2021 is compared with 2022 products and:

- For samples where reference 2021 = product 2022 the sample is not revisited and the reference 2021 is considered still valid in 2022 (i.e. reference 2021 becomes reference 2022)
- For samples where reference 2021 ≠ product 2022, a new interpretation for the reference value is performed. This will allow to identify and update samples where land cover changes occurred, or correct errors within the reference database (= coding uncertainties in 2021 that can be clarified in 2022).

Such a plausibility approach was also used during 2021 verification activities. Following this plausibility analysis few samples might still contain different reference codes for 2021 and 2022 even if no actual changes have occurred on the ground. Such cases are typically caused by low quality EO data in both years which renders the interpretation difficult.

These limitations should be considered when comparing the accuracies of 2021 and 2022 since the higher uncertainty in the interpretation for 2022 might in some cases have biased the plausibility interpretation towards the values in the product.

## 8.4 Statistical Analysis

For the HRL Tree Cover & Forests the thematic accuracy level is requested to reach different targets defined by user’s and producer’s accuracies which need to be derived from confusion matrices. For the Dominant Leaf Type (DLT) layers the confusion matrices are constructed and User’s and Producer’s accuracies are derived for each class. For the Tree Cover Density (TCD) with continuous values between 0 and 100%, User’s and Producer’s accuracies for each percentage class would not provide meaningful information. Therefore 2 statistical analyses are produced:

- A scatterplot between TCD aggregated measures (product and reference) at sample location.
- User’s and Producer’s accuracies for 2 density classes: TCD 0-\<30% and TCD 30-100%.

For the Tree Cover Presence Change (TCPC) layers, a confusion matrix can be constructed directly, and producer’s and user’s accuracies are derived for each class of land cover.

The row and column totals and the diagonal of the matrix are used to assess two further types of accuracy, the User’s and Producer’s accuracy:

- Producer’s Accuracy (PA) for a given class = \\\alpha\_{aa} / C_a\\, representing an (inversely proportional) measure of Omission Error. For instance, an observation has been identified as tree-covered in the validation dataset but was actually classified as another class: it has been omitted from the target class.
- User’s Accuracy (UA) for a given class = \\\alpha\_{aa} / R_a\\, representing an (inversely proportional) measure of the Commission Error (or contamination risk), i.e. errors due to the wrong allocation of an observation (i.e. mapped landcover) to a landcover class. For instance, an observation is classified as broadleaved tree cover, but identified as belonging to another class during the validation process: this observation has contaminated another class.

As mentioned in section 8.2, unequal sampling intensity resulting from the stratified systematic sampling approach for change layers will be accounted for by applying a weight factor (\\p\\) to each Sample Unit, based on the ratio between the number of samples and the size of the stratum considered:

\\\hat{p}\_{ij} = \left( \frac{1}{N} \right) \sum\_{x \in (i,j)} \frac{1}{\pi\_{uh}^\*}\\

Where \\i\\ and \\j\\ are the columns and rows in the matrix, \\N\\ is the total number of possible units (population) and \\\pi\\ is the sampling intensity for a given stratum.

This is because the samples from the smaller strata (i.e. change layers) show a higher sampling intensity than those from the larger strata (i.e. status layers). Therefore, a correction for the sampling intensity will be applied to the error matrices produced following the procedure described by \[3\] and applied by \[4\], leading to a weighting factor inversely proportional to the inclusion probability of samples from a given stratum. Not applying this correction could result in underestimating or overestimating map accuracies. On the following sections, the confusion matrices generally contain the statistically correct weighted matrices. For the changes the unweighted matrices, are presented in addition to provide information on the actual number of samples per category and the impact of statistical weights.

## 8.5 Verification Results

### 8.5.1 Tree Cover Density

In the confusion matrices below, the rows refer to the product classes and the columns to the reference classes. This section presents the results of TCD validation in the form of scatterplots (Figure 8-3, Figure 8-4, Figure 8-5) and confusion matrices (Table 8-3, Table 8-4, Table 8-5). The TCD layers for all validated reference years exceed the required Producer’s and User’s accuracies target (90%), at EU27 (Table 8-3), EEA38 level (Table 8-4) and UK level (Table 8-5). All validated TCD layers (2018, 2021, 2022 and 2024) show a strong correlation between layers and reference value (Figure 8-3, Figure 8-4, Figure 8-5), with a R² higher than 0.8. The figures are fairly consistent across all reference years, the accuracies and correlations seem slightly higher for the EU27 area when compared to full EEA38.

![Four scatter plots showing accuracy assessment of the Copernicus Land Monitoring Service High Resolution Layer Tree Cover Density (TCD) product across the EU-27 for reference years 2018, 2021, 2022, and 2024. Each plot displays TCD Product Value on the X-axis (0% to 100%) against TCD Reference Value on the Y-axis (0% to 100%). Green circular markers represent individual sample points, with a 1:1 diagonal dashed trend line and regression statistics displayed in each panel: - TCD 2018 - EU27: regression equation \$y = 1.1346x + 4.3481\$, coefficient of determination \$R^2 = 0.9042\$ - TCD 2021 - EU27: regression equation \$y = 1.1232x + 4.5339\$, coefficient of determination \$R^2 = 0.8543\$ - TCD 2022 - EU27: regression equation \$y = 1.1269x + 4.6818\$, coefficient of determination \$R^2 = 0.8739\$ - TCD 2024 - EU27: regression equation \$y = 1.14x + 3.223\$, coefficient of determination \$R^2 = 0.8611\$ Across all four years, the scatter plots show dense clustering along the diagonal and horizontal accumulation lines at 0% and 100% reference and product values, indicating strong overall correlation between the High Resolution Layer Tree Cover Density product values and reference data, with \$R^2\$ values consistently exceeding 0.85.](High_Resolution_Layer_Tree_Cover_and_Forests_2018-present_PUM_v2-media/img-45e00e85f2e4ca4212b670038e33d2b6.jpeg)

Figure 8-3: HRL TCD 2018, 2021, 2022 and 2024 scatterplots and correlations at EU27 level

![Four-panel scatter plot grid comparing Tree Cover Density (TCD) product values against TCD reference values for the EEA38 region and the United Kingdom. Panel 1 (top-left): TCD 2018 - EEA38. X-axis: TCD2018 Product Value (0–100 percentage scale). Y-axis: TCD2018 Reference Value (0–100 percentage scale). Regression equation: \$y = 1.1395x + 4.8931\$, coefficient of determination: \$R^2 = 0.8778\$. Panel 2 (top-right): TCD 2021 - EEA38. X-axis: TCD2021 Product Value (0–100 percentage scale). Y-axis: TCD2021 Reference Value (0–100 percentage scale). Regression equation: \$y = 1.1335x + 5.3527\$, coefficient of determination: \$R^2 = 0.8213\$. Panel 3 (bottom-left): TCD 2022 - EEA38. X-axis: TCD2022 Product Value (0–100 percentage scale). Y-axis: TCD2022 Reference Value (0–100 percentage scale). Regression equation: \$y = 1.1361x + 3.8718\$, coefficient of determination: \$R^2 = 0.8798\$. Panel 4 (bottom-right): TCD2024 - EEA38+UK. X-axis: TCD2024 Product Value (0–100 percentage scale). Y-axis: TCD2024 Reference Value (0–100 percentage scale). Regression equation: \$y = 1.1299x + 3.587\$, coefficient of determination: \$R^2 = 0.8104\$. Each panel contains a diagonal dashed 1:1 reference line and green scatter points representing pixel-level comparisons. The fit equations and \$R^2\$ values indicate strong positive correlation between the Copernicus High Resolution Layer Tree Cover Density product values and the independent reference datasets, with \$R^2\$ ranging from 0.8104 to 0.8798 across the four monitoring periods.](High_Resolution_Layer_Tree_Cover_and_Forests_2018-present_PUM_v2-media/img-51f72c9b82575c81422efd4462263adf.jpeg)

Figure 8-4: HRL TCD 2018, 2021, 2022 and 2024 scatterplots and correlations at EEA38 level

![Three scatter plots comparing Copernicus Land Monitoring Service Tree Cover Density (TCD) product values against reference values for the United Kingdom (UK) across three reference years: 2018, 2021, and 2022. Each chart is a scatter plot with green circular markers representing sample points. - X-axis: TCD Product Value (percentage density from 0 to 100). - Y-axis: TCD Reference Value (percentage density from 0 to 100). Each plot includes a dashed trend line with a linear regression equation and coefficient of determination (\$R^2\$): 1. TCD2018 - UK: Trend line equation \$y = 1.1069x + 1.2244\$, with \$R^2 = 0.9067\$. 2. TCD2021 - UK: Trend line equation \$y = 1.0746x + 1.6265\$, with \$R^2 = 0.8268\$. 3. TCD2022 - UK: Trend line equation \$y = 1.1345x + 2.1853\$, with \$R^2 = 0.8139\$. The data series show strong positive correlation between the classified TCD product values and the validation reference data across all three years, with \$R^2\$ values ranging from 0.8139 to 0.9067. The highest agreement occurs in the 2018 product (\$R^2 = 0.9067\$). High clustering of points is visible at the extreme ends (0% and 100% density).](High_Resolution_Layer_Tree_Cover_and_Forests_2018-present_PUM_v2-media/img-99393e52f9b96ea7dfafc0bfae49a34c.jpeg)

Figure 8-5: HRL TCD 2018, 2021, 2022 scatterplots and correlations for UK

Table 8-3: HRL TCD validation results at EU27 level

|  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|
| **TCD 2018 - EU27 Weighted** |  | **Reference** |  | **Total** | **User acc.** | **CI95%** |
|  |  | TCD \<30% | TCD ≥30% |  |  |  |
| **Product** | **TCD \<30%** | 3632.966 | 48.047 | 3681.012 | 98.69% | 0.19% |
|  | **TCD ≥30%** | 122.137 | 2907.069 | 3029.206 | 95.97% | 0.33% |
|  | **Total** | 3755.103 | 2955.116 | 6710.218 |  |  |
|  | **Prod. Acc.** | 96.75% | 98.37% |  |  |  |
|  | **CI 95%** | 0.30% | 0.21% |  |  |  |

|  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|
| **TCD 2021 - EU27 Weighted** |  | **Reference** |  | **Total** | **User acc.** | **CI95%** |
|  |  | TCD \<30% | TCD ≥30% |  |  |  |
| **Product** | **TCD \<30%** | 3648.468 | 60.333 | 3708.800 | 98.37% | 0.21% |
|  | **TCD ≥30%** | 133.621 | 2867.798 | 3001.418 | 95.55% | 0.34% |
|  | **Total** | 3782.088 | 2928.130 | 6710.218 |  |  |
|  | **Prod. Acc.** | 96.47% | 97.94% |  |  |  |
|  | **CI 95%** | 0.31% | 0.24% |  |  |  |

|  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|
| **TCD 2022 - EU27 Weighted** |  | **Reference** |  | **Total** | **User acc.** | **CI95%** |
|  |  | TCD \<30% | TCD ≥30% |  |  |  |
| **Product** | **TCD \<30%** | 4369.710 | 132.183 | 4501.893 | 97.06% | 0.28% |
|  | **TCD ≥30%** | 154.245 | 2845.181 | 2999.427 | 94.86% | 0.37% |
|  | **Total** | 4523.956 | 2977.364 | 7501.320 |  |  |
|  | **Prod. Acc.** | 96.59% | 95.56% |  |  |  |
|  | **CI 95%** | 0.30% | 0.34% |  |  |  |

|  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|
| **TCD 2024 - EU27 Weighted** |  | **Reference** |  | **Total** | **User acc.** | **CI95%** |
|  |  | TCD \<30% | TCD ≥30% |  |  |  |
| **Product** | **TCD \<30%** | 4312.825 | 94.899 | 4407.724 | 97.85% | 0.24% |
|  | **TCD ≥30%** | 105.124 | 2900.783 | 3005.908 | 96.50% | 0.31% |
|  | **Total** | 4417.949 | 2995.682 | 7413.631 |  |  |
|  | **Prod. Acc.** | 97.62% | 96.83% |  |  |  |
|  | **CI 95%** | 0.25% | 0.29% |  |  |  |

Table 8-4: HRL TCD validation results at EEA38 Level

|  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|
| **TCD 2018 - EEA38 Weighted** |  | **Reference** |  | **Total** | **User acc.** | **CI95%** |
|  |  | TCD \<30% | TCD ≥30% |  |  |  |
| **Product** | **TCD \<30%** | 5879.209 | 180.076 | 6059.285 | 97.03% | 0.28% |
|  | **TCD ≥30%** | 147.293 | 3563.293 | 3710.586 | 96.03% | 0.33% |
|  | **Total** | 6026.502 | 3743.369 | 9769.870 |  |  |
|  | **Prod. Acc.** | 97.56% | 95.19% |  |  |  |
|  | **CI 95%** | 0.26% | 0.36% |  |  |  |

|  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|
| **TCD 2021 - EEA38 Weighted** |  | **Reference** |  | **Total** | **User acc.** | **CI95%** |
|  |  | TCD \<30% | TCD ≥30% |  |  |  |
| **Product** | **TCD \<30%** | 5897.438 | 194.569 | 6092.006 | 96.81% | 0.29% |
|  | **TCD ≥30%** | 152.818 | 3525.046 | 3677.864 | 95.84% | 0.33% |
|  | **Total** | 6050.256 | 3719.614 | 9769.870 |  |  |
|  | **Prod. Acc.** | 97.47% | 94.77% |  |  |  |
|  | **CI 95%** | 0.26% | 0.37% |  |  |  |

|  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|
| **TCD 2022 - EEA38 Weighted** |  | **Reference** |  | **Total** | **User acc.** | **CI95%** |
|  |  | TCD \<30% | TCD ≥30% |  |  |  |
| **Product** | **TCD \<30%** | 5989.833 | 225.207 | 6215.040 | 96.38% | 0.31% |
|  | **TCD ≥30%** | 155.430 | 3640.400 | 3795.830 | 95.91% | 0.33% |
|  | **Total** | 6145.263 | 3865.607 | 10010.870 |  |  |
|  | **Prod. Acc.** | 97.47% | 94.17% |  |  |  |
|  | **CI 95%** | 0.26% | 0.39% |  |  |  |

|  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|
| **TCD 2024 - EEA38+UK Weighted** |  | **Reference** |  | **Total** | **User acc.** | **CI95%** |
|  |  | TCD \<30% | TCD ≥30% |  |  |  |
| **Product** | **TCD \<30%** | 6612.851 | 134.961 | 6747.812 | 98.00% | 0.23% |
|  | **TCD ≥30%** | 150.910 | 3746.042 | 3896.953 | 96.13% | 0.32% |
|  | **Total** | 6763.761 | 3881.003 | 10644.765 |  |  |
|  | **Prod. Acc.** | 97.77% | 96.52% |  |  |  |
|  | **CI 95%** | 0.25% | 0.31% |  |  |  |

Table 8-5: HRL TCD validation results for UK

|  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|
| **TCD 2018 - UK** |  | **Reference** |  | **Total** | **User acc.** | **CI95%** |
|  |  | TCD \<30% | TCD ≥30% |  |  |  |
| **Product** | **TCD \<30%** | 391.311 | 0.113 | 391.424 | 99.97% | 0.03% |
|  | **TCD ≥30%** | 4.178 | 82.665 | 86.844 | 95.19% | 0.36% |
|  | **Total** | 395.490 | 82.779 | 478.268 |  |  |
|  | **Prod. Acc.** | 98.94% | 99.86% |  |  |  |
|  | **CI 95%** | 0.17% | 0.06% |  |  |  |

|  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|
| **TCD 2021 - UK** |  | **Reference** |  | **Total** | **User acc.** | **CI95%** |
|  |  | TCD \<30% | TCD ≥30% |  |  |  |
| **Product** | **TCD \<30%** | 393.477 | 0.236 | 393.712 | 99.94% | 0.04% |
|  | **TCD ≥30%** | 5.360 | 79.196 | 84.556 | 93.66% | 0.41% |
|  | **Total** | 398.837 | 79.431 | 478.268 |  |  |
|  | **Prod. Acc.** | 98.66% | 99.70% |  |  |  |
|  | **CI 95%** | 0.19% | 0.09% |  |  |  |

|  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|
| **TCD 2022 - UK** |  | **Reference** |  | **Total** | **User acc.** | **CI95%** |
|  |  | TCD \<30% | TCD ≥30% |  |  |  |
| **Product** | **TCD \<30%** | 393.502 | 0.489 | 393.991 | 99.88% | 0.06% |
|  | **TCD ≥30%** | 5.287 | 78.991 | 84.277 | 93.73% | 0.41% |
|  | **Total** | 398.789 | 79.479 | 478.268 |  |  |
|  | **Prod. Acc.** | 98.67% | 99.39% |  |  |  |
|  | **CI 95%** | 0.19% | 0.13% |  |  |  |

### 8.5.2 Dominant Leaf Type

In the confusion matrices below, the rows refer to the product classes and the columns to the reference classes. For the reference years 2018, 2021, 2022 and 2024, the Dominant Leaf Type (DLT) layers prove to accurately depict the tree coverage over the EU27 and EEA38 countries and their discrimination between broadleaved trees or coniferous trees. The thematic accuracies systematically reach the 90% target (considering the margin error depicted by the confidence interval) with the exception of the User’s accuracy for broadleaved class at EEA38 level in 2018 and 2021 (, which is still above 88%). Confusions matrices for the coverage of the EU27, EEA38 and UK are presented in Table 8-6, Table 8-7 and Table 8-8. The higher commission errors for the broadleaved class are dominated by two factors:

- At the borders of tree cover canopies to other vegetations types the DLT tends to overestimate the extent of the tree cover. This is closely related to the spatial uncertainties of the input data (see 7.4).
- The mixed spectral signal at such borders typically resembles broadleaved rather than coniferous trees.

An illustration of the issue is provided in Figure 8-6. While some of the commission errors have been reduced for the production of the reference years 2022 and 2023 the significantly better user’s accuracies for 2022 (Table 8-7) might be partially caused by the response design focusing on a plausibility analysis only (section 8.3).

![Three-part multi-scale panel (a, b, c) illustrating spatial data processing for linear and woody features within the Copernicus Land Monitoring Service (CLMS). Panel (a) shows a binary or classified raster map in green and white representing extracted linear woody features or hedgerows, with a scale bar spanning 0 m to 300 m (divisions at 100 m, 200 m, 300 m). Panel (b) shows a high-resolution satellite image of the corresponding agricultural landscape with field boundaries and hedgerows, marked with a black bounding box linking to panel (c), and a matching scale bar of 0 m to 300 m. Panel (c) provides a detailed close-up of the framed intersection area overlaid with a fine grid matrix and yellow circular sample points distributed along the linear features and grid cells, with its own scale bar of 0 m to 40 m (divisions at 10 m, 20 m, 30 m, 40 m).](High_Resolution_Layer_Tree_Cover_and_Forests_2018-present_PUM_v2-media/img-749de57187f839705ee3ad9ad0a6c878.jpeg)

Figure 8-6: Illustration of typical broadleaved tree cover commissions errors in the DLT for an area Terceira island, Portugal. Shown are a) the DLT 2022 b) an overlay of the DLT 2022 on top of the VHR IMAGE 2021 and c) a zoom of the latter and the pixels with commission errors marked in yellow.

Table 8-6: DLT validation results at EU27 level

|  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|
| **DLT 2018 - EU27 Weighted** |  | **Reference** |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | No trees | Broadleaved | Coniferous |  |  |  |
| **Product** | **No trees** | 3985.259 | 39.052 | 10.000 | 4034.312 | 98.78% | 0.18% |
|  | **Broadleaved** | 114.051 | 1188.796 | 17.029 | 1319.876 | 90.07% | 0.50% |
|  | **Coniferous** | 39.046 | 6.007 | 1307.978 | 1353.031 | 96.67% | 0.30% |
|  | **Total** | 4138.356 | 1233.856 | 1335.007 | 6707.218 |  |  |
|  | **Prod. Acc.** | 96.30% | 96.35% | 97.98% |  |  |  |
|  | **CI 95%** | 0.32% | 0.31% | 0.24% |  |  |  |

|  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|
| **DLT 2021 - EU27 Weighted** |  | **Reference** |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | No trees | Broadleaved | Coniferous |  |  |  |
| **Product** | **No trees** | 4016.994 | 49.142 | 11.239 | 4077.376 | 98.52% | 0.20% |
|  | **Broadleaved** | 110.046 | 1180.800 | 18.000 | 1308.846 | 90.22% | 0.50% |
|  | **Coniferous** | 47.179 | 3.009 | 1270.809 | 1320.997 | 96.20% | 0.32% |
|  | **Total** | 4174.219 | 1232.952 | 1300.048 | 6707.218 |  |  |
|  | **Prod. Acc.** | 96.23% | 95.77% | 97.75% |  |  |  |
|  | **CI 95%** | 0.32% | 0.34% | 0.25% |  |  |  |

|  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|
| **DLT 2022 - EU27 Weighted** |  | **Reference** |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | No trees | Broadleaved | Coniferous |  |  |  |
| **Product** | **No trees** | 4039.374 | 38.070 | 16.022 | 4093.466 | 98.68% | 0.19% |
|  | **Broadleaved** | 54.017 | 1215.836 | 37.007 | 1306.860 | 93.03% | 0.43% |
|  | **Coniferous** | 18.017 | 10.002 | 1279.974 | 1307.994 | 97.86% | 0.24% |
|  | **Total** | 4111.409 | 1263.908 | 1333.003 | 6708.320 |  |  |
|  | **Prod. Acc.** | 98.25% | 96.20% | 96.02% |  |  |  |
|  | **CI 95%** | 0.22% | 0.32% | 0.33% |  |  |  |

|  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|
| **DLT 2024 - EU27 Weighted** |  | **Reference** |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | No trees | Broadleaved | Coniferous |  |  |  |
| **Product** | **No trees** | 4005.804 | 52.302 | 15.231 | 4073.337 | 98.34% | 0.21% |
|  | **Broadleaved** | 98.500 | 1185.796 | 16.000 | 1300.295 | 91.19% | 0.47% |
|  | **Coniferous** | 32.533 | 4.053 | 1260.412 | 1296.999 | 97.18% | 0.28% |
|  | **Total** | 4136.837 | 1242.151 | 1291.644 | 6670.631 |  |  |
|  | **Prod. Acc.** | 96.83% | 95.46% | 97.58% |  |  |  |
|  | **CI 95%** | 0.29% | 0.35% | 0.26% |  |  |  |

Table 8-7: DLT validation results at EEA38 Level

|  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|
| **DLT 2018 - EEA38 Weighted** |  | **Reference** |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | No trees | Broadleaved | Coniferous |  |  |  |
| **Product** | **No trees** | 5364.541 | 76.064 | 35.020 | 5475.624 | 97.97% | 0.24% |
|  | **Broadleaved** | 137.098 | 1458.973 | 48.085 | 1644.156 | 88.74% | 0.53% |
|  | **Coniferous** | 53.178 | 13.025 | 1555.887 | 1622.090 | 95.92% | 0.33% |
|  | **Total** | 5554.817 | 1548.061 | 1638.992 | 8741.870 |  |  |
|  | **Prod. Acc.** | 96.57% | 94.25% | 94.93% |  |  |  |
|  | **CI 95%** | 0.30% | 0.39% | 0.37% |  |  |  |

|  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|
| **DLT 2021 - EEA38 Weighted** |  | **Reference** |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | No trees | Broadleaved | Coniferous |  |  |  |
| **Product** | **No trees** | 5398.229 | 90.204 | 37.395 | 5525.827 | 97.69% | 0.25% |
|  | **Broadleaved** | 123.086 | 1463.861 | 45.015 | 1631.961 | 89.70% | 0.51% |
|  | **Coniferous** | 50.232 | 10.012 | 1524.838 | 1585.082 | 96.20% | 0.32% |
|  | **Total** | 5571.546 | 1564.077 | 1607.247 | 8742.870 |  |  |
|  | **Prod. Acc.** | 96.89% | 93.59% | 94.87% |  |  |  |
|  | **CI 95%** | 0.29% | 0.41% | 0.37% |  |  |  |

|  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|
| **DLT 2022 - EEA38 Weighted** |  | **Reference** |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | No trees | Broadleaved | Coniferous |  |  |  |
| **Product** | **No trees** | 5475.738 | 66.075 | 28.017 | 5569.830 | 98.31% | 0.22% |
|  | **Broadleaved** | 55.076 | 1688.878 | 11.007 | 1754.961 | 96.23% | 0.32% |
|  | **Coniferous** | 17.050 | 4.000 | 1544.015 | 1565.064 | 98.66% | 0.19% |
|  | **Total** | 5547.864 | 1758.953 | 1583.039 | 8889.856 |  |  |
|  | **Prod. Acc.** | 98.70% | 96.02% | 97.53% |  |  |  |
|  | **CI 95%** | 0.19% | 0.33% | 0.26% |  |  |  |

|  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|
| **DLT 2024 - EEA38+UK Weighted** |  | **Reference** |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | No trees | Broadleaved | Coniferous |  |  |  |
| **Product** | **No trees** | 6055.782 | 74.365 | 21.294 | 6151.440 | 98.44% | 0.21% |
|  | **Broadleaved** | 123.986 | 1648.054 | 16.014 | 1788.054 | 92.17% | 0.45% |
|  | **Coniferous** | 46.785 | 5.075 | 1526.411 | 1578.271 | 96.71% | 0.30% |
|  | **Total** | 6226.553 | 1727.494 | 1563.718 | 9517.765 |  |  |
|  | **Prod. Acc.** | 97.26% | 95.40% | 97.61% |  |  |  |
|  | **CI 95%** | 0.27% | 0.35% | 0.26% |  |  |  |

Table 8-8: DLT validation results for UK

|  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|
| **DLT 2018 – UK Weighted** |  | **Reference** |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | No trees | Broadleaved | Coniferous |  |  |  |
| **Product** | **No trees** | 412.982 | 1.028 | 0.099 | 414.109 | 99.73% | 0.09% |
|  | **Broadleaved** | 3.065 | 33.507 | 0.125 | 36.698 | 91.31% | 0.47% |
|  | **Coniferous** | 0.028 |  | 27.433 | 27.461 | 99.90% | 0.05% |
|  | **Total** | 416.076 | 34.536 | 27.657 | 478.268 |  |  |
|  | **Prod. Acc.** | 99.26% | 97.02% | 99.19% |  |  |  |
|  | **CI 95%** | 0.14% | 0.28% | 0.15% |  |  |  |

|  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|
| **DLT 2021 – UK Weighted** |  | **Reference** |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | No trees | Broadleaved | Coniferous |  |  |  |
| **Product** | **No trees** | 415.148 | 1.079 | 0.179 | 416.407 | 99.70% | 0.09% |
|  | **Broadleaved** | 3.102 | 33.485 | 0.111 | 36.698 | 91.25% | 0.47% |
|  | **Coniferous** | 1.293 |  | 23.871 | 25.164 | 94.86% | 0.37% |
|  | **Total** | 419.543 | 34.564 | 24.161 | 478.268 |  |  |
|  | **Prod. Acc.** | 98.95% | 96.88% | 98.80% |  |  |  |
|  | **CI 95%** | 0.17% | 0.29% | 0.18% |  |  |  |

|  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|
| **DLT 2022 – UK Weighted** |  | **Reference** |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | No trees | Broadleaved | Coniferous |  |  |  |
| **Product** | **No trees** | 415.379 | 1.065 | 0.483 | 416.927 | 99.63% | 0.10% |
|  | **Broadleaved** | 3.065 | 33.507 | 0.088 | 36.661 | 91.40% | 0.47% |
|  | **Coniferous** | 1.097 |  | 23.584 | 24.681 | 95.56% | 0.34% |
|  | **Total** | 419.541 | 34.573 | 24.155 | 478.268 |  |  |
|  | **Prod. Acc.** | 99.01% | 96.92% | 97.64% |  |  |  |
|  | **CI 95%** | 0.17% | 0.29% | 0.25% |  |  |  |

### 8.5.3 Change layers

The verification of the Tree Cover Presence Change (TCPC) and Dominant Leaf Type Change (DLTC) 2018-2021 products suggests excellent User’s accuracies with nearly no false positives. The Producer’s accuracies for Tree Cover Losses are somewhat lower but still between 83% and 87%. The Producer’s accuracies of Tree Cover Gains of this period are evaluated somewhat lower with potential omissions of more than 50%. This appears plausible considering the generally subtler signals from gradual gains over time spans of three years. On the other hand, considering the general difficulty to sample for change omissions this result should be interpreted with caution:

Additional sampling (see section 8.2) was performed in the frame of change layers thematic assessment and the weighting factor linked to it have a significant impact on accuracy figures. While the additional sampling allows to get further samples within change area, the weighting factor mandatory to counterbalance the sampling effort between commission strata (i.e. change areas as labelled by the layer) and omission strata (i.e. stable areas as labelled by the layer). Due to the limited areas concerned by change, the weighting factor give an insignificant weight to additional samples within the change areas. An error linked with a sample belonging to the omission strata (weight factor = 1) impacts the accuracy figures differently than an error linked with a sample belonging to the commission strata (weight factor around 0.002). Weighted and unweighted confusion matrices are presented in Table 8-9, Table 8-10, Table 8-11, Table 8-12 and Table 8-13 to allow a better understanding of the results. While the weighted results present statistically corrected figures, it is currently not obvious whether they actually reflect the layer’s quality. For example, at EEA38 level, the “New coniferous” class of the DLTC layer 2018-2021 presents a producer accuracy of only 22%, whereas only 4 samples out of 51 indicate an omission of gains in coniferous tree cover. It is therefore important to also consider the unweighted matrices which provide a complementary overview of the quality. This applies also to the change layers 2021-2024, which in general show significantly improved results. The User’s accuracies of the “Loss Broadleaved” class of the DLTC are the only metric below the 90% target on EU27 (82%) and EEA38 (84%) level. For UK similar results are observed in the DLTC where User’s accuracies of rare classes are slightly below the 90% target, ranging from 84% to 87%.

These results show the challenges in the assessment of rare classes and change classes in particular. The applied stratification, which is mandatory to capture (rare) change events, impacts sampling balance and weighting factors. Therefore, samples can have different impacts on the accuracy figures depending on the strata they belong to. When comparing HRL Tree Cover & Forests change products 1821 and 2124, the raw number of identified errors within the verification database is more or less stable, but thematic accuracies strongly differ. This is due to “error” samples belonging to a stratum with a lesser weighting factor in the 2021-2024 period.

Table 8-9: HRL Tree Cover & Forests Change layers validation results at EU27 Level part 1

|  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|
| **TCPC1821 - EU27 - Weighted** |  | **Reference** |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | Stable | Gain | Loss |  |  |  |
| **Product** | **Stable** | 6665.2 | 4.0 | 5.0 | 6674.2 | 99.9% | 0.08% |
|  | **Gain** | 0.1 | 3.0 |  | 3.0 | 98.3% | 0.80% |
|  | **Loss** | 1.0 | 0.0 | 31.9 | 32.9 | 96.9% | 1.08% |
|  | **Total** | 6666.3 | 7.0 | 36.9 | 6710.2 |  |  |
|  | **Prod. Acc.** | 100.0% | 42.5% | 86.5% |  |  |  |
|  | **CI95%** | 0.03% | 3.06% | 2.12% |  |  |  |

|  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|
| **TCPC1821 - EU27 - Unweighted** |  | **Reference** |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | Stable | Gain | Loss |  |  |  |
| **Product** | **Stable** | 8143 | 5 | 5 | 8153 | 99.9% | 0.07% |
|  | **Gain** | 7 | 150 |  | 157 | 95.5% | 1.28% |
|  | **Loss** | 4 | 2 | 1388 | 1394 | 99.6% | 0.41% |
|  | **Total** | 8154 | 157 | 1393 | 9704 |  |  |
|  | **Prod. Acc.** | 99.9% | 95.5% | 99.6% |  |  |  |
|  | **CI95%** | 0.08% | 1.28% | 0.37% |  |  |  |

|  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|
| **TCPC2124 - EU27 - Weighted** |  | **Reference** |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | Stable | Gain | Loss |  |  |  |
| **Product** | **Stable** | 6615.4 |  | 0.0 | 6615.4 | 100.0% | 0.00% |
|  | **Gain** | 0.4 | 4.1 |  | 4.5 | 91.9% | 1.20% |
|  | **Loss** | 0.2 | 0.0 | 53.5 | 53.7 | 99.7% | 0.25% |
|  | **Total** | 6615.9 | 4.1 | 53.6 | 6673.6 |  |  |
|  | **Prod. Acc.** | 100.0% | 99.5% | 99.9% |  |  |  |
|  | **CI95%** | 0.02% | 0.32% | 0.11% |  |  |  |

|  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|
| **TCPC2124 - EU27 - Unweighted** |  | **Reference** |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | Stable | Gain | Loss |  |  |  |
| **Product** | **Stable** | 11024 |  | 5 | 11029 | 100.0% | 0.04% |
|  | **Gain** | 16 | 186 |  | 202 | 92.1% | 1.18% |
|  | **Loss** | 7 | 1 | 1409 | 1417 | 99.4% | 0.33% |
|  | **Total** | 11047 | 187 | 1414 | 12648 |  |  |
|  | **Prod. Acc.** | 99.8% | 99.5% | 99.6% |  |  |  |
|  | **CI95%** | 0.09% | 0.32% | 0.26% |  |  |  |

Table 8-10: HRL Tree Cover & Forests Change layers validation results at EU27 Level part 2

|  |  |  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|----|----|
| **DLTC1821 - EU27 - Weighted** |  | **Reference** |  |  |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | Stable | New Broad. | New Conif. | Loss Broad. | Loss Conif. |  |  |  |
| **Product** | **Stable** | 6663.2 | 3.0 | 1.0 | 1.0 | 4.0 | 6672.2 | 99.9% | 0.08% |
|  | **New Broad.** | 0.1 | 2.7 | 0.0 |  |  | 2.7 | 97.3% | 1.00% |
|  | **New Conif.** |  | 0.0 | 0.3 |  |  | 0.3 | 96.1% | 1.21% |
|  | **Loss Broad.** | 0.0 | 0.0 |  | 5.7 | 1.1 | 6.9 | 83.7% | 2.29% |
|  | **Loss Conif.** | 1.0 | 0.0 |  | 0.1 | 25.0 | 26.1 | 95.8% | 1.15% |
|  | **Total** | 6664.3 | 5.7 | 1.3 | 6.8 | 30.1 | 6708.2 |  |  |
|  | **Prod. Acc.** | 100.0% | 46.7% | 21.7% | 84.0% | 83.1% |  |  |  |
|  | **CI95%** | 0.03% | 3.09% | 2.56% | 2.27% | 2.32% |  |  |  |

|  |  |  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|----|----|
| **DLTC1821 - EU27 - Unweighted** |  | **Reference** |  |  |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | Stable | New Broad. | New Conif. | Loss Broad. | Loss Conif. |  |  |  |
| **Product** | **Stable** | 8141 | 4 | 1 | 1 | 4 | 8151 | 99.9% | 0.07% |
|  | **New Broad.** | 7 | 100 | 3 |  |  | 110 | 90.9% | 1.78% |
|  | **New Conif.** |  | 3 | 44 |  |  | 47 | 93.6% | 1.52% |
|  | **Loss Broad.** | 3 | 1 |  | 244 | 13.0 | 261 | 93.5% | 1.53% |
|  | **Loss Conif.** | 1 | 1 |  | 13 | 1118 | 1133 | 98.7% | 0.71% |
|  | **Total** | 8152 | 109 | 48 | 258 | 1135 | 9702 |  |  |
|  | **Prod. Acc.** | 99.9% | 91.7% | 91.7% | 94.6% | 98.5% |  |  |  |
|  | **CI95%** | 0.08% | 1.71% | 1.71% | 1.40% | 0.75% |  |  |  |

|  |  |  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|----|----|
| **DLTC2124 - EU27 - Weighted** |  | **Reference** |  |  |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | Stable | New Broad. | New Conif. | Loss Broad. | Loss Conif. |  |  |  |
| **Product** | **Stable** | 6615.4 |  |  | 0.0 | 0.0 | 6615.4 | 100.0% | 0.00% |
|  | **New Broad.** | 0.3 | 2.7 | 0.0 |  |  | 3.0 | 90.2% | 1.30% |
|  | **New Conif.** | 0.1 | 0.1 | 1.3 |  |  | 1.5 | 89.2% | 1.36% |
|  | **Loss Broad.** | 0.1 |  |  | 10.5 | 2.1 | 12.7 | 82.1% | 1.68% |
|  | **Loss Conif.** | 0.0 | 0.0 |  | 0.8 | 40.1 | 41.0 | 97.9% | 0.63% |
|  | **Total** | 6615.9 | 2.8 | 1.3 | 11.3 | 42.3 | 6673.6 |  |  |
|  | **Prod. Acc.** | 100.0% | 96.8% | 98.3% | 92.7% | 94.9% |  |  |  |
|  | **CI95%** | 0.02% | 0.78% | 0.57% | 1.14% | 0.97% |  |  |  |

|  |  |  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|----|----|
| **DLTC2124 - EU27 - Unweighted** |  | **Reference** |  |  |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | Stable | New Broad. | New Conif. | Loss Broad. | Loss Conif. |  |  |  |
| **Product** | **Stable** | 11024 |  |  | 1 | 4 | 11029 | 100.0% | 0.04% |
|  | **New Broad.** | 12 | 124 | 1 |  |  | 137 | 90.5% | 1.28% |
|  | **New Conif.** | 4 | 3 | 58 |  |  | 65 | 89.2% | 1.36% |
|  | **Loss Broad.** | 6 |  |  | 374 | 8 | 388 | 96.4% | 0.82% |
|  | **Loss Conif.** | 1 | 1 |  | 36 | 991 | 1029 | 96.3% | 0.83% |
|  | **Total** | 11047 | 128 | 59 | 411 | 1003 | 12648 |  |  |
|  | **Prod. Acc.** | 99.8% | 96.9% | 98.3% | 91.0% | 98.8% |  |  |  |
|  | **CI95%** | 0.09% | 0.76% | 0.57% | 1.25% | 0.48% |  |  |  |

Table 8-11: HRL Tree Cover & Forests Change layers validation results at EEA38 level part 1

|  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|
| **TCPC1821 - EEA38 - Weighted** |  | **Reference** |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | Stable | Gain | Loss |  |  |  |
| **Product** | **Stable** | 9713.4 | 5.0 | 7.0 | 9725.4 | 99.9% | 0.06% |
|  | **Gain** | 0.1 | 4.1 |  | 4.1 | 98.6% | 0.20% |
|  | **Loss** | 1.0 | 0.0 | 39.3 | 40.3 | 97.4% | 0.28% |
|  | **Total** | 9714.5 | 9.1 | 46.3 | 9769.9 |  |  |
|  | **Prod. Acc.** | 100.0% | 44.8% | 84.9% |  |  |  |
|  | **CI95%** | 0.02% | 0.86% | 0.62% |  |  |  |

|  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|
| **TCPC1821 - EEA38 - Unweighted** |  | **Reference** |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | Stable | Gain | Loss |  |  |  |
| **Product** | **Stable** | 11674.0 | 6.0 | 7.0 | 11687.0 | 99.9% | 0.06% |
|  | **Gain** | 9.0 | 186.0 |  | 195.0 | 95.4% | 0.36% |
|  | **Loss** | 9.0 | 2.0 | 1849.0 | 1860.0 | 99.4% | 0.13% |
|  | **Total** | 11692.0 | 194.0 | 1856.0 | 13742.0 |  |  |
|  | **Prod. Acc.** | 99.8% | 95.9% | 99.6% |  |  |  |
|  | **CI95%** | 0.07% | 0.35% | 0.11% |  |  |  |

|  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|
| **TCPC2124 - EEA38+UK - Weighted** |  | **Reference** |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | Stable | Gain | Loss |  |  |  |
| **Product** | **Stable** | 9551.8 |  | 0.1 | 9551.9 | 100.0% | 0.00% |
|  | **Gain** | 0.6 | 7.8 | 0.0 | 8.4 | 92.9% | 1.12% |
|  | **Loss** | 0.2 | 0.0 | 63.4 | 63.5 | 99.7% | 0.23% |
|  | **Total** | 9552.5 | 7.8 | 63.4 | 9623.8 |  |  |
|  | **Prod. Acc.** | 100.0% | 99.7% | 99.9% |  |  |  |
|  | **CI95%** | 0.02% | 0.24% | 0.15% |  |  |  |

|  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|
| **TCPC2124 - EEA38+UK - Unweighted** |  | **Reference** |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | Stable | Gain | Loss |  |  |  |
| **Product** | **Stable** | 15666 |  | 6 | 15672 | 100.0% | 0.04% |
|  | **Gain** | 25 | 290 | 1 | 316 | 91.8% | 1.20% |
|  | **Loss** | 7 | 1 | 1713 | 1721 | 99.5% | 0.30% |
|  | **Total** | 15698 | 291 | 1720 | 17709 |  |  |
|  | **Prod. Acc.** | 99.8% | 99.7% | 99.6% |  |  |  |
|  | **CI95%** | 0.09% | 0.26% | 0.28% |  |  |  |

Table 8-12: HRL Tree Cover & Forests Change layers validation results at EEA38 level part 2

|  |  |  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|----|----|
| **DLTC1821 - EEA38 - Weighted** |  | **Reference** |  |  |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | Stable | New Broad. | New Conif. | Loss Broad. | Loss Conif. |  |  |  |
| **Product** | **Stable** | 8695.4 | 3.0 | 1.0 | 1.0 | 4.0 | 8704.4 | 99.9% | 0.06% |
|  | **New Broad.** | 0.1 | 3.7 | 0.0 |  |  | 3.8 | 98.0% | 0.24% |
|  | **New Conif.** | 0.0 | 0.0 | 0.3 |  |  | 0.3 | 95.3% | 0.37% |
|  | **Loss Broad.** | 0.0 | 0.0 |  | 8.0 | 1.1 | 9.1 | 87.4% | 0.58% |
|  | **Loss Conif.** | 1.0 | 0.0 |  | 0.1 | 30.1 | 31.2 | 96.5% | 0.32% |
|  | **Total** | 8696.5 | 6.8 | 1.3 | 9.1 | 35.2 | 8748.9 |  |  |
|  | **Prod. Acc.** | 100% | 55.3% | 22.3% | 87.9% | 85.5% |  |  |  |
|  | **CI95%** | 0.02% | 0.86% | 0.72% | 0.57% | 0.61% |  |  |  |

|  |  |  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|----|----|
| **DLTC1821 - EEA38 - Unweighted** |  | **Reference** |  |  |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | Stable | New Broad. | New Conif. | Loss Broad. | Loss Conif. |  |  |  |
| **Product** | **Stable** | 10656 | 4 | 1 | 1 | 4 | 10666 | 99.9% | 0.05% |
|  | **New Broad.** | 8 | 133 | 3 |  |  | 144 | 92.4% | 0.46% |
|  | **New Conif.** | 1 | 3 | 47 |  |  | 51 | 92.2% | 0.47% |
|  | **Loss Broad.** | 8 | 1 |  | 328 | 21 | 358 | 91.6% | 0.48% |
|  | **Loss Conif.** | 1 | 1 |  | 13 | 1487 | 1502 | 99.0% | 0.17% |
|  | **Total** | 10674 | 142 | 51 | 342 | 1512 | 12721 |  |  |
|  | **Prod. Acc.** | 99.8% | 93.7% | 92.2% | 95.9% | 98.3% |  |  |  |
|  | **CI95%** | 0.07% | 0.42% | 0.47% | 0.34% | 0.22% |  |  |  |

|  |  |  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|----|----|
| **DLTC2124 - EEA38+UK - Weighted** |  | **Reference** |  |  |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | Stable | New Broad. | New Conif. | Loss Broad. | Loss Conif. |  |  |  |
| **Product** | **Stable** | 9551.8 |  |  | 0.0 | 0.0 | 9551.9 | 100.0% | 0.00% |
|  | **New Broad.** | 0.5 | 4.7 | 0.0 |  |  | 5.2 | 90.4% | 1.29% |
|  | **New Conif.** | 0.1 | 0.1 | 2.9 |  | 0.0 | 3.1 | 93.5% | 1.08% |
|  | **Loss Broad.** | 0.1 |  |  | 11.8 | 2.2 | 14.1 | 83.7% | 1.62% |
|  | **Loss Conif.** | 0.0 | 0.0 |  | 0.8 | 48.5 | 49.4 | 98.2% | 0.58% |
|  | **Total** | 9552.5 | 4.8 | 3.0 | 12.7 | 50.8 | 9623.8 |  |  |
|  | **Prod. Acc.** | 100.0% | 98.1% | 98.5% | 93.2% | 95.6% |  |  |  |
|  | **CI95%** | 0.02% | 0.60% | 0.54% | 1.10% | 0.89% |  |  |  |

|  |  |  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|----|----|
| **DLTC2124 - EEA38+UK - Unweighted** |  | **Reference** |  |  |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | Stable | New Broad. | New Conif. | Loss Broad. | Loss Conif. |  |  |  |
| **Product** | **Stable** | 15673 |  |  | 2 | 4 | 15679 | 100.0% | 0.04% |
|  | **New Broad.** | 20 | 166 | 2 |  |  | 188 | 88.3% | 1.41% |
|  | **New Conif.** | 5 | 3 | 119 |  | 1 | 128 | 93.0% | 1.12% |
|  | **Loss Broad.** | 6 |  |  | 433 | 9 | 448 | 96.7% | 0.79% |
|  | **Loss Conif.** | 1 | 1 |  | 37 | 1234 | 1273 | 96.9% | 0.76% |
|  | **Total** | 15705 | 170 | 121 | 472 | 1248 | 17716 |  |  |
|  | **Prod. Acc.** | 99.8% | 97.6% | 98.3% | 91.7% | 98.9% |  |  |  |
|  | **CI95%** | 0.09% | 0.66% | 0.56% | 1.21% | 0.46% |  |  |  |

Table 8-13: HRL Tree Cover & Forests Change layers validation results for UK

|  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|
| **TCPC1821 – UK - Weighted** |  | **Reference** |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | Stable | Gain | Loss |  |  |  |
| **Product** | **Stable** | 475.1 |  |  | 475.1 | 100.0% | 0.00% |
|  | **Gain** | 0.0 | 0.9 |  | 0.9 | 95.4% | 0.92% |
|  | **Loss** |  |  | 2.2 | 2.2 | 100.0% | 0.00% |
|  | **Total** | 475.2 | 0.9 | 2.2 | 478.3 |  |  |
|  | **Prod. Acc.** | 100.0% | 100.0% | 100.0% |  |  |  |
|  | **CI95%** | 0.02% | 0.00% | 0.00% |  |  |  |

|  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|
| **TCPC1821 - UK - Unweighted** |  | **Reference** |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | Stable | Gain | Loss |  |  |  |
| **Product** | **Stable** | 900 |  |  | 901 | 100.0% | 0.00% |
|  | **Gain** | 3 | 62 |  | 65 | 95.4% | 0.92% |
|  | **Loss** |  |  | 86 | 86 | 100.0% | 0.00% |
|  | **Total** | 904 | 62 | 86 | 1052 |  |  |
|  | **Prod. Acc.** | 99.7% | 100.0% | 100.0% |  |  |  |
|  | **CI95%** | 0.11% | 0.00% | 0.00% |  |  |  |

|  |  |  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|----|----|
| **DLTC1821 – UK - Weighted** |  | **Reference** |  |  |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | Stable | New Broad. | New Conif. | Loss Broad. | Loss Conif. |  |  |  |
| **Product** | **Stable** | 475.1 |  |  |  |  | 475.1 | 100.0% | 0.00% |
|  | **New Broad.** | 0.0 | 0.4 | 0.0 |  |  | 0.4 | 87.1% | 1.47% |
|  | **New Conif.** | 0.0 | 0.0 | 0.4 |  |  | 0.5 | 85.3% | 1.55% |
|  | **Loss Broad.** |  |  |  | 0.4 | 0.1 | 0.5 | 84.4% | 1.59% |
|  | **Loss Conif.** |  |  |  |  | 1.8 | 1.8 | 100.0% | 0.00% |
|  | **Total** | 475.2 | 0.4 | 0.5 | 0.4 | 1.8 | 478.3 |  |  |
|  | **Prod. Acc.** | 100.0% | 90.0% | 90.6% | 100.0% | 96.1% |  |  |  |
|  | **CI95%** | 0.02% | 1.31% | 1.28% | 0.00% | 0.85% |  |  |  |

|  |  |  |  |  |  |  |  |  |  |
|----|----|----|----|----|----|----|----|----|----|
| **DLTC1821 - UK - Unweighted** |  | **Reference** |  |  |  |  | **Total** | **User acc.** | **CI95%** |
|  |  | Stable | New Broad. | New Conif. | Loss Broad. | Loss Conif. |  |  |  |
| **Product** | **Stable** | 901 |  |  |  |  | 901 | 100.0% | 0.00% |
|  | **New Broad.** | 1 | 27 | 3 |  |  | 31 | 87.1% | 1.47% |
|  | **New Conif.** | 2 | 3 | 29 |  |  | 34 | 85.3% | 1.55% |
|  | **Loss Broad.** |  |  |  | 27 | 5 | 32 | 84.4% | 1.59% |
|  | **Loss Conif.** |  |  |  |  | 54 | 54 | 100.0% | 0.00% |
|  | **Total** | 904 | 30 | 32 | 27 | 59 | 1052.0 |  |  |
|  | **Prod. Acc.** | 99.7% | 90.0% | 90.6% | 100.0% | 91.5% |  |  |  |
|  | **CI95%** | 0.11% | 1.31% | 1.28% | 0.00% | 1.22% |  |  |  |

# 9 Terms of use and product technical support

## 9.1 Terms of use

The product(s) described in this document is/are created in the frame of the Copernicus programme of the European Union by the European Environment Agency (product custodian) and is/are owned by the European Union. The product(s) can be used following Copernicus full free and open data policy, which allows the use of the product(s) also for any commercial purpose. Derived products created by end users from the product(s) described in this document are owned by the end users, who have all intellectual rights to the derived products.

## 9.2 Citation

In cases of re-dissemination of the product(s) described in this document or when the product(s) is/are used to create a derived product it is required to provide a reference to the source. A template is provided below:

“© European Union, Copernicus Land Monitoring Service \<year\>, European Environment Agency (EEA)”

## 9.3 Product technical support

Product technical support is provided by the product custodian through Copernicus Land Monitoring Service helpdesk at <copernicus@eea.europa.eu>. Product technical support does not include software specific user support or general GIS or remote sensing support.

# 10 List of Abbreviations & Acronyms

| Abbreviation | Name |
|----|----|
| ATBD | Algorithm Theoretical Basis Document |
| BCD | Broadleaved Cover Density |
| BfN | Bundesamt für Naturschutz (Federal Agency for Nature Conservation) |
| BVL | Base Vegetation Layer |
| CAP | Common Agricultural Policy |
| CCD | Coniferous Cover Density |
| CL | Confidence Layer |
| CLC | CORINE Land Cover |
| CLMS | Copernicus Land Monitoring Service |
| COG | Cloud-Optimized GeoTIFFs |
| CORINE | Coordination of information on the environment |
| DG | Directorate General |
| DLT | Dominant Leaf Type |
| DLTC | Dominant Leaf Type Change |
| DLTCL | Dominant Leaf Type Change |
| EAGLE | EIONET Action Group on Land monitoring in Europe |
| ECoLaSS | Evolution of Copernicus Land Services based on Sentinel Data |
| EEA | European Environment Agency |
| EEA38 | The 32 member and 6 cooperating countries of the EEA |
| EIONET | European Environment Information and Observation Network |
| EO | Earth Observation |
| EU | European Union |
| EU27 | The 27 member states of the EU |
| FADSL | Forest Additional Support Layer |
| FAO | Food and Agriculture Organization of the United Nations |
| FTY | Forest Type |
| GIS | Geographic Information System |
| GRA | HRL Grassland layer |
| GRD | Ground Resolved Distance |
| H2020 | Horizon2020 |
| HER | HRL Grassland Herbaceous cover layer |
| HR | High Resolution |
| HRL / HRLs | High Resolution Layer / High Resolution Layers |
| ID | Identification Number |
| INSPIRE | Infrastructure for Spatial Information in Europe |
| IPCC | Intergovernmental Panel on Climate Change |
| JRC | Joint Research Centre |
| LAEA | Lambert Azimuthal Equal Area projection |
| LC | Land Cover |
| LU | Land Use |
| LUCAS | Land Use / Cover Area frame Survey |
| LULUCF | Land Use, Land Use Change and Forestry |
| MMU | Minimum Mapping Unit |
| MMW | Minimum Mapping Width |
| NRR | Nature Restoration Regulation |
| OA | Overall Accuracy |
| PA | Producer Accuracy |
| PAM | Permanent Auxiliary Metadata |
| S2 | Sentinel-2 |
| SSU | Secondary Samples Units |
| TCCM | Tree Cover Change Mask |
| TCD | Tree Cover Density |
| TCDCL | Tree Cover Density Confidence Layer |
| TCPC | Tree Cover Presence Change |
| TCPCCL | Tree Cover Presence Change Confidence Layer |
| TI | Thünen-Institut (Federal Research Institute for Rural Areas, Forestry and Fisheries) |
| UA | User’s Accuracy |
| UBA | Umweltbundesamt (Environmental Protection Agency) |
| UK | United Kingdom |
| UTM | Universal Transverse Mercator |
| VHR | Very High Resolution |
| VLCC | Vegetated Land Cover Characteristics |
| XML | Extensible Markup Language |

# 11 References

\[1\] T. Duan et al., NGBoost: Natural Gradient Boosting for Probabilistic Prediction (2020), ICML 2020

\[2\] Eurostat. (2018). LUCAS Survey 2018. \[Data set\]. <https://ec.europa.eu/eurostat/web/lucas/database/primary-data>.

\[3\] Selkowitz, D. J., & Stehman, S. V. (2011). Thematic accuracy of the National Land Cover Database (NLCD) 2001 land cover for Alaska. *Remote Sensing of Environment*, 115(6), 1401-1407.

\[4\] Olofsson, P., Foody, G. M., Stehman, S. V., & Woodcock, C. E. (2013). Making better use of accuracy data in land change studies: Estimating accuracy and area and quantifying uncertainty using stratified estimation. *Remote Sensing of Environment*, 129, 122-131.

\[5\] ECoLaSS (2019). Deliverable D3.2 - Service Evolution Requirements Report Vol. 2 <https://www.ecolass.eu/_files/ugd/c90769_5a431f06039141a6b4db4d6b4596d272.pdf> (accessed 28 October 2024)

\[6\] Nextspace (2018). Work performed by the Nextspace consortium – Observation Requirements (February 2018); <https://www.copernicus.eu/en/documentation/technical-documents/technical-documents> (accessed 28 October 2024)

\[7\] CLMS HRL VLCC (2025). HRL VLCC Algorithm Theoretical Basis Document; <https://land.copernicus.eu/en/technical-library/algorithm-theoretical-basis-document-pan-european-land-cover-characteristics>

\[8\] CLMS HRL Forests 2018 (2021). HRL Tree-cover/forest and change 2015-2018 User Manual, <https://land.copernicus.eu/en/technical-library/hrl-forest-2018>

\[9\] CLMS HRL Grassland 2018 (2021). Grassland 2018 and Grassland change 2015-2018 User Manual, <https://land.copernicus.eu/en/technical-library/hrl-grassland-2018-product-user-manual>

\[10\] Dadrass Javan, F., Samadzadegan, F., Toosi, A., Schneider, M., & Persello, C. (2025). Ground Resolved Distance Estimation of Sentinel-2 Imagery Using Edge-based Scene-Driven Approach. *PFG – Journal of Photogrammetry, Remote Sensing and Geoinformation Science*, 93(2), 131–152. <https://doi.org/10.1007/s41064-024-00330-x>

# 12 Annex I – Colour tables for HRL Tree Cover & Forests

Table 0-1: Colour palette and attributes of TCD 2018-2021

| Class Code | Class Name | Red | Green | Blue | Color Preview |
|----|----|----|----|----|----|
| 0 | all non-tree covered areas | 240 | 240 | 240 |  |
| 1 | 1% tree cover density | 253 | 255 | 115 |  |
| 2-49 | 2% to 49% tree cover density | colour shades in between |  |  |  |
| 50 | 50% tree cover density | 76 | 230 | 0 |  |
| 51-99 | 51% to 99% tree cover density | colour shades in between |  |  |  |
| 100 | 100% tree cover density | 28 | 92 | 36 |  |
| 255 | outside area | 0 | 0 | 0 |  |

Table 0-2: Colour palette and attributes of DLT layer

| Class Code | Class Name                 | Red | Green | Blue | Color Preview |
|------------|----------------------------|-----|-------|------|---------------|
| 0          | all non-tree covered areas | 240 | 240   | 240  |               |
| 1          | broadleaved trees          | 70  | 158   | 74   |               |
| 2          | coniferous trees           | 28  | 92    | 36   |               |
| 255        | outside area               | 0   | 0     | 0    |               |

Table 0-3: Colour palette and attributes of FTY layer

| Class Code | Class Name | Red | Green | Blue | Color Preview |
|----|----|----|----|----|----|
| 0 | all non-forest areas | 240 | 240 | 240 |  |
| 1 | broadleaved forest | 70 | 158 | 74 |  |
| 2 | coniferous forest | 28 | 92 | 36 |  |
| 3 | mixed zones (only for aggregated 100m layer) | 76 | 133 | 67 |  |
| 255 | outside area | 0 | 0 | 0 |  |

Table 0-4: Colour palette and attributes of FADSL

| Class Code | Class Name | Red | Green | Blue | Color Preview |
|----|----|----|----|----|----|
| 0 | all non-tree covered areas, and tree cover without urban context or agricultural use | 240 | 240 | 240 |  |
| 3 | trees predominantly used for agricultural practices – broadleaved (from CLC2018) | 204 | 173 | 71 |  |
| 4 | trees in urban context – broadleaved and coniferous (from IMD 2018) | 255 | 85 | 0 |  |
| 5 | trees in urban context – broadleaved and coniferous (from CLC 2018) | 168 | 56 | 0 |  |
| 255 | outside area | 0 | 0 | 0 |  |

Table 0-5: Colour palette and attributes of DLTC layer

| Class Code | Class Name                         | Red | Green | Blue | Color Preview |
|------------|------------------------------------|-----|-------|------|---------------|
| 0          | unchanged areas with no tree cover | 255 | 255   | 255  |               |
| 1          | new broadleaved cover              | 20  | 255   | 20   |               |
| 2          | new coniferous cover               | 0   | 150   | 0    |               |
| 3          | loss of broadleaved cover          | 255 | 0     | 0    |               |
| 4          | loss of coniferous cover           | 255 | 128   | 0    |               |
| 10         | unchanged areas with tree cover    | 191 | 191   | 191  |               |
| 255        | outside area                       | 0   | 0     | 0    |               |

Table 0-6: Colour palette and attributes of TCPC layer

| Class Code | Class Name                         | Red | Green | Blue | Color Preview |
|------------|------------------------------------|-----|-------|------|---------------|
| 0          | unchanged areas with no tree cover | 255 | 255   | 255  |               |
| 1          | new tree cover                     | 20  | 255   | 20   |               |
| 2          | loss of tree cover                 | 255 | 0     | 0    |               |
| 10         | unchanged areas with tree cover    | 191 | 191   | 191  |               |
| 255        | outside area                       | 0   | 0     | 0    |               |

Table 0-7: Colour palette and attributes of BCD layer

| Class Code | Class Name | Red | Green | Blue | Color Preview |
|----|----|----|----|----|----|
| 0 | all non-broadleaved covered areas | 240 | 240 | 240 |  |
| 1 | 1% broadleaved cover density | 253 | 255 | 115 |  |
| 2-49 | 2-49% broadleaved cover density | colour shades in between |  |  |  |
| 50 | 50% broadleaved cover density | 76 | 230 | 0 |  |
| 51-99 | 51-99% broadleaved cover density | colour shades in between |  |  |  |
| 100 | 100% broadleaved cover density | 28 | 92 | 36 |  |
| 255 | outside area | 0 | 0 | 0 |  |

Table 0-8: Colour palette and attributes of CCD layer

| Class Code | Class Name | Red | Green | Blue | Color Preview |
|----|----|----|----|----|----|
| 0 | all non-coniferous covered areas | 240 | 240 | 240 |  |
| 1 | 1% coniferous cover density | 253 | 255 | 115 |  |
| 2-49 | 2-49% coniferous cover density | colour shades in between |  |  |  |
| 50 | 50% coniferous cover density | 76 | 230 | 0 |  |
| 51-99 | 51-99% coniferous cover density | colour shades in between |  |  |  |
| 100 | 100% coniferous cover density | 28 | 92 | 36 |  |
| 255 | outside area | 0 | 0 | 0 |  |

Table 0-9: Colour palette and attributes of TCDCL

| Class Code | Class Name | Red | Green | Blue | Color Preview |
|----|----|----|----|----|----|
| 0 | 0% prediction interval | 8 | 99 | 0 |  |
| 1-49 | 1-49% prediction interval | colour shades in between |  |  |  |
| 50 | 50% prediction interval | 255 | 255 | 0 |  |
| 51-99 | 51-99% prediction interval | colour shades in between |  |  |  |
| 100 | 100% prediction interval | 255 | 0 | 0 |  |
| 253 | all non-tree covered areas | 240 | 240 | 240 |  |
| 255 | outside area | 0 | 0 | 0 |  |

Table 0-10: Colour palette and attributes of DLTCL

| Class Code | Class Name | Red | Green | Blue | Color Preview |
|----|----|----|----|----|----|
| 0 | 0% classification confidence | 255 | 0 | 0 |  |
| 1-49 | 1-49% classification confidence | colour shades in between |  |  |  |
| 50 | 50% classification confidence | 255 | 255 | 0 |  |
| 51-99 | 51-99% classification confidence | colour shades in between |  |  |  |
| 100 | 100% classification confidence | 8 | 99 | 0 |  |
| 253 | all non-tree covered areas | 240 | 240 | 240 |  |
| 255 | outside area | 0 | 0 | 0 |  |

Table 0-11: Colour palette and attributes of TCPCCL

| Class Code | Class Name | Red | Green | Blue | Color Preview |
|----|----|----|----|----|----|
| 0 | 0% change confidence | 255 | 0 | 0 |  |
| 1-49 | 1-49% change confidence | colour shades in between |  |  |  |
| 50 | 50% change confidence | 255 | 255 | 0 |  |
| 51-99 | 51-99% change confidence | colour shades in between |  |  |  |
| 100 | 100% change confidence | 8 | 99 | 0 |  |
| 253 | all non-changed areas | 240 | 240 | 240 |  |
| 255 | outside area | 0 | 0 | 0 |  |

Back to top

## Footnotes

## Reuse

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

[^1]: https://land.copernicus.eu/en/eagle?tab=technical_implementation

[^2]: https://land.copernicus.eu/en/technical-library/product-user-manual-clc-backbone-2021

[^3]: https://www.fao.org/4/ad665e/ad665e03.htm

[^4]: In previous productions the TCPC was still called Tree Cover Change Mask (TCCM)

[^5]: https://sentiwiki.copernicus.eu/\_\_attachments/1673423/OMPC.CS.DQR.001.08-2025-Sentinel-2-MSI-L1C-DQR-September-2025-115.pdf?inst-v=21d709d1-2d56-4cc7-aec1-05e4dd76e738

[^6]: S2-PDGS-MPC-DQR Issue: 66 Date: 02/08/2021

[^7]: https://dataspace.copernicus.eu/explore-data/data-collections/copernicus-contributing-missions/ccm-collections-availability
