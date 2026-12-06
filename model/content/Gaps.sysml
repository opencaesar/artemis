package Gaps {
    private import SEMethod::*;
    private import ADDTailoring::*;
    private import StakeholderExpectations::*;
    private import Taxonomy::*;
    private import ConOps::*;
    private import Functions::*;
    private import Elements::*;
    private import Decisions::*;
    private import Discrepancies::*;
    private import Judgments::*;
    private import Traces::*;
    private import Campaigns::*;
    private import OperationalVision::*;
    private import Strategy::*;

    concern <'TG-0805'> 'Autonomous Surface Mobility and Navigation' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 1;
        attribute :>> bin = 1;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0806'> 'Surface payload offloading and handling' : TechnologyGap {
        doc /* Payload Offloading, Handling, and Manipulation for Surface Assets. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 2;
        attribute :>> bin = 1;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0301'> 'Systems to Survive and Operate through Extended Periods of Lunar Shadow' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 3;
        attribute :>> bin = 1;
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'TG-0801'> 'Lunar Dust-Tolerant Systems and Dust Mitigation' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 4;
        attribute :>> bin = 1;
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'TG-0201'> 'Extreme Environment Avionics' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 5;
        attribute :>> bin = 1;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0202'> 'High-Performance Onboard Computing' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 6;
        attribute :>> bin = 1;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0903'> 'Power Management and Distribution between Surface Elements' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 7;
        attribute :>> bin = 1;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0807'> 'Docking and Berthing between Surface Elements on the Moon and Mars' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 8;
        attribute :>> bin = 1;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-1001'> 'High-performance actuators and sensors' : TechnologyGap {
        doc /* High-performance Actuators, Sensors, and Interfaces. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 9;
        attribute :>> bin = 2;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0103'> 'High-bandwidth high-reliability surface communications' : TechnologyGap {
        doc /* High-bandwidth, High-reliability Surface-to-Surface Communications. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 10;
        attribute :>> bin = 2;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-1103'> 'Mars entry descent and landing for human exploration' : TechnologyGap {
        doc /* Mars Entry, Descent, and Landing for Human Exploration. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 11;
        attribute :>> bin = 2;
        attribute :>> priorityLists = ("Mars");
    }
    concern <'TG-0901'> 'Scalable Lunar Surface Power Generation' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 12;
        attribute :>> bin = 2;
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'TG-1104'> 'Mars Transportation Propulsion' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 13;
        attribute :>> bin = 2;
        attribute :>> priorityLists = ("Mars");
    }
    concern <'TG-1101'> 'Lunar Precision Landing and Hazard Avoidance for Human Exploration' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 14;
        attribute :>> bin = 2;
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'TG-1105'> 'Mars Ascent Propulsion for Human Exploration' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 15;
        attribute :>> bin = 2;
        attribute :>> priorityLists = ("Mars");
    }
    concern <'TG-0303'> 'Dormancy recovery for habitat water systems' : TechnologyGap {
        doc /* Dormancy Recovery for Habitat Water Storage, Distribution, and Reclamation. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 16;
        attribute :>> bin = 3;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-1003'> 'Integrated fault diagnosis and response' : TechnologyGap {
        doc /* Integrated System Fault/Anomaly Diagnosis, Decision Support, and Response. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 17;
        attribute :>> bin = 3;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-1004'> 'Trustworthy Autonomy for Planning and Decision-making' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 18;
        attribute :>> bin = 3;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0304'> 'Habitat Environmental Monitors and Capabilities to Support Deep Space Missions' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 19;
        attribute :>> bin = 3;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0305'> 'Food and Nutrition Capabilities for Long-Duration Missions' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 20;
        attribute :>> bin = 3;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0808'> 'Relocation of Large Assets on the Lunar Surface' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 21;
        attribute :>> bin = 3;
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'TG-0605'> 'Lunar regolith excavation and transport' : TechnologyGap {
        doc /* Lunar Regolith Excavation, Manipulation, and Transportation. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 22;
        attribute :>> bin = 3;
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'TG-0302'> 'Fire Safety Upgrades for Surviving Exploration Mission Environments' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 23;
        attribute :>> bin = 3;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0101'> 'Lunar surface PNT in extreme environments' : TechnologyGap {
        doc /* Positioning, Navigation, and Timing for Lunar Surface Extreme Environments. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 24;
        attribute :>> bin = 3;
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'TG-0307'> 'Radiation Monitoring and Forecasting' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 25;
        attribute :>> bin = 3;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-1002'> 'Autonomous Monitoring for Exploration Missions' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 26;
        attribute :>> bin = 3;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0701'> 'Transport and use of conditioned supplies' : TechnologyGap {
        doc /* Packing, Transport, and Use of Conditioned Supplies and Commodities. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 27;
        attribute :>> bin = 4;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0804'> 'Robotic and Mobility Systems in Extreme Cold Environments on the Lunar Surface' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 28;
        attribute :>> bin = 4;
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'TG-0406'> 'Spacesuit Physiology for Deep Space Missions' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 29;
        attribute :>> bin = 4;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-1005'> 'Safe Human-Robot Interaction and Teaming' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 30;
        attribute :>> bin = 4;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0802'> 'Mars Dust-Tolerant Systems and Dust Mitigation' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 31;
        attribute :>> bin = 4;
        attribute :>> priorityLists = ("Mars");
    }
    concern <'TG-1107'> 'Cryogenic Fluid Transfer' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 32;
        attribute :>> bin = 4;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-1106'> 'Cryogenic Fluid Storage' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 33;
        attribute :>> bin = 4;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0501'> 'Robotic maintenance and repair' : TechnologyGap {
        doc /* Robotic Inspection, Maintenance, and Repair. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 34;
        attribute :>> bin = 4;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-1201'> 'In-Situ Sample Storage and Processing' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 35;
        attribute :>> bin = 4;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0803'> 'Extravehicular Activity (EVA) and Intravehicular Activity (IVA) Suit System and Capabilities for Mars Missions' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 36;
        attribute :>> bin = 4;
        attribute :>> priorityLists = ("Mars");
    }
    concern <'TG-0505'> 'In-Situ Additive/Subtractive Construction on the Lunar Surface' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 37;
        attribute :>> bin = 4;
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'TG-0603'> 'Water Recovery from Lunar Regolith/Ice' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 38;
        attribute :>> bin = 4;
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'TG-0601'> 'Oxygen Extraction from Lunar Regolith' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 39;
        attribute :>> bin = 4;
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'TG-0306'> 'Advanced Structures and Materials to Enable Mass-Efficient Habitats' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 40;
        attribute :>> bin = 4;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0702'> 'Waste Management' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 41;
        attribute :>> bin = 4;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0405'> 'Exploration Medical Capabilities for Deep Space Missions' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 42;
        attribute :>> bin = 5;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0403'> 'Physiological Countermeasures for Extended Habitation in Space' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 43;
        attribute :>> bin = 5;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0404'> 'Behavioral Countermeasures for Extended Habitation in Space' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 44;
        attribute :>> bin = 5;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0504'> 'Autonomous Lunar Surface Structure Assembly and Construction' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 45;
        attribute :>> bin = 5;
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'TG-1202'> 'Planetary Protection Technologies for Human Exploration' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 46;
        attribute :>> bin = 5;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-1102'> 'Mars Precision Landing and Hazard Avoidance for Human Exploration' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 47;
        attribute :>> bin = 5;
        attribute :>> priorityLists = ("Mars");
    }
    concern <'TG-0308'> 'Radiation Countermeasures' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 48;
        attribute :>> bin = 5;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0401'> 'Crew Exercise Countermeasures to Support Extended Habitation in Space' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 49;
        attribute :>> bin = 5;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0902'> 'Scalable Mars Surface Power Generation' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 50;
        attribute :>> bin = 5;
        attribute :>> priorityLists = ("Mars");
    }
    concern <'TG-0104'> 'Earth-independent surface PNT for deep space' : TechnologyGap {
        doc /* Earth-Independent Surface Positioning, Navigation, and Timing for Deep Space Missions. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 51;
        attribute :>> bin = 6;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0402'> 'Sensorimotor Countermeasures to Support Extended Habitation in Space' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 52;
        attribute :>> bin = 6;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0503'> 'In-Space & Surface Transfer of Earth-Storable Propellants' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 53;
        attribute :>> bin = 6;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0604'> 'Metal Extraction from Lunar Regolith' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 54;
        attribute :>> bin = 6;
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'TG-0102'> 'High-bandwidth high-reliability deep space communications' : TechnologyGap {
        doc /* High-bandwidth, High-reliability Deep Space Communications. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 55;
        attribute :>> bin = 6;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0502'> 'In-situ manufacturing of spares and parts' : TechnologyGap {
        doc /* In-situ Manufacturing of Spares, Repairs, and New Parts. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 56;
        attribute :>> bin = 6;
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'TG-0606'> 'Mars ISRU to Support Human Exploration' : TechnologyGap {
        @Source { document = "ADD Volume 00 - Foundations"; section = "Technology Gaps"; }
        attribute :>> priority = 57;
        attribute :>> bin = 6;
        attribute :>> priorityLists = ("Mars");
    }

    concern <'DN-001 L'> 'South Pole sub-meter site imaging' : DataGap {
        doc /* Sustained, site-specific sub-meter scale imaging of lunar South Pole exploration zones and sites.

Produce optical maps or a set of optical images of the lunar South Pole region that can be used to identify surface features, obstacles, and hazards across all Artemis landing regions. These maps and images should be capable of supporting landing site/ellipse design, element placement, and surface traverse planning. Multiple images of the same site should be captured at varying lighting conditions and be higher resolution than currently available. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 2;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar South Pole");
        attribute :>> dataType = ("Remote Sensing");
        attribute :>> targetMeasurement = "Ensure sustained availability of high spatial resolution ( <0.5 m/pixel preferred) optical imaging of lunar South Pole exploration regions. Additionally, the system should have sufficiently high temporal resolution to collect imagery under varying lighting conditions  enabling hazard avoidance, precision landing, and traverse planning. Images should be taken in at least 1-week intervals (every 48 hours preferred) over the course of an entire year.";
        attribute :>> currentState = "No additional orbital imagery is necessary to land and conduct a nominal Artemis surface mission. Data collected by the Lunar Reconnaissance Orbiter (LRO) Lunar Reconnaissance Orbiter Camera (LROC) Narrow Angle Camera (NAC) over the last 15 years is the primary data set being used to plan missions in the HLR and initial FE segment. The highest resolution panchromatic imagery of Artemis landing  regions from LROC NAC is ~.5 m/pixel. NASA has the ShadowCam instrument on board the Korean Pathfinder Lunar Orbiter (KPLO) which is designed to collect high resolution images of Permanently Shadow Regions (PSRs) poles, as high as 1.7 m/pixel. However, this is only in low light locations and thus would not provide optimal imagery of a lander or surface operations in illuminated lunar regions. Additionally, JAXA Kaguya orbiter has scanned the lunar surface ~8-10m/pixel.  Currently in orbit, is the Indian Space Research Organization's (ISRO) Chandrayaan-2 Orbiter High Resolution Camera (OHRC) which images the lunar surface at ~.3 m/pixel at select areas of the lunar South Pole region. ";
        attribute :>> impactStatement = "Additional orbital imagery is not required to land and conduct a nominal surface mission at the lunar South Pole. High resolution data collected by LROC NAC over the last 15 years is the primary data set being used to plan early phase Moon Base missions. However, additional optical imagery is desirable to inform surface element design, such as power systems, energy storage and user operating power especially for winter hibernation.  Lack of continued high-resolution data could lead to Element loss due to power failure in winter, unsafe landings, or mission-ending mobility hazards. Overcompensating for uncertainty adds prohibitive mass, while underestimating risks threatens survival and operational success.";
        attribute :>> benefitStatement = "Enables longer planning safer landings, optimized surface operations, and more accurate traverse planning. Improves situational awareness and hazard avoidance, increasing confidence in mission success.";
        attribute :>> impactDrivers = ("Operational Performance: Moderate", "Architecture Analysis: Moderate");
        attribute :>> benefitDrivers = ("Risk Characterization: Major", "Scientific Advancement: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-002 L'> 'South Pole high-resolution elevation maps' : DataGap {
        doc /* Comprehensive, high-fidelity digital elevation map (DEM) coverage of lunar South Pole exploration zones and sites.

Provide complete, higher resolution ( <1 m/pixel, <0.1 vertical error) DEM coverage of lunar South Pole regions (84°S-90°S), with sufficient spatial and temporal resolution to support hazard avoidance, illumination modeling, landing ellipse definition, traverse planning, and location selection for line-of-sight (LOS) systems such as antennas. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 2;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar South Pole");
        attribute :>> dataType = ("Remote Sensing");
        attribute :>> targetMeasurement = "The topographic products should be gridded at < 1 m/pixel with less than 0.1 m relative height error for accurate slope calculation.";
        attribute :>> currentState = "Lunar topographic data comes predominantly from LRO’s Lunar Orbiter Laser Altimeter (LOLA).  LOLA DEMs have been generated at multiple resolutions and have been used in the development of  Terrain Referenced Navigation (TRN) algorithms. LOLA-derived DEMs are limited to some extent by the frequency of individual altimeter measurements, which when gridded require interpolation, and contain a level of uncertainty.  For mission planning purposes at select locations, higher resolution LOLA DEMs are supplemented by other topographic products such as Stereo and Shape from Shading models which range from ~1 – 2 m/pixel in spatial resolution.  Such image-based topographic products generally have denser coverage than the LOLA products. However, such products may contain interpolation in shadowed areas when there isn’t a corresponding altimeter observation. As LRO’s orbit altitude continues to increase and its inclination decreases, additional NAC imagery of polar sites will be increasingly difficult. Topographic products from KPLO ShadowCam images are expected to be released publicly in the near-future and will provide independent topographic data in permanently shadowed regions.";
        attribute :>> impactStatement = "Additional elevation map coverage is not required to land and conduct a nominal surface mission at the lunar South Pole. High resolution data collected by LRO over the last 15 years is the primary data set being used to plan missions in the HLR and initial FE segment. However, additional high resolution elevation map coverage is desirable to inform surface element design, such as power systems, energy storage and traverse planning user operating power especially for winter hibernation. Lack of accurate data could lead to element loss due to power during prolonged periods of darkness, unsafe landings, or mission-ending mobility hazards. Overcompensating for uncertainty adds prohibitive mass, while underestimating risks threatens survival and operational success. While South Pole new crater impacts are not a concern, continued altimeter measurements to guarantee no changes that could impact safe landing and traverse planning.  The concern increases in equatorial regions.";
        attribute :>> benefitStatement = "With the desired DEM resolutions, Artemis missions will gain significant situational awareness, reduce risk by enabling navigation and hazard avoidance with respect to known DEMs, can plan more optimal landing and EVA scenarios, and increase confidence in ability to meet mission objectives. A prior acquisition of high resolution, low height error surface elevation data enables the ability to predict the illumination over challenging winter periods of the year which will put the element energy storage to its limit. Underestimating the energy storage required duration could result in element loss. ";
        attribute :>> impactDrivers = ("Operational Performance: Moderate", "Architecture Analysis: Moderate");
        attribute :>> benefitDrivers = ("Risk Characterization: Major", "Scientific Advancement: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-003 L'> 'South Pole time-resolved thermal mapping' : DataGap {
        doc /* High-resolution, time-resolved thermal mapping of lunar South Pole exploration regions and sites.

Capture multispectral thermal imagery to determine surface temperature profiles of lunar South Pole areas of interest. Areas should be imaged multiple times to track how surface temperature changes with time and illumination conditions. Resolution should be improved compared to currently available data. High resolution thermal maps are needed over all Artemis regions for design of element thermal control systems and power systems (including power cables). */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 2;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar South Pole");
        attribute :>> dataType = ("Remote Sensing");
        attribute :>> targetMeasurement = "Acquire higher resolution (<50 m, <30 m preferred) thermal imaging of lunar South Pole exploration regions to resolve PSR temperatures, diurnal/seasonal cycles, and surface heat fluxes at the scale needed for element thermal design and traverse planning.";
        attribute :>> currentState = "Currently available thermal imagery is sourced from the LRO Diviner Lunar Radiometer Experiment. Diviner data has been used to create a variety of temperature maps including maximum temperature anomaly (global), minimum temperature anomaly (global), south polar thermal maps, and north polar thermal maps. Cylindrical maps are provided at resolutions of 128, 64, 16, 4, and 1 pixel/degree (PPD) and polar stereographic maps are provided at a single resolution of 126.347 PPD (map scale of 240 m/pixel). Data is constrained to brightness temperature values between 10 to 450 K (anything outside that range is considered \"bad\" data). LRO has the state of the art of data in terms of thermal maps.  This data is limited due to 240 m/pixel and a coarse temporal frequency of 2 hour for some locations to 2 weeks.";
        attribute :>> impactStatement = "Present model surface and temporal resolution could be enhanced to mitigate risks to long term emplacements required to survive yearly thermal cycles.";
        attribute :>> benefitStatement = "A prior acquisition of higher-resolution thermal maps (surface heat fluxes and temperatures) and the ability to predict the required thermal design requirements over the entire year’s summer and winter cycles.  Such information will permit proper thermal and power system design to assure continuity of services. Such data can be used in selection of hibernation sites, lander sites/ellipses and mobility traverses.";
        attribute :>> impactDrivers = ("Operational Performance: Minor", "Architecture Analysis: Moderate");
        attribute :>> benefitDrivers = ("Risk Characterization: Moderate", "Scientific Advancement: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-004 L'> 'Collection of imagery over lunar surface exploration sites to monitor impacts of human exploration' : DataGap {
        doc /* Capture optical imagery of Artemis missions in progress on the surface of the lunar South Pole. This imagery should be capable of monitoring surface elements and mission activities. Image resolution should be sufficient to determine the status of landed elements and observe how human activities alter the natural lunar surface environment. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 1;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Moon");
        attribute :>> dataType = ("Remote Monitoring");
        attribute :>> targetMeasurement = "Capability to quickly capture, produce, and provide optical images of specific locations on the lunar surface with a resolution of <1 m/pixel (<0.5 m/pixel preferred) sufficient to determine the status of surface elements and characterize the disruption to the natural environment caused by landers and surface traverses.";
        attribute :>> currentState = "No existing available data as the missions are not in operation yet. However, LRO may be able to capture optical imagery of the Artemis missions with sufficient resolution to monitor large scale surface elements and mission activities at a regular cadence. While NASA has past orbital assets that have collected imagery of the lunar surface (e.g., Clementine, Lunar Orbiters 1-5), the resolution of those images is far less than that of LRO (~30 m/pixel for Clementine and ~60 m/pixel for Lunar Orbiter). Currently, NASA has the ShadowCam instrument on the Korean Pathfinder Lunar Orbiter (KPLO) which can take high resolution images of the poles, as high as 1.7 m/pixel; however, this is only in low light location and thus would not provide optimal imagery of a lander or surface operations in illuminated lunar regions.";
        attribute :>> impactStatement = "Imagery is required to demonstrate a successful landing. Without timely imagery of <1 m/pixel resolution, there may be difficulty locating a lost asset or determining a cause of failure. Potential inability to image the active landing site in a contingency scenario. Lack of timely orbital imagery of Artemis missions may have national posture implications.";
        attribute :>> benefitStatement = "Increased understanding and situational awareness of in-mission risk and status of elements for subsequent operations. Increased understanding of anthropogenic impacts/disruptions on lunar environments, allowing for informed considerations on site preservation. Orbital imagery during the mission provides additional situational awareness and enables contingency capability in off-nominal scenarios. Timely and repeated orbital imagery enables contingency analysis, locating lost or non-communicating assets and determination of position and orientation, evidence of soft landing, and the capability to evaluate how exploration activities alter the lunar surface.";
        attribute :>> impactDrivers = ("Operational Performance: Moderate", "Architecture Analysis: Minor");
        attribute :>> benefitDrivers = ("Risk Characterization: Major", "Scientific Advancement: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-005 L'> 'Optical images from the lunar surface at the lunar South Pole' : DataGap {
        doc /* Take a series of panoramic images from the surface of the lunar South Pole at potential Artemis landing regions to determine real lighting conditions. Images should be coupled with accurate positional data in order to compare with expected illumination conditions based on orbital data and enable in-situ surface feature information for traverse planning, hazard identification and illumination impact predictions. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 3;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar South Pole");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Take a number of images sufficient to ascertain surface lighting conditions/levels at different locations and times at the lunar South Pole. High-resolution images should cover 360 degrees and overlap to enable 3D object information to be obtained.  Need at all relevant locations, possibly many for mobility assets.";
        attribute :>> currentState = "Multiple CLPS providers have taken images from the surface. NASA’s Lunar Reconnaissance Orbiter has collected, to date, over 70000 meter-scale images of the South Pole of Earth’s Moon that can be used to validate illumination models at the meter scale for specific illumination conditions. Any previously modeled panoramic or framing camera which can be slewed on the surface can achieve these objectives at specific sites on the lunar surface. However, panoramic images from the surface have not been acquired at a potential Artemis mission location.";
        attribute :>> impactStatement = "Increased uncertainty in detailed illumination conditions at particular locations at South Pole can lead to inaccurate expectations for solar-based power systems and potentially lead to insufficient power for surface systems. In addition, uncertainties in illumination profile can cause difficulties in traversing and a lack of situational awareness for astronauts on EVA reliant on vision and observable landmarks.";
        attribute :>> benefitStatement = "Increased confidence in selection of site to allow for sufficient power generation. Increased confidence in expected illumination profile during surface EVAs. Help in real time traverse planning and hazard avoidance. Allow science experts to identify targets for traverse planning. Additional advantage to incapacitated crew rescue traverse planning and landmark identification.";
        attribute :>> impactDrivers = ("Architecture Analysis: Moderate");
        attribute :>> benefitDrivers = ("Risk Characterization: Moderate", "Operational Performance: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-006 L'> 'Orbital observations of water ice deposits in the south polar region' : DataGap {
        doc /* Measure the horizontal distribution and abundance of water ice at a regional scale at the lunar South Pole. Spatial resolution should be sufficient to resolve permanently shadowed craters. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 2;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar South Pole");
        attribute :>> dataType = ("Remote Sensing");
        attribute :>> targetMeasurement = "Water spatial resolution of <10 km (<5 km preferred) to a depth of 1 m, coverage <15° from poles, sensitivity at least 1 wt%.";
        attribute :>> currentState = "There are four existing orbital data sets that indicate the presence of shallow bulk water on the lunar surface: LCROSS, Chandrayaan-1, LRO, and Lunar Prospector. There are more data sets for surface frost detection; however, while surface frost may be a geologic indicator of deeper water, there is currently no strong correlation between the two types of data sets. Water equivalent hydrogen (WEH), inferred from neutron spectroscopy, cannot give accurate concentration or depth distribution data. Neutron flux indicates there is hydrogen somewhere between the surface layer down to about 80 cm to 100 cm. Resolutions from current data sets are insufficient to characterize bulk water ice concentrations for the purpose of resource utilization.";
        attribute :>> impactStatement = "Knowledge of water distribution and abundance will be constrained to limited existing data sets which do not sufficiently identify potential water ice reserve sites for potential utilization. Additionally, unidentified buried ice potentially near landing zones may pose a hazard to surface operations such as landing, excavation, and science collection.";
        attribute :>> benefitStatement = "Orbital measurements typically have larger coverage area than expected mobility ranges of landed missions and can be used with ground measurements to create a predictive model to locate potential water reserve sites. This will inform site selection pertaining to resource availability and site safety. ";
        attribute :>> impactDrivers = ("Resource Exploration: Major", "Technology Development: Moderate");
        attribute :>> benefitDrivers = ("Architecture Analysis: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-007 L'> 'In-situ shallow water ice distribution and structure' : DataGap {
        doc /* In-situ measurements of the horizontal and vertical distribution, abundance, and physical structure of shallow bulk water ice.

Measure the lateral vertical and horizontal distribution and abundance of shallow bulk water as a function of depth in shadowed regions of the lunar South Pole. Identify the physical structure makeup of the shallow water ice (i.e., pore-filling, granular, consolidated sheets). A series of direct, ground-based measurements should be taken at several different locations to support resource exploration and inform surface stability models on the lunar surface. This data gained over a limited area should be matched with orbital data to identify water-favorable sites at regional scales. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 2;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar South Pole");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Water ice abundance with vertical resolution <20 cm depth intervals to 1 m depth, at least 50 m horizontal resolution (distance between sample sites), with a 1 wt% water ice abundance detection limit.";
        attribute :>> currentState = "There are no ground truth measurements that characterize shallow bulk water ice on the lunar surface.";
        attribute :>> impactStatement = "Knowledge of water ice distribution and abundance is a critical input for ISRU system design, architecture analysis, and identification of potential water reserve sites. Without data, NASA will be unable to understand the abundance and accessibility of bulk water ice at the South Pole. Therefore, Artemis missions will be unable to take advantage of in-situ water during lunar surface missions which increases uncertainty of water collection and extraction methods. Additionally, unknown depths and quantities of buried ice potentially near landing zones may pose a hazard to surface operations such as landing.";
        attribute :>> benefitStatement = "With direct, ground-based data covering a sufficient area and matched to orbital measurements, a predictive 'water favorability' model can be developed, generating a map of potential water concentrations and distributions at other locations. This is critical to the selection of favorable ISRU surface sites which can inform both ISRU systems and surface exploration activities. This will also inform site selection pertaining to site safety. ";
        attribute :>> impactDrivers = ("Resource Exploration: Major", "Technology Development: Moderate");
        attribute :>> benefitDrivers = ("Architecture Analysis: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-008 L'> 'Geotechnical properties of highland regolith at the lunar South Pole' : DataGap {
        doc /* Characterize the physical and mechanical properties of lunar regolith as a function of depth (min depth extent: 1 meter) to understand its properties at the South Pole. Considerations should be taken to assess variability over large- and small-scale areas, and across terrain features such as sloping crater rims and flat floors. These measurements should be taken over multiple locations at the lunar South Pole at locations representative of landing and exploration sites. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 3;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar South Pole");
        attribute :>> dataType = ("Direct Sensing", "Sample Return");
        attribute :>> targetMeasurement = "Particle size distribution (>10 μm), particle morphology and density, other geotechnical properties including but not limited to porosity, permeability, bulk density, shear strength, bearing capacity, cohesion, and friction angle. \"Fine fraction\"  of the regolith with particle size distribution (particles < ~50 μm). Measure variation with depth up to ~3 m with vertical resolution of 10 cm. Small-scale horizontal resolution (within a site) of 50 cm. Large-scale resolution (across sites) of 50 m.";
        attribute :>> currentState = "Geotechnical property values in M2M Design Specification for Natural Environments (DSNE) rely on historical archive of  equatorially-based Apollo results and estimates from analyses of orbital imagery or modelling. Variance in these values spatially, with terrain type, and with depth is not well constrained.";
        attribute :>> impactStatement = "Limitations in in-situ regolith sampling and characterization increase uncertainty regarding interactions with the lunar surface, such as with analyses for interactions between footpads and regolith, rocket engine blast effects (erosion and ejection of material), rover wheel slip ratio and sinkage, etc. Limited datasets of lunar samples result in uncertainty about the stability and behavior of the lunar surface. This is particularly true for the South Pole, as no samples from this region have been returned and properties may differ from previous equatorial mission sites (i.e., particle size, porosity). Insufficient characterization of regolith geotechnical properties can potentially lead to instability of spacecraft on the lunar surface and lack of soil integrity.";
        attribute :>> benefitStatement = "Increased confidence/decreased uncertainty in landing, plume-surface interaction, and trafficability analyses, which may increase flexibility/allow more areas and terrain to be considered for mission operations. For example, better constraints on slope stability could arise from regolith strength measurements. Data can be used to predict structural behavior of lunar vehicles and structures as the architecture evolves, such as weathering effects on materials from long duration operations. The geotechnical stability of landing vehicles can be better estimated/calculated, which will inform assessments regarding the structural integrity and capacity of lunar regolith when vehicles have landed on the lunar surface.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Operational Performance: Moderate", "Architecture Analysis: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-009 L'> 'Electrostatic properties of highland regolith at the lunar South Pole' : DataGap {
        doc /* Measure the state of the electrostatic charging level of granular materials. Electrostatic properties refer to the charge state of regolith at a given instance in time which is heavily dependent on the induced environment as well as the natural environment. Note that some electrostatic properties are intrinsic to the materials while others are not. Any disturbance of the regolith greatly affects the charge state. There are several types of electrostatics properties of interest including chargeability, volume and surface resistivity, and charge decay. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 3;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar South Pole");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Measure several electrostatic properties of regolith such as conductivity, chargeability, volume and surface resistivity, charge decay, dielectric constant, etc.";
        attribute :>> currentState = "Regolith electrical property values in M2M Design Specification for Natural Environments (DSNE) rely on limited Apollo data and estimates from analyses of orbital imagery or modelling. Variance in these values spatially and with terrain type is not well constrained.";
        attribute :>> impactStatement = "Limitations in understanding of electrostatic properties can negatively impact effective design and employment of dust mitigation strategies and capabilities. Electrostatics is one of the primary mechanisms in which lunar dust adheres to surfaces. Without a detailed understanding of such properties and how external systems and factors may induce charge; dust can become a significant risk to surface elements and crew. Regolith and dust accumulation can result in performance degradation for a variety of surface assets (seals, communication antennas, thermal surfaces, etc.).";
        attribute :>> benefitStatement = "Increased confidence in development and performance of dust mitigation capabilities and better understanding of expected impacts on surface operations. Improves mission planning solutions for dust mitigation. Provides a better understanding of potential near-surface natural dust transport/lofting.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Operational Performance: Moderate", "Architecture Analysis: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-010 L'> 'Lunar South Pole regolith elemental and mineral composition' : DataGap {
        doc /* Characterize site-specific and depth-resolved mineralogical and elemental composition of lunar South Pole regolith and rocks to support ISRU, geotechnical assessment and contamination mitigation. A series of in-situ measurements across the exploration area should be taken to support lunar environment characterization and resource exploration. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 3;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar South Pole");
        attribute :>> dataType = ("Direct Sensing", "Sample Return");
        attribute :>> targetMeasurement = "Elemental and mineral composition of bulk rocks and mineral grains where possible, as well as relative abundances of regolith constituent components (to resolution of 0.1 wt%) over various locations and with depth. ";
        attribute :>> currentState = "Apollo-era returned samples and lunar meteorites are the primary in-situ data set (predominantly mare terrain and equatorial), with orbital spectral data (e.g., Clementine, LRO, Lunar Prospector, Kaguya, Chandrayaan-1) at a km-scale resolution.";
        attribute :>> impactStatement = "Limited in-situ mineralogical composition data exists for the lunar South Pole. While bulk mineralogy is not expected to greatly vary from orbital observations and in-situ Apollo samples, variation may exist that could increase uncertainty in the landing site environment. Aspects tied to mineral hardness/density could impact terrain stability, composition could impact contamination/science integrity, and metal content may impact electrostatic interactions. Further, without mineralogical surveying, effective ISRU for critical minerals/metals would be limited. Inability to accurately anticipate or predict chemical reactions between elements or compounds in the lunar regolith and surfaces or environments.";
        attribute :>> benefitStatement = "A better understanding of the typical lunar surface composition at the South Pole would enable tighter constraints on regolith properties and critical mineral abundances. Having a standardized dataset of regolith composition could also help minimize the effect of contamination on science sites. Will inform material selection to prevent or mitigate chemical reactivity effects between regolith and surface assets.";
        attribute :>> impactDrivers = ("Risk Characterization: Minor");
        attribute :>> benefitDrivers = ("Scientific Advancement: Major", "Resource Exploration: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-011 L'> 'In-situ lunar surface plasma environment characterization' : DataGap {
        doc /* Measure the plasma environment in key regions of interest at the lunar South Pole, including observations in the terminator region, permanently shadowed regions (PSRs), and in sunlit and shaded areas, influenced by, topography and spacecraft-induced wakes. Long-term duration measurements are needed to capture variations when the Moon is exposed to the solar wind, within Earth’s magnetotail, and during dynamic space weather conditions. These observations should also include measurements of electric potential on both the spacecraft and the lunar surface to enable correlation with environmental data. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 3;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar Surface");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "In key regions of interest, measure lunar South Pole plasma electron and ion density and energy (0-30keV), secondary electron emission and photoemission populations, populations (secondary electron emission and photoemission), and spacecraft and lunar surface electric potential. Measurements should support statistical characterization (means, variances, bounding conditions, and percentile levels) and resolve both nominal and extreme environments. Data should be provided in a format that allows comparison with other orbit-based plasma measurements and future measurements to enable cross-comparison.";
        attribute :>> currentState = "Current estimates of the lunar plasma environment are from orbital satellite data, modeling, and limited in-situ surface measurements with temporal and spatial limitations. Existing datasets do not sufficiently characterize region specific environments at the South Pole, the statistical bounds of plasma variability, surface charging behavior, or transient responses to solar events.";
        attribute :>> impactStatement = "Data used to validate lunar South Pole the environment definitions in the M2M Design Specification for Natural Environments (DSNE). Plasma environment definitions are used to assess the risk of electrostatic discharge resulting from interactions between the plasma environment and surfaces, triboelectric charging analyses, and dust transport modeling. These data also support modeling of the dust environment and triboelectric charging analyses. Results directly influence system design criteria, model validation, and operational risk assessments for Artemis and future lunar surface missions.";
        attribute :>> benefitStatement = "Validated and statistically characterized lunar South Pole surface plasma environments ensure accurate inputs to spacecraft plasma and triboelectric charging assessments, which are critical for identifying and mitigating electrostatic discharge risk. Electrostatic discharges can interfere with communications, damage avionics, and introduce shock hazards to astronauts, making reliable environment definitions critical for mission safety and success.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Scientific Advancement: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-012 L'> 'In-situ lunar surface radiation environment measurements and space weather monitoring' : DataGap {
        doc /* Long-term, in‑situ characterization of the lunar orbit and surface radiation environments, including protons, electrons, heavy ions, and neutrons, under a range of conditions: direct solar wind exposure, passage through Earth’s magnetotail, and dynamic space weather disturbances. Measurements must capture both nominal and extreme environments. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 3;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar Surface");
        attribute :>> dataType = ("Direct Monitoring");
        attribute :>> targetMeasurement = "Long-term, continuous charged particle fluxes and energy spectra for electrons, protons, and heavy ions relevant to crew health, surface and shielded dose to materials and components, and single‑event upset susceptibility in avionics. Data should be delivered in a format compatible with existing and future orbital radiation datasets to enable direct cross‑comparison. Concurrently measure neutron flux spectra at the lunar surface extending to at least 100 MeV. All measurements should have sufficient resolution to support statistical characterization, including calculation of means, variances, bounding conditions, and percentile levels.";
        attribute :>> currentState = "Current estimates of the lunar radiation environment are from orbital satellite data, modeling, and limited in-situ surface measurements with temporal and spatial limitations. Charged particle data (electrons, protons, heavy ions) are from satellites that are not co-located with the Moon. A limited number of neutron flux measurements have been made on the Lunar surface or by devices in Lunar orbit, but the energy range for these measurements did not exceed 20 MeV. Neutron flux spectrum measurements have also been made on ISS, during Mars transit, and on the surface of Mars, but the energy range for these measurements was also limited to neutrons below 20 MeV. Models that have not been validated with space measurements for neutrons greater than 20 MeV are currently used to predict crew radiation exposure. The energy region between 1 MeV – 1 GeV accounts for most of the neutron induced cancer risk, and validation of model calculations over just the low energy region provides little information on model accuracy at higher energies, because the physical processes producing higher energy particles differ from those producing lower energy particles. Note that while the LunaNet Interoperability Specifications (LNIS V.5) provides protocols for space weather monitoring/alert services, the sources of data to provide these alerts are not well-defined at present.";
        attribute :>> impactStatement = "These data are essential for accurately defining both average and extreme radiation environments encountered by crew and surface systems. Neutrons produced in the Lunar regolith may contribute as much as ~30% of effective dose incurred by crew on surface missions, but models used to predict this environment have not been validated with surface measurements. Collected data will inform flown environment characterization, mission support products, and ongoing improvements to radiation environment models and the M2M Design Specification for Natural Environments (DSNE). Accurate environment definitions support design requirements, operational constraints, and in-flight anomaly attribution.";
        attribute :>> benefitStatement = "Long-term, in-situ radiation environment monitoring will improve the fidelity of radiation exposure assessments and ensure accurate inputs to design trades, operations planning, risk assessments, and anomaly attribution, which are critical for identifying and mitigating radiation risk. Neutron measurement data will be used to quantify the uncertainty in models that predict neutron environments, an important part of the crew exposure assessment and risk prediction process. Additionally, extending the neutron spectral measurements over longer periods of time may also contribute to several Moon to Mars science objectives.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Scientific Advancement: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-013 L'> 'In-situ South Pole non-water volatiles' : DataGap {
        doc /* In-situ measurements of the horizontal and vertical composition, distribution, and abundance, and composition of non-water volatiles in the near-surface lunar South Pole.

Measure the distribution, abundance, and composition of other ices/volatiles that may exist at the lunar South Pole both within and outside of permanently shadowed regions to better understand the population of gases that may become volatilized/released during Artemis activities. As concentrations are likely too low to be detected from orbit, a series of direct, ground-based measurements should be taken at several different locations. Data should be taken within and nearby PSRs as different species have variable stability temperatures. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 2;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar South Pole");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Volatile abundance to at least 1 m depth, with a 0.1 wt.% detection limit. Abundance at greater depth may have relevance to rocket landing effects.";
        attribute :>> currentState = "No community agreement on concentrations of lunar volatiles at the lunar South Pole just below the surface.";
        attribute :>> impactStatement = "While the Moon is typically thought of as \"dry,\" there is evidence that volatiles (in addition to water) should exist in the lunar regolith, especially at the South Pole. There have been no firm detections in situ; as such, the nature and distribution of these volatiles is unknown and could potentially pose a hazard to surface operations. The release of potentially corrosive or toxic gases could occur via heating when landing or sublimation during operations (EVA/rover). Further, the presence of these volatiles could impact regolith geotechnical properties like cohesion or stability when disturbed, which poses a threat to large landers.";
        attribute :>> benefitStatement = "The type, abundance, and distribution of volatiles within the near-surface environments of the lunar South Pole would greatly improve our understanding of their impacts on terrain stability and contamination potential. ";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Scientific Advancement: Major", "Resource Exploration: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-014 L'> 'High resolution lunar rock size distribution and morphology at the lunar South Pole' : DataGap {
        doc /* Constrain the size-frequency distribution and shape of lunar rocks/regolith that exist below the resolution of existing imagery (sub-meter scale) at the South Pole to better understand the lunar surface environment as it pertains to lunar surface activities. Activities could include survey instruments/cameras of surrounding terrain to capture areal rock distributions as well as sampling instruments of the regolith. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 2;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar South Pole");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Measurements of particle sizes and frequencies from length scales > 10 μm to 1 m not via discrete bins or sieve sizes, but measurements capable of detecting all unique sizes, shapes, and aspect ratios in this range. Understand how these distributions change with depth/spatially.";
        attribute :>> currentState = "Surface images from Surveyor, Apollo, Lunokhod, and Chang’e missions have been used to derive quantitative estimates of rock abundance on the surface of the Moon at multiple locations. Orbital instruments can unambiguously detect rocks of 1m or greater (LROC, Mini-RF, ShadowCam, Mini-SAR, DF-SAR) depending on the resolution of the image and the size of the rock. Submeter detection may be possible depending on the size and height of the feature in question. ";
        attribute :>> impactStatement = "The population of sub-meter scale rocks poses a hazard to landers and rovers, especially during landing phases which require precise navigational inputs to prevent tip-over. Incomplete datasets about morphology and size of regolith/rocks poses a risk to understanding how and where to safely operate surface assets.";
        attribute :>> benefitStatement = "In-situ surveys of surface regolith/rocks would provide valuable data on the distribution and abundance of sub-meter scale rocks that would allow for refined size-frequency models. Improved models could impact landing site selection and traverse paths.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Operational Performance: Major", "Architecture Analysis: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-015 L'> 'Flux and size measurements of lunar meteoroid ejecta' : DataGap {
        doc /* Measure the mass and velocity range of particles ejected via impact processes from primary meteoroids on the lunar surface. Continuous measurements should be taken at the lunar South Pole to evaluate the risk these particles pose to human exploration activities. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 3;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Moon");
        attribute :>> dataType = ("Direct Monitoring");
        attribute :>> targetMeasurement = "Measure ejecta particle speed (from 0.1-4.8 km/s), mass (10-6 - 102 g), direction, and frequency.";
        attribute :>> currentState = "An Apollo-era detector (LEAM) was flown to measure this for very small particles but did not conclusively detect impacts.";
        attribute :>> impactStatement = "Potential damage to landers, rovers, habitats, suits, etc. from unaccounted for ejecta fluxes. Primary meteoroids may directly damage surfaces assets, but the associated ejected material will be more abundant (though at lower velocities). ";
        attribute :>> benefitStatement = "While this data has been modelled, in-situ measurements will help constraint the actual ejecta environment to better assess the risk these projectiles pose to surface assets. The mass/speed distribution may also differ at the South Pole compared to the equator due to different impactor populations, so having datasets for the lunar South Pole would be invaluable. ";
        attribute :>> impactDrivers = ("Risk Characterization: Minor");
        attribute :>> benefitDrivers = ("Architecture Analysis: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-016 L'> 'Lunar surface seismic activity characterization and monitoring' : DataGap {
        doc /* Establish a baseline of seismic events globally and in the polar region to inform design of structural elements, EVA operations, and lander systems.  While this includes continuous monitoring of moonquakes,  it also includes other energetic events such as meteoroids impacts and spent stages of rockets.  A global suite of seismometers would provide real-time feedback to Artemis elements to enable emergency and survival operations of elements and crew. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 2;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar Surface");
        attribute :>> dataType = ("Direct Monitoring");
        attribute :>> targetMeasurement = "Measure magnitude and seismic amplitudes and attenuation as a function of frequency, across a wide range of frequencies. Additionally, measure event duration and the number of seismic events. Monitoring of seismic events should occur at multiple at least three locations across the Moon for precise triangulation of event centers and to minimize effects of the core's shadow zone in the lunar South Pole region.";
        attribute :>> currentState = "The Apollo Passive Seismic Network of 5 experiments set up across the lunar surface operated from 1969-1977 to gather seismic data.  Re-analysis of data has shown over 35,000 moonquakes.";
        attribute :>> impactStatement = "Lack of this seismic data means risk due to seismic events must be accepted.  The Moon has young, active thrust faults, including at the south polar region.  One of the strongest shallow moonquakes ever recorded by the Apollo network was a magnitude 5.5 moonquake in the south polar region. This is equivalent to moderate to strong ground shaking over 40 kilometers. Apollo data also suggests that regolith properties can lead to persistent shaking over longer distances and/or for longer periods of time, which could impact structural integrity or crew health. Certain frequencies may resonate with structures, which could cause instability. ";
        attribute :>> benefitStatement = "Acquisition of this data prior to Element design will help to create more resilient and robust designs to last long lifetimes. Better constraints on fault activity and effects of large-scale terrain features will inform surface stability models. Real-time data can be used to enhance Element survivability and crew safety.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Scientific Advancement: Major", "Architecture Analysis: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-017 L'> 'In-situ measurement of particle velocity during lunar plume-surface interaction (PSI) phenomena' : DataGap {
        doc /* Characterize the lunar regolith ejected by rocket exhaust plumes interacting with the lunar surface at different sites and under different plume conditions (i.e. lander types). During final descent and landing, material may be lofted toward the landing vehicle and/or ejected away. As material leaves the influence of the exhaust plume, and given the lack of a substantial lunar atmosphere, it will travel on a trajectory dictated by those initial conditions. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 1;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar Surface");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Regolith particle sizes, speeds, and angles of ejection caused by rocket exhaust interacting with the lunar regolith as a function of rocket plume altitude.";
        attribute :>> currentState = "Modeling reports for preliminary site comparisons have been generated using regolith data gathered during Apollo coupled with engine performance data. Plume surface interaction is a complex phenomenon, and current estimates are insufficient to accurately predict the behavior of regolith and its effects on vehicle performance. SCALPSS instrument suite successfully captured stereo imagery during Blue Ghost's final descent and soft landing. Similar imaging suites could be used to provide comparative data for different lander configurations and lunar terrain types.";
        attribute :>> impactStatement = "Increased uncertainty in risk to landing vehicle and surrounding assets caused by debris strike or the \"sandblasting\", abrasive effects of ejected material. Increased uncertainty to scientific operations near the landing site, as the probability of surface alteration caused by ejected material may not be well constrained. Inability to determine PSI effects during landing and ascent events, including vehicle and hardware lunar dust loading. Inability to predict visibility expectations for spacecraft during ascent and landing. Inability to determine effectiveness of radar and range finding hardware, particularly those used during landing and ascent events.";
        attribute :>> benefitStatement = "Understanding and characterization of this will translate to vehicle hardware which is better designed to withstand the effects of PSI during ascent and landing events and mitigate the risk of damage to this hardware. Increased confidence in ejecta hazard analyses that affect the landing vehicle and nearby assets. Tighter design constraints for protection from hazards/operating conditions. Better understanding of induce landing environment to inform lunar surface science goals.";
        attribute :>> impactDrivers = ("Risk Characterization: Major");
        attribute :>> benefitDrivers = ("Technology Development: Major", "Architecture Analysis: Major");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-018 L'> 'In-situ measurement of landing site alteration imaging at small scale on the lunar surface' : DataGap {
        doc /* Characterize the landing site alteration caused by rocket exhaust plumes interacting with the lunar surface at different sites and under different plume conditions (i.e. lander types). During final descent and landing, rocket exhaust may erode material which changes surface topography or alters surface properties. This has the potential to create a hazardous landing environment or affect scientific outcomes. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 1;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar Surface");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Measurement of landing site topography before, during, and after vehicle plume-surface interactions at the cm-m scale. Couple with measurements of regolith geotechnical properties and chemical contamination in the affected area.";
        attribute :>> currentState = "Modeling reports for preliminary site comparisons have been generated using regolith data gathered during Apollo coupled with engine performance data. Plume surface interaction is a complex phenomenon, and current estimates are insufficient to accurately predict the behavior of regolith and its effects on vehicle performance. Currently available topographic data comes predominantly from LRO's LOLA instrument. Localized mosaic DEMs are available at as low as 5 m/pixel ins resolution. Higher resolution DEMs can be made using shape-from-shading (SfS, or photoclinometry) image processing, where several high-resolution NAC images taken at various times lighting conditions) are used to create higher resolution DEMs over smaller areas. The resolution of these DEMs is dependent on the resolution of the available NAC images.  Alternative solutions include cameras on landing and return vehicles, which can monitor landing site alterations induced by PSI during descent/ascent.  Orbital imagery may be able to achieve desired resolution with high performance instrumentation and appropriate orbital configuration on a new mission.";
        attribute :>> impactStatement = "Increased uncertainty in risk to landing vehicle caused by surface alteration. Increased uncertainty to scientific operations near the landing site if regolith alteration or contamination is not well understood. Inability to level the spacecraft properly due to lack of understanding of the terrain could lead to loss of crew, loss of vehicle and loss of mission (or combinations thereof). Inability to properly account for terrain topography in ascent and descent scenarios can potentially complicate abort response, potentially leading to loss of crew, loss of mission and loss of vehicle.";
        attribute :>> benefitStatement = "Increased confidence in analyses of surface alteration during final descent and landing. Informs vehicle design and operational mitigations. Informs scientific community regarding experiment placement and operations. Enhancement of vehicle preparedness for ascent and landing, increased ability of lunar rovers to traverse varied lunar terrain, determination of abort scenarios during ascent and landing. Understanding of the terrain also contributes to better response to terrain conditions through modifications to leveling hardware for lunar landers.";
        attribute :>> impactDrivers = ("Risk Characterization: Major");
        attribute :>> benefitDrivers = ("Technology Development: Major", "Architecture Analysis: Major");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-019 L'> 'In-situ measurement of lunar regolith (dust) particle flux and charge' : DataGap {
        doc /* Measure the electric charge and flux of regolith (dust) particles impacting spacecraft surfaces in the lunar South Pole region. Measurements over long durations and during dynamic events, such as PSI, are needed to characterize the variability of lunar dust accumulation and electrostatic charging on vehicles and assets, including EVA suits. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 2;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar Surface");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Measure electric charge of individual regolith particles upon impact and the flux of dust particles over time with a temporal resolution sufficient to capture transient events such as PSI. ";
        attribute :>> currentState = "Current estimates are from modeling, ground testing, and limited in-situ surface measurements with temporal and spatial limitations. ";
        attribute :>> impactStatement = "The absence of in-situ measurements introduces uncertainty in predicting dust accumulation and its effects on spacecraft systems, including its contribution to spacecraft charging and electrostatic discharge. This uncertainty limits the effectiveness of dust mitigation strategies and increases the risk to crewed and robotic assets operating in dusty environments.";
        attribute :>> benefitStatement = "Measurements enable the development and validation of models for dust charging, transport, and surface accumulation. These models will inform the design of spacecraft materials and systems that are more resilient to dust-related effects. Additionally, the data will support the refinement of operational procedures and risk assessments for surface missions, enhancing mission safety and longevity. ";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Technology Development: Major", "Architecture Analysis: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-020 M'> 'Mars regolith and rock geotechnical properties' : DataGap {
        doc /* Geotechnical properties of Mars regolith, rocks, and bedrock at diverse geographic locations.

Characterize physical and mechanical properties of Martian regolith as a function of depth to understand regolith properties and their variability across distinct regions. Considerations should be taken to assess variability over large- and small-scale areas, and across terrain features such as sloping crater rims and flat floors. Characterize the rock and bedrock physical and mechanical properties, stratification, fracturing, and suitability for landing across distinct regions. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 5;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars Surface");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Particle and rock size distribution, particle morphology and density, bulk rock density, bedrock spatial fracture frequency, size, and depth, other geotechnical properties including but not limited to porosity, permeability, bulk density, shear strength, bearing capacity, cohesion, and friction angle. \"Fine fraction\" of the regolith with particle size distribution (particles < ~50 μm). Measure variation with depth up to ~3 m, with vertical resolution of 10 cm. Small-scale horizontal resolution (within a site) of 50 cm. Large-scale resolution (across sites) of 50 m. These properties may differ from location to location.";
        attribute :>> currentState = "Rock abrasion data sets, gathered from on-board rover tools provide some information on rock strength. Imagers and microscopes abord rovers/landers have provided some information on particle sizes and fracturing. Rock and regolith properties were estimated from thermal emission spectroscopy data aboard Mars Reconnaissance Orbiter. Potential data from images of rover tracks to determine bearing capacity and compaction properties.";
        attribute :>> impactStatement = "Limitations in in-situ regolith sampling and characterization increase uncertainty regarding interactions with the Martian surface, such as with analyses for interactions between footpads and regolith and rocket engine blast effects (erosion and ejection of material), etc. Limited datasets and lack of Mars regolith samples result in uncertainty about the stability and behavior of the Martian surface when interacting with a rocket plume. Uncertainty in environmental parameters leads to needing increased robustness, and thus mass, for surface assets. ";
        attribute :>> benefitStatement = "Increased confidence in landing, plume-surface interaction, and trafficability analyses, which may increase flexibility and allow more areas and terrain to be considered for mission operations. Constraining the geotechnical characteristics of Martian surface materials, will decrease uncertainty in the landed environment, influencing both the robustness of the landers and areas available for exploration. For example, better constraints on slope stability could arise from regolith strength measurements.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Operational Performance: Moderate", "Architecture Analysis: Moderate");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-021 M'> 'Surface and near-surface water content at surface exploration sites' : DataGap {
        doc /* Characterize the spatial and depth variability of near-surface water content at geographically diverse sites – including seasonal variations to enable reliable predictions of site-specific conditions. Water sources could include ice deposits and hydrated minerals. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 4;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars Surface");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Measure the relative concentration and spatial extent of water in the form of hydrated minerals and subsurface ice at the surface and near-surface (upwards of ~2 m depth) of geographically diverse sites. Measure potential seasonal variation in water concentrations at potential surface exploration sites.";
        attribute :>> currentState = "Observations of water ice and frost by landers at high latitudes. Water maps based on combining available Mars orbital instrument datasets (Mars Odyssey neutron and gamma ray spectroscopy, as well as thermal emission imaging data; Mars Express visible and infrared imaging spectrometer data; and Mars Reconnaissance Orbiter shallow radar, climate sounder, imaging spectrometer, and context and high-resolution imaging data). Rover-mounted instruments have detected hydrated minerals at select sites. The Phoenix lander has directly measured and sampled Martian ice.";
        attribute :>> impactStatement = "Hydrated minerals or ice could vaporize during a landing event, potentially enhancing surface erosive effects. Potentially detrimental impacts to lander stability. Additionally, identifying water-rich areas is critical for ISRU, thus uncertainties is quantify and location could impact sustained human exploration.";
        attribute :>> benefitStatement = "Increased confidence in landing, plume-surface interaction, and trafficability analyses, which may increase flexibility and allow more areas and terrain to be considered for mission operations. Concentrations of hydrated material on the surface or near-subsurface may indicate the presence of usable in-situ resources. Further resource exploration activities would be needed to determine if available water concentrations are sufficient to constitute a usable reserve. ";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate", "Resource Exploration: Major");
        attribute :>> benefitDrivers = ("Operational Performance: Moderate", "Architecture Analysis: Moderate");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-022 M'> 'Localized and predictive Mars surface weather characterization' : DataGap {
        doc /* Refine site-specific understanding and models of atmospheric pressure, density, winds, and dust/aerosol loading at the Martian surface, including diurnal and seasonal variability, to reduce uncertainty, plume-surface interaction, and operations planning. Understand how dust storms change as a function of distance traveled and transport lofted particles across the surface. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 5;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars Surface");
        attribute :>> dataType = ("Direct Sensing", "Direct Monitoring");
        attribute :>> targetMeasurement = "Measurement of atmospheric pressure, wind velocity, temperature, and atmospheric composition at low altitudes (<~15 km) above diverse surface sites on Mars. Measure dust storm properties from multiple surface sites including: dust particle concentration (particles/m³) as a function of height above surface, particle size distribution of suspended dust, horizontal and vertical transport velocities of dust particles, frequency and spatial extent of dust lofting events, and density and height of suspended dust layers during storms and dust devil events.";
        attribute :>> currentState = "Pressure data from landers/rovers, atmospheric profiles/models. Mars global reference atmospheric model (Mars GRAM) and orbiter data for atmospheric composition. Mars GRAM is built to inform EDL and ascent simulations; uncertainties increase at surface level.";
        attribute :>> impactStatement = "Increased uncertainty in modeling plume structure and resultant effects on surface erosion. Effects of Mars atmospheric conditions could impact the behavior of the Martian surface when interacting with a rocket plume. Uncertainty in environmental parameters leads to needing increased robustness, and thus mass, for surface assets. Martian wind can spread plume materials outside expected range and potentially contaminating science sites and impacting nearby exploration assets.";
        attribute :>> benefitStatement = "Increasing understanding of surface atmospheric density, winds, and dust effects on Mars would result improved landing safety in potential low visibility conditions induced by PSI. Additionally, exploration operations on the Martian surface will be heavily impacted by weather conditions which can be mitigated or planned for using forecasting models.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Operational Performance: Major");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-023 M'> 'Human-scale EDL atmospheric entry environment characterization' : DataGap {
        doc /* Refine models of vertical variability in atmospheric pressure, density, winds, temperature, and aerosol loading in the Martian atmosphere across altitudes relevant to human-class EDL. Improve temporal and spatial coverage to reduce uncertainty in descent and ascent trajectory predictions. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 5;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars Atmosphere");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Measurement of atmospheric pressure, density, wind velocity, temperature, atmospheric composition at various altitudes (~60 km) above representative surface sites.";
        attribute :>> currentState = "Pressure data from instrumented EDL systems, atmospheric profiles/models. Mars global reference atmospheric model (Mars GRAM) and orbiter data for atmospheric composition. Mars GRAM is built to inform EDL and ascent simulations; uncertainties increase at surface level. ";
        attribute :>> impactStatement = "Without further understanding of the Martian atmosphere, operational risks for human-scale EDL may not be able to close. No human-scale descent vehicle has ever descended through the Martian atmosphere and landed safely on the surface.";
        attribute :>> benefitStatement = "Mars robotic landers have consistently landed downwind of their intended targets. Increased understanding of the Martian atmosphere may lead to increased landing accuracy.";
        attribute :>> impactDrivers = ("Risk Characterization: Major");
        attribute :>> benefitDrivers = ("Operational Performance: Major");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-024 M'> 'In situ measurement of particle velocity during Martian plume surface interaction (PSI) phenomena' : DataGap {
        doc /* Characterize Martian regolith ejected by rocket exhaust plumes interacting with the surface. During final descent and landing, material may be lofted toward the landing vehicle and/or ejected away. As material leaves the influence of the exhaust plume, it will travel on a trajectory dictated by those initial conditions and interactions with the Martian atmosphere. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 5;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars Surface");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Regolith particle sizes, speeds, and angles of ejection caused by rocket exhaust interacting with the Martian regolith. Local atmospheric density during plume surface interaction.";
        attribute :>> currentState = "Exhaust plume captured by engineering cameras aboard MSL and Mars2020 Sky Crane. Potentially able to estimate particle velocity from videos of descent but would not be able to characterize full descent profile of a human class lander.";
        attribute :>> impactStatement = "Increased uncertainty in risk to landing vehicle and surrounding assets caused by debris strike or the \"sandblasting\", abrasive effects of ejected material. Increased uncertainty to scientific operations near the landing site, as the probability of surface alteration caused by ejected material may not be well constrained.";
        attribute :>> benefitStatement = "Increased confidence in ejecta hazard analyses that affect the landing vehicle and nearby assets. Tighter design constraints for protection from hazards/operating conditions. Better understanding of induced landing environment to inform Mars surface science goals.";
        attribute :>> impactDrivers = ("Risk Characterization: Major");
        attribute :>> benefitDrivers = ("Technology Development: Major");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-025 M'> 'In situ measurement of landing site alteration imaging at small scale on Mars' : DataGap {
        doc /* Measure landing site alteration caused by rocket exhaust plumes interacting with the Martian surface. During final descent and landing, rocket exhaust may erode material which changes surface topography or alters surface properties. This has the potential to create a hazardous landing environment or affect scientific outcomes. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 5;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars Surface");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Measurement of landing site topography before, during, and after vehicle plume-surface interactions at cm scale or better. Measurement of regolith geotechnical properties in the affected area. Measurement of chemical contamination of the area affected by the exhaust plume.";
        attribute :>> currentState = "Flight reconstructions of erosion caused by InSight and Mars Phoenix. Analysis of MSL and Mars2020 descent videos could be performed to determine surface alteration at some level of uncertainty.";
        attribute :>> impactStatement = "Increased uncertainty in risk to landing vehicle caused by surface alteration. Increased uncertainty to scientific operations near the landing site if regolith alteration or contamination is not well understood.";
        attribute :>> benefitStatement = "Increased confidence in analyses of surface alteration during final descent and landing. Informs vehicle design and operational mitigations. Informs scientific community regarding experiment placement and operations.";
        attribute :>> impactDrivers = ("Risk Characterization: Major");
        attribute :>> benefitDrivers = ("Technology Development: Major");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-026 L'> 'In-situ measurements of lunar South Pole subsurface temperature and interior heat flux' : DataGap {
        doc /* Measure the subsurface temperature within the upper few meters at the South Pole to inform models on interior heat flux and provide typical thermal ranges that may be encountered during surface operations. Subsurface temperature may greatly influence lander plume effects and infrastructure design. Measurements should be made across diverse terrains to fully characterize the subsurface thermal environment. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 3;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar South Pole");
        attribute :>> dataType = ("Direct Sensing", "Direct Monitoring");
        attribute :>> targetMeasurement = "Subsurface temperature ideally to a depth of 1–3 m. Measurements should be taken over at least one lunar day to assess variation. Ideal measurement locations include PSR vs non-PSR, at various latitudes from 70–90 degrees, and/or on slopes vs. flat terrain. ";
        attribute :>> currentState = "There are subsurface temperature measurements from Apollo missions, but none from the polar region. Temperatures may be inferred from orbital datasets and modeling (i.e., DIVINER) but these datasets have greater uncertainty at the poles due to viewing geometry.";
        attribute :>> impactStatement = "The lunar South Pole is a thermally extreme environment, and this includes the surface as well as the subsurface. Indirect estimates from models and Apollo inferences mean that the subsurface temperature is poorly defined and thus its influence on human exploration is not well constrained. Potential impacts include unknown dynamics during plume surface interactions, or design constraints for habitats and other infrastructure that may require excavation. ";
        attribute :>> benefitStatement = "This data will inform thermal models of near-surface temperature behavior and large-scale heat flux models, which could be applied to predict the thermal environment at future landing sites. This will improve asset design and operations. Better PSI modeling will also improve landing and safety.";
        attribute :>> impactDrivers = ("Risk Characterization: Minor");
        attribute :>> benefitDrivers = ("Architecture Analysis: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-027 L'> 'System performance in natural lunar surface environment' : DataGap {
        doc /* Assess the performance and susceptibility of surface systems operating at the lunar South Pole by correlating hardware behavior, such as avionics device upsets, electrostatic discharged induced anomalies, and power system fluctuations with local plasma, charging, dust, meteoroids, and radiation conditions. Measurements must capture both sustained operational conditions and transient disturbances to determine how the lunar environment affects hardware functionality, reliability, and degradation over time. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 3;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar Surface");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Collect time-aligned system-level and environmental measurements, including: •Electrostatic discharge-induced anomalies and avionics device upsets correlated with local plasma and charging conditions and radiation data. •Power system performance (output stability, degradations, transient drops, electrostatic discharge events) correlated with plasma, dust accumulation, and radiation data. •Plasma charging and triboelectric charging of hardware to correlate with system performance data. Measurements should support determination of cause-and-effect relationships between environmental drivers and system responses.";
        attribute :>> currentState = "There are currently no surface-based datasets from the lunar South Pole that correlate system performance with in‑situ plasma, charging, dust, or radiation conditions. Hardware susceptibility to these combined effects is assessed primarily through laboratory testing and modeling, which lack validation against real operational environments. No long‑duration data exist linking avionics upsets, power system behavior, or electrostatic discharge events to local environment conditions.";
        attribute :>> impactStatement = "These measurements enable validation of spacecraft-charging, triboelectric‑charging, EMI susceptibility, and power system performance models under realistic lunar South Pole conditions. The resulting correlations support improved design standards, hazard analyses, and operational constraints for Artemis and future surface missions.";
        attribute :>> benefitStatement = "A validated link between environmental drivers and system-level effects reduces risk of avionics anomalies, power system instability, and electrostatic discharge hazards. This increases system reliability, enhances crew safety, and supports sustained lunar surface operations by improving prediction and mitigation of environment‑driven hardware performance issues.";
        attribute :>> impactDrivers = ("Operational Performance: Moderate");
        attribute :>> benefitDrivers = ("Risk Characterization: Major");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-028 L'> 'Thermal system performance in natural lunar surface environment' : DataGap {
        doc /* Measure thermal system performance correlated with local terrain, radiation dose, and dust deposition on surfaces. Local terrain includes both nearfield boulders and small craters as well as farfield crater walls and mountains. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 3;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar Surface");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Collect time-aligned system‑level and environmental measurements, including predicted versus actual system temperatures. Measurements should support determination of cause‑and‑effect relationships between environmental drivers and system responses.";
        attribute :>> currentState = "There are currently limited surface based datasets from the lunar South Pole that correlate system performance with dust or radiation conditions. Thermal performance effects from these combined effects is assessed primarily through laboratory testing and modeling, which lack validation against real operational environments. Limited long‑duration data exist linking thermal performance to local environmental conditions";
        attribute :>> impactStatement = "These measurements enable validation of thermal system performance models under realistic lunar South Pole conditions. The resulting correlations support improved design standards, hazard analyses, and operational constraints for Artemis and future surface missions.";
        attribute :>> benefitStatement = "A validated link between environmental drivers and system‑level effects reduces risk of inadequate thermal performance. This increases system reliability, enhances crew safety, and supports sustained lunar surface operations by improving prediction and mitigation of environment‑driven hardware performance issues.";
        attribute :>> impactDrivers = ("Operational Performance: Moderate");
        attribute :>> benefitDrivers = ("Risk Characterization: Major");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-029 L'> 'Lunar subsurface electrical properties' : DataGap {
        doc /* Characterize the electrical behavior of the subsurface (down to ~1 m) to inform the deployment and design of high-power, high-voltage power systems. Deployed power cables on the lunar surface will be affected by the induced and charging environment and interactions between regolith and cable insulation. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 3;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar South Pole");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Measure the dielectric constant and electrical conductivity in lunar regolith as a function of depth at various locations on the lunar surface.";
        attribute :>> currentState = "There are limited subsurface electrical property profiles, especially at the South Pole. DSNE information is based on Apollo mission data from equatorial regions.";
        attribute :>> impactStatement = "To inform power system deployment and cable deployment (induced resistance on power systems). Informs design and development of new high-power, high-voltage power systems. Design decisions have implications for mass, CONOPS, etc. Buried cables would require the same information for lunar subsurface (including presence and effects of volatiles), including environment induced by the cable/power system itself).";
        attribute :>> benefitStatement = "Enables informed insulation selection and design. Reduce mass penalties from uncertain insulation needs.";
        attribute :>> impactDrivers = ("Architecture Analysis: Moderate");
        attribute :>> benefitDrivers = ("Operational Performance: Moderate", "Technology Development: Major");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-030 L'> 'Lunar South Pole trajectory path visualization and contextual data' : DataGap {
        doc /* Develop capabilities to visualize and analyze spacecraft trajectory paths over the lunar South Pole using integrated lunar mosaics, landmark reference locations, and standardize coordinate frameworks. Tools should be able to ingest common geospatial data formats. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 2;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar South Pole");
        attribute :>> dataType = ("Post Processing");
        attribute :>> targetMeasurement = "Developed capabilities should enable direct ingestion and visualization of trajectory data in standard geospatial formats without requiring extensive pre-processing.  The system should support interactive analysis, including time sensitive trajectory playback and overlay with terrain, slope, illumination, and hazard layers. Additionally, tools should enable computation and export of derived metrics such as ground track intersections with regions of interest,  altitude or look angle relative to terrain. Outputs should be compatible with mission analysis workflows and support interoperability with standard trajectory and ephemeris data products as requested by stakeholders.";
        attribute :>> currentState = "For past Mars and Earth missions, Google Earth has been used extensively to coordinate trajectory awareness across various teams, i.e., flight planning for SCIFLI (Earth) and HiRISE (Mars) in-flight imaging, program awareness of overflight areas, topographic considerations, and for public outreach. ";
        attribute :>> impactStatement = "Supports visualization of spacecraft flight trajectories during approach and descent phases, enabling intuitive understanding of trajectory geometry, timing, and spatial relationships within the mission context. Clear visualization of flight trajectories improves situational awareness of spacecraft motion, allowing stakeholders to better interpret trajectory design, timing, and operational constraints without requiring detailed analytical tools. Lack of data results in limited ability to intuitively understand trajectory behavior, reduced clarity in communicating trajectory concepts to stakeholders, increased risk of misinterpretation of flight geometry and timing, and inefficiencies in mission planning discussions and coordination. Without a clear visualization capability for spacecraft trajectories, stakeholders lack intuitive understanding of flight paths and timing, increasing the likelihood of misinterpretation and reducing efficiency in mission planning and coordination.";
        attribute :>> benefitStatement = "Supports entry, descent, and landing (EDL) trajectory visualization, concept of operations communication, trajectory design interpretation, stakeholder alignment and decision support. Trajectory visualization enables effective communication of complex flight paths across technical and non-technical stakeholders, supporting shared understanding during mission planning and coordination activities. This enables improved situational awareness of flight trajectories, enhanced communication of trajectory concepts, increased stakeholder alignment during planning activities, and more efficient coordination across teams. Providing a visualization capability for spacecraft trajectories improves understanding of flight behavior, strengthens communication across stakeholders, and supports more effective mission planning and coordination.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Operational Performance: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-031 L'> 'Local-scale illumination modeling at candidate exploration zones' : DataGap {
        doc /* Produce illumination products  at local and regional scales of the lunar South Pole region that shows areas of full sunlight, full shadow, and passing shadow due to known terrain features across all Artemis landing regions. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 2;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar South Pole");
        attribute :>> dataType = ("Post Processing");
        attribute :>> targetMeasurement = "Illumination products should be generated at both local (≤5 m/pixel) and regional (≤50–100 m/pixel) spatial scales and span mission relevant temporal windows.  Products should classify illumination conditions, including continuous sunlight and full shadow.  Derived metrics should include percent illumination over mission surface durations, maximum continuous darkness intervals, and solar visibility constraints. Final outputs must be delivered in standard geospatial formats in alignment with Artemis Geospatial Data Team standards and be directly usable within site selection, site availability and other mission planning frameworks.";
        attribute :>> currentState = "There is publicly available solar illumination data generated by Goddard Space Flight Center's Planetary Geology, Geophysics, and Geochemistry Laboratory for both the north and South Pole. This data is averaged over 18.6 years for both regions over hourly timesteps. The data is split into latitude bands 65S-90S at 240 m/pixel, 80S-90S at 240 m/pixel and 85S-90S at 60 m/pixel for the South Pole. At the north pole the data is split into similar latitude bands at 65N-90N at 240 m/pixel, 80N-90N at 240 m/pixel and 85N-90N at 60 m/pixel. ";
        attribute :>> impactStatement = "Supports visualization and characterization of local-scale illumination conditions at candidate exploration zones, enabling identification of persistent sunlight, shadowed regions, and temporal lighting transitions. Understanding illumination conditions at local scales is critical for evaluating surface visibility, power availability, and operational constraints in the lunar South Pole environment, where lighting conditions vary significantly with terrain and time. Lack of data results in limited understanding of local illumination variability, reduced confidence in surface visibility and hazard identification, uncertainty in power generation and thermal conditions, and increased risk to surface operations and mission planning. Without accurate local-scale illumination products, mission planners lack sufficient insight into lighting conditions that affect visibility, power, and thermal environments, increasing uncertainty in site selection and surface operations.";
        attribute :>> benefitStatement = "Supports landing site evaluation and refinement, surface operations planning, power and thermal assessments, EVA planning. Illumination conditions directly influence surface accessibility, system performance, and crew operations. Characterizing lighting variability supports informed decision-making for site selection and operational planning in extreme polar environments. This enables improved characterization of lighting conditions at candidate sites, enhanced visibility and hazard awareness, better assessment of power and thermal environments, and increased confidence in operational planning. Providing local-scale illumination products enables more accurate assessment of lighting conditions, improving site selection decisions and supporting safe and effective surface operations in the lunar South Pole region.";
        attribute :>> impactDrivers = ("Architecture Analysis: Moderate");
        attribute :>> benefitDrivers = ("Risk Characterization: Major");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-032 L'> 'Lunar subsurface structure and composition at candidate exploration zones' : DataGap {
        doc /* Characterize the subsurface structure and composition of local areas around prospective lunar surface exploration sites. Site specific subsurface characteristics will benefit element design, regolith interaction mechanics, and prediction of plume effects. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 3;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar South Pole");
        attribute :>> dataType = ("Remote Sensing", "Direct Sensing");
        attribute :>> targetMeasurement = "Measure the density of the lunar subsurface as a function of depth down to a depth of at least 2 m or the lunar bedrock and identify the presence and concentrations of volatiles as a function of depth around prospective lunar surface landing sites.";
        attribute :>> currentState = "Synthetic aperture radar data from Mini-RF on LRO and Mini-SAR on Chandrayaan-1 (twin instrument to LRO), DF-SAR on Chandrayaan-2 provides data on lunar subsurface structure and composition (e.g., subsurface ice, regolith density, etc.). Lunar Radar Sounder, a multi-band radar system on Kaguya (Seline), provides coarse resolution radar data down to depth of several kilometers into the subsurface. GRAIL mission collected lunar gravitational data, which was used to derive crustal thickness. Chang'e 4 and Chang'e 6 collected GPR data from the surface of the Moon. Chang'e 4's YUTU-2 rover contained a lunar penetrating radar (GPR) which collected data in the Von Karman crater in SPA basin. Chang'e 6 also had a rover with a lunar penetrating radar (GPR), collecting data from the Apollo basin with SPA. ";
        attribute :>> impactStatement = "Without characterization of the local subsurface around lunar landing sites, landings will carry uncertainty about how engine plumes will change surface topography underneath the lander, potentially creating an unstable surface. Understanding of the structure and composition of the lunar subsurface, including bedrock depth, will enhance predictions of plume-surface interactions, especially for larger landers.";
        attribute :>> benefitStatement = "These measurements will inform site planning analysis to determine optimal design and positioning for surface elements. ";
        attribute :>> impactDrivers = ("Risk Characterization: Minor");
        attribute :>> benefitDrivers = ("Architecture Analysis: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-033 L'> 'Material degradation in the lunar surface environment' : DataGap {
        doc /* Characterize the long-term effects of the lunar surface environment on common and new spacecraft materials. This includes frequent exposure to dust, localized plasma environment, and thermal cycling effects. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 3;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar Surface");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Observe and measure the effects, including performance degradation, of long-term (at least 1 year) exposure to lunar surface environment on a variety of spacecraft materials (solar cell and radiator surfaces, structural alloys  and composites, etc.).";
        attribute :>> currentState = "Material degradation in the lunar surface environment is controlled by a variety of factors: 1) radiation, 2) micro-meteoroid bombardment, 3) regolith/dust adhesion and abrasion, 4) surface oxidation via atomic oxygen, and 5) thermal cycling degradation. Experiments in LEO have been performed on the MISSE platform on the ISS, testing materials in the radiative LEO environment. Heritage data from material degradation during the Apollo missions indicates that tools left on the surface experience degradation from dust accumulation.";
        attribute :>> impactStatement = "Understanding of how materials react and fail due to long-term exposure to the lunar surface environment is needed to establish a persistent presence on the lunar surface. Additionally, testing materials in the lunar environment enables new insight that can enable new element designs and capabilities.";
        attribute :>> benefitStatement = "This data will enhance predictive models of surface element performance and increase confidence in reliability of long-term assets.";
        attribute :>> impactDrivers = ("Technology Development: Moderate");
        attribute :>> benefitDrivers = ("Architecture Analysis: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-034 L'> 'Lunar surface effects on communication signals' : DataGap {
        doc /* Characterize how radio-frequencies and other communication signals reflect off of and are absorbed by lunar surface features when aimed near the horizon. This includes measuring signal interference caused by the charged particle environment, shadowing, signals from other surface elements, etc. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 2;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar South Pole");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Measure the energy reflected and absorbed by the lunar surface from communication signals, including radio-frequency. Measure signals interference between surface elements, including signal attenuation, phase, reflection, refraction, etc.";
        attribute :>> currentState = "Lunar terrain has a significant effect on the propagation of communications signals. Terrain geometry, antenna location, and lunar surface material are important factors in determining the propagation characteristics of the lunar wireless communication systems (Hwu et al., 2008, NASA white paper). The cratered terrain of the lunar surface can cause signal drop due to shadowing as well as signal delay, limiting the maximum data rate that can be achieved in the lunar environment. The lunar surface can cause antenna pattern distortion, higher propagation loss, and lower signal strength compared to free space. Raising antenna heights can help mitigate the impacts of the lunar surface on communications transmission. It is difficult to simulate these environmental conditions on Earth due to the presence of vegetation and foliage.";
        attribute :>> impactStatement = "Without characterization of how the lunar surface interferes with and propagates communication signals, there will be uncertainty regarding potential loss of communication between surface assets and/or navigation capability loss.";
        attribute :>> benefitStatement = "Increased understanding of how the lunar surface environment affects communication signals will inform site planning and development of surface assets, including communications beacons/towers.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Architecture Analysis: Moderate", "Technology Development: Major");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-035 L'> 'Regolith thermal properties at the lunar South Pole' : DataGap {
        doc /* Characterize the thermal properties of regolith at the lunar South Pole. Perform in-situ measurements under a variety of conditions, surface temperatures, and regolith characteristics. Validate existing models and correlate data with orbital instruments to predict regolith thermal behavior. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 3;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar South Pole");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Measure the thermal conductivity, heat capacity, thermal diffusivity, and other thermal properties of regolith as a function surface temperature.";
        attribute :>> currentState = "Lunar regolith thermal properties are sourced from US orbital missions: 1) LRO's Diviner instrument and 2) Clementine's LWIR instrument. Diviner data has been used to create polar stereographic maps at 126.347 pixel per degree. Clementine's LWIR instrument data is roughly 200 meters per pixel at the poles.  In-situ measurements of lunar surface temperatures have been recorded by Chandrayaan-3 lander's ChaSTE instrument (ISRO), which recorded measurements of the temperature profile and thermal conductivity of regolith at the South Pole. ";
        attribute :>> impactStatement = "Without additional experimental data from the lunar South Pole, there will be difficulty in constraining the thermal environment in which surface assets will operate for long durations.";
        attribute :>> benefitStatement = "Additional understanding of regolith thermal properties will inform the development of lunar surface systems, such as infrastructure and ISRU systems, and enhance scientific understanding of the lunar surface.";
        attribute :>> impactDrivers = ("Architecture Analysis: Moderate");
        attribute :>> benefitDrivers = ("Scientific Advancement: Moderate", "Technology Development: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-036 L'> 'Lunar regolith radiation shielding properties' : DataGap {
        doc /* Characterize how bulk lunar regolith interacts with high energy particles for purpose of potentially utilizing bulk regolith to mitigate radiation exposure for elements and crew. Test how the radiation dose equivalent is affected by different types of regolith shielding during different conditions on the lunar surface. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 5;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar Surface");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Measure the charged particle fluxes and energy spectra for electrons, protons, and heavy ions relevant to crew health under different types of regolith shielding on the lunar surface. ";
        attribute :>> currentState = "Studies of lunar regolith (Blunier et al., 2025) used as shield from radiation indicate that regolith with a thickness of 45 g/cm2 can block heavy ions, regolith with thicknesses between 45 and 105 g/cm2 can, in cases, be counter-productive, as secondary particle generation (secondary neutron protection). However, after 105 g/cm2 thickness, regolith protection against radiation increases linearly with respect to thickness.  These results are confirmed in another study performed by He, 2026, that also indicated that the first few tens of grams per square centimeter of regolith often reduce dose equivalent by fragmenting high linear energy transfer ions and lower the average quality factor and that at greater thickness, additional shielding can yield diminishing returns as secondary neutron production increases (He, 2026). Research indicates that a hybrid method of radiation shielding, utilizing a hydrogen-rich material (He, 2026) or metal (Blunier, 2025) outperform using regolith alone.";
        attribute :>> benefitStatement = "This data will provide understanding of how regolith can be effectively utilized to mitigate crew and asset exposure to the lunar surface radiation environment. Limiting the total dosage experienced by crew and assets can enable longer duration surface missions and mitigation of health and performance impacts.";
        attribute :>> benefitDrivers = ("Architecture Analysis: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-037 L'> 'Lunar regolith micrometeoroid and ejecta shielding properties' : DataGap {
        doc /* Characterize how bulk lunar regolith can be used to shield elements and crew from micrometeoroids and other types of ejecta on the lunar surface. Understand the effectiveness of bulk regolith in various forms (loose, compacted, sintered, etc.) in mitigating impact of the lunar ejecta environment to surface assets. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 5;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar Surface");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Measure the effect of high speed particles impacting  various types of prepared regolith surfaces. Measure the size and velocity of the incoming particles and how the energy was dissipated during the impact with the prepared surface. ";
        attribute :>> currentState = "A variety of studies have been performed to evaluate protective measures against MMOD strikes and different materials' protective properties. However, there are limited studies that evaluate the regolith's shielding abilities. Limited laboratory experiments have been performed using lunar regolith simulant as a shield to protect against MMOD strikes. One study (Rakib, Smith and Tafsirojjaman, 2026) placed lunar regolith into protective panels (Whipple shields, multi-shock shields, FRP plates, etc.) to study the protective performance of regolith against MMOD strikes. Test panels were designed to withstand impact energy of a 2 mm diameter micrometeoroid with a density of 0.2 g/cm3 travelling at 72 km/s. This study evaluated both regolith-resin composite material (regolith used to produce a hardened polymer surface) and unconsolidated regolith. Results indicate both the regolith-hardened resin and regolith-packed panels resisted impacts from a 12 mm diameter steel projectile at velocities up to 630 m/s without perforating the rear wall. Additionally, results suggest that the inclusion of regolith infill materials within and between panels offered better penetration resistance and energy absorption capabilities. Regolith-filled panels also performed better than polyurethane foam-filled panels. However, further studies on the role of regolith compaction are needed.";
        attribute :>> benefitStatement = "This data will help determine the most effective methods to protect against debris, ejecta, and micrometeoroids on the lunar surface enabling longer duration surface missions and landing in close proximity of other surface assets.";
        attribute :>> benefitDrivers = ("Architecture Analysis: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-038 LM'> 'Individual variability in responses to spaceflight/Precision medicine' : DataGap {
        doc /* Quantify and predict individual variability in crewmember adaptation to spaceflight to minimize the mass, power, volume, and crew time required to maintain crew health & performance during Moon Base and Mars missions, taking into consideration low 'n' for human research subjects. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 3;
        attribute :>> destinations = ("Moon", "Mars");
        attribute :>> location = ("Moon and Mars");
        attribute :>> dataType = ("Human Assessment");
        attribute :>> targetMeasurement = "Personalized predictions of crew health & performance adaptations to spaceflight and associated countermeasure prescriptions/tailoring and risk estimates. ";
        attribute :>> currentState = "Limited in-flight capabilities including real-time precision diagnostics and individualized treatment/countermeasures.  Challenges include small sample size (limited number of astronaut subjects make statistical validation difficult), data integration across genetic, physiological, and environmental data, longitudinal tracking, and privacy concerns.";
        attribute :>> impactStatement = "Predicting individual differences in responses to spaceflight will enhance mission safety and success by 1) indicating who is at higher risk for conditions such as Spaceflight Associated Neuro-ocular Syndrome [SANS], radiation-induced cancer, aerobic fitness decrease, etc., 2) deploying targeted countermeasures before problems develop, and 3) reducing in-mission medical emergencies through better prediction and prevention.";
        attribute :>> benefitStatement = "Understanding each individual crew member's risks and needs will optimize limited in-mission resources and maximize the return on medical monitoring and countermeasures.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Operational Performance: Major");
        attribute :>> priorityLists = ("Mars", "Moon Base");
    }
    concern <'DN-039 L'> 'Regolith tribology on common space materials' : DataGap {
        doc /* Characterize tribological properties of lunar regolith and measure abrasive wear on engineering materials from repeated operational interactions. Includes wear from wheeled/tracked mobility systems, excavation tools, and ISRU processing equipment. Quantify how regolith properties (particle size, angularity, mineral composition, compaction) correlate with wear rates under realistic operational conditions. Distinguish between pristine and disturbed regolith effects. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 3;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar South Pole");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Measure angle of repose, friction angle, and abrasiveness as a function of regolith type, compaction, and location. Measure wear rates on engineering materials (metals, composites, elastomers, coatings) through rolling contact (wheels/treads), sliding contact (excavation blades), and grinding/processing contact (ISRU equipment). Correlate wear with regolith particle size distribution, angularity, morphology, mineral composition, hardness, bulk density, and compaction state. Test at operational speeds and contact pressures. Compare pristine vs. disturbed regolith. Measure regolith property changes with repeated disturbance. Vertical resolution to 50 cm depth, horizontal spacing 10-50 m.";
        attribute :>> currentState = "DSNE relies on limited Apollo equatorial data and simulant testing. No systematic tribological testing or in-situ wear measurements at South Pole. Apollo provided qualitative observations of regolith abrasiveness but not quantitative wear rates under controlled conditions. Simulants don't replicate actual lunar regolith angularity, surface chemistry, or space weathering effects. Spatial, depth, and terrain-type variations poorly constrained. Conservative design assumptions required due to uncertainty.";
        attribute :>> impactStatement = "Uncertainty in regolith tribological properties and wear rates threatens mobility system reliability, ISRU equipment lifetime, and excavation system performance. Underestimating wear could strand crew/assets or halt critical resource production. Overcompensating adds prohibitive mass. Lunar regolith's extreme angularity, variable hardness, and unique properties cannot be fully replicated terrestrially. South Pole regolith may differ from Apollo sites (PSRs, volatiles, thermal history). Uncertainty impacts mission duration, maintenance schedules, and crew safety.";
        attribute :>> benefitStatement = "Enables accurate lifetime predictions and design optimization, reducing mass penalties from excessive safety factors. Supports site selection based on favorable regolith properties. Predictive models can extrapolate to other locations via remote sensing correlation. Informs operational strategies (path planning, site preparation). Critical for ISRU material handling system design. Enables realistic traverse planning and maintenance scheduling. Supports autonomous system development and construction operations modeling.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Operational Performance: Major", "Architecture Analysis: Moderate", "Technology Development: Major");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-040 L'> 'Optical properties of lunar regolith and dust' : DataGap {
        doc /* Characterize the optical properties of lunar dust and regolith, and measure how dust contamination affects the optical performance of materials and surfaces critical to lunar operations. Includes emittance, reflectance, opacity, and absorptance of dust particles and regolith surfaces. Characterize how sensors relying on reflected sunlight, active IR signals, LIDAR, and radar interact with dust and regolith surfaces under varying conditions. Measure degradation of optical properties on solar cells, radiators, thermal surfaces, optical sensors, and windows due to dust accumulation */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 2;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar Surface");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Measure emittance, reflectance (at various wavelengths including visible, IR, LIDAR, and radar), opacity, and absorptance of lunar dust and regolith in-situ under varying illumination and thermal conditions. Measure how varying levels of dust contamination (quantified as surface loading in mg/cm²) affect the effective emittance and absorptance of common spacecraft materials including solar cell surfaces, radiator surfaces, thermal control coatings, optical sensor windows, camera lenses, and LIDAR/radar apertures. Characterize regolith and dust reflectance properties affecting passive optical sensors (cameras, star trackers) and active sensing systems (LIDAR, radar, IR ranging). Test under lunar environmental conditions (sunlit, shaded, PSRs, thermal cycling). Correlate optical property changes with dust loading levels, particle size distribution, regolith composition, and environmental conditions.";
        attribute :>> currentState = "Apollo missions documented qualitative dust adhesion but did not systematically measure optical properties or quantify performance degradation as a function of contamination level. Some Apollo samples analyzed for reflectance in laboratory settings, but in-situ optical measurements under actual lunar illumination and thermal conditions have not been performed. Orbital reflectance data (Clementine, LRO) provides regional-scale regolith reflectance but lacks resolution for local surface variations and dust vs. regolith distinction. Dust optical models rely on laboratory measurements of returned samples and simulants, which may not capture effects of actual lunar environment (UV exposure, charging, thermal cycling). No data exists for South Pole dust/regolith optical properties, which may differ from equatorial sites. Sensor performance models (LIDAR return strength, camera exposure settings, radar backscatter) rely on assumed optical properties with limited ground truth.";
        attribute :>> impactStatement = "Uncertainty in dust and regolith optical properties threatens performance of power systems, thermal control, navigation sensors, and robotic perception systems. Solar arrays degrade from dust accumulation reducing power output. Radiators and thermal surfaces fail if dust alters emittance. Optical sensors (cameras, LIDAR, star trackers, radar) require accurate models of surface reflectance for navigation, hazard detection, and terrain mapping; incorrect assumptions degrade performance or cause failures. LIDAR range-finding and terrain-relative navigation depend on surface reflectance at specific wavelengths. Radar systems for subsurface sensing require accurate surface backscatter models. Without quantitative data, designers must oversize systems or accept higher failure risk. South Pole optical properties may differ significantly due to composition, volatile content, or lighting geometry.";
        attribute :>> benefitStatement = "Enables LIDAR and radar system design with validated return signal strength predictions. Supports autonomous mobility and robotic perception system development. Improves sensor performance predictions for cameras, LIDAR, radar, and star trackers operating in actual lunar optical environment. Enables optimization of sensor settings (exposure, gain, power) for varying regolith/dust conditions. Informs operational planning including power management, sensor operation strategies, and cleaning schedules. Enables accurate prediction of solar array degradation, informing power system sizing and dust mitigation requirements. Supports thermal control design with validated emittance models. Supports development of dust-resistant coatings and materials. Informs terrain-relative navigation algorithm development with accurate surface reflectance models.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Operational Performance: Major", "Architecture Analysis: Moderate", "Technology Development: Major");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-041 L'> 'Spacecraft vulnerability to micrometeoroid and debris impacts at lunar velocities' : DataGap {
        doc /* Characterize spacecraft structure vulnerability to micrometeoroid and debris impacts at lunar-relevant velocities (1-2 km/s, sub-hypervelocity). Develop ballistic limit equations for typical spacecraft materials and shielding configurations at these impact speeds to enable accurate risk assessment and shielding design for orbital and surface assets. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 2;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Lunar Surface");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Measure penetration depth, damage characteristics, and failure modes of spacecraft structures (pressure vessels, thermal blankets, solar arrays, radiators, windows) subjected to impacts at 1-2 km/s and low incidence angles (<20°). Test range of impactor sizes, materials, and densities representative of natural micrometeoroids and man-made debris. Develop ballistic limit equations (critical particle size vs. impact velocity for penetration) for typical spacecraft materials at sub-hypervelocity speeds. Characterize differences in damage mechanisms compared to hypervelocity (LEO) impacts.";
        attribute :>> currentState = "Extensive ballistic limit data exists for hypervelocity impacts (~7-8 km/s) typical of LEO, but minimal data for sub-hypervelocity (1-2 km/s) impacts typical of lunar orbit. Impact physics differs significantly at lower velocities (reduced vaporization, increased mechanical penetration and spalling). Current shielding designs extrapolate from LEO data, introducing uncertainty. Apollo spacecraft had limited MMOD damage but systematic testing was not performed. Modern spacecraft materials and multi-layer insulation configurations lack validated ballistic limits at lunar velocities.";
        attribute :>> impactStatement = "Spacecraft shielding designed using LEO-derived ballistic limits may significantly under- or over-predict penetration risk at lunar velocities, threatening crew safety and mission success or adding unnecessary mass penalties. Impact damage mechanisms differ at sub-hypervelocity speeds; extrapolation from LEO data is unreliable. Critical systems (pressure vessels, propellant tanks, avionics) require accurate protection. Uncertainty forces conservative over-design or acceptance of unknown risk.";
        attribute :>> benefitStatement = "Validated ballistic limit equations enable optimized shielding design, balancing mass and protection. Reduces over-design penalties while ensuring adequate protection. Supports accurate risk assessments for orbital and surface assets. Informs material selection and shielding configuration development. Enables confident design of long-duration orbital infrastructure (Gateway) and surface habitats.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Architecture Analysis: Moderate", "Technology Development: Major");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-042 L'> 'High-fidelity lunar gravity field measurements' : DataGap {
        doc /* Measure lunar gravitational potential with sufficient fidelity to enable long-term accurate orbit propagation and extremely low altitude (<25 km) orbital operations. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 2;
        attribute :>> destinations = ("Moon");
        attribute :>> location = ("Moon");
        attribute :>> dataType = ("Remote Sensing");
        attribute :>> targetMeasurement = "Gravitational potential measurements sufficient to enable multi-year orbit propagation accuracy for debris mitigation and disposal planning, and to support sustained flight in orbits below 25 km altitude. Develop computationally efficient on-board gravity model.";
        attribute :>> currentState = "GRAIL mission provided high-resolution gravity field data. Uncertainty exists whether current models provide sufficient fidelity for very low altitude (<25 km) long-duration orbits or multi-year propagation accuracy needed for operational traffic management. Current spherical harmonic models computationally expensive for real-time on-board use.";
        attribute :>> impactStatement = "Insufficient gravity field fidelity risks collision for low-altitude orbits or long-term orbital assets. Inaccurate propagation complicates debris mitigation and disposal planning. Computationally intensive models prevent real-time on-board orbit determination.";
        attribute :>> benefitStatement = "Enables safe low-altitude orbital operations and accurate long-term orbit predictions. Supports orbital traffic management and debris mitigation. Efficient on-board models enable autonomous navigation.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Operational Performance: Major", "Architecture Analysis: Moderate");
        attribute :>> priorityLists = ("Moon Base");
    }
    concern <'DN-043 M'> 'Terrain maps for positioning and navigation on Mars' : DataGap {
        doc /* Produce high resolution terrain maps at local scale for sites of interest for human exploration that can be integrated into positioning and navigation tools to be used during flight. Show how terrain features change the illumination conditions on the surface (shadows) at different times of day and how terrain features may change over time due to natural processes, such as weathering. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 4;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars");
        attribute :>> dataType = ("Remote Sensing", "Post Processing");
        attribute :>> targetMeasurement = "Products should predict how the surface will appear during a mission, including shadowing patterns at different times of day and how terrain features may have changed due to weathering effects, from various angles such as descent and from the surface.";
        attribute :>> currentState = "Mars Reconnaissance Orbiter (MRO) has been operating for over two decades and captured high resolution imagery across the majority of the surface. The High Resolution Imaging Science Experiment (HiRISE) has captured up to 30 cm/pixel resolution stereo imagery at select sites of interest. Global digital elevation maps are publicly available. ";
        attribute :>> impactStatement = "Human landing site selection relies on a deep understanding of terrain, illumination, and hazards. Without consistent processing and analysis tools, individual teams continue to rely on disparate custom workflows, creating inefficiencies and gaps when integrating imagery, topography, lighting models, error characterization, ray‑tracing, and flight‑mechanics products.";
        attribute :>> benefitStatement = "Enables standardized, mission-ready tools for handling imagery, topography, illumination, shadows, error characterization, and trajectory integration streamline analysis across teams, reducing duplicated effort and improving consistency and reliability. Provides insight into dust movement, erosion, and environmental hazards relevant to crew safety and infrastructure durability.";
        attribute :>> impactDrivers = ("Operational Performance: Moderate");
        attribute :>> benefitDrivers = ("Scientific Advancement: Moderate", "Architecture Analysis: Major");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-044 M'> 'In situ measurements of the electrical properties of Martian rocks and regolith' : DataGap {
        doc /* Conduct in situ analyses of rock and regolith electrical properties, including bulk conductivity, dielectric constant, loss tangent, and magnetic permeability. Assess across different terrains/rock types (e.g., volcanic, sedimentary) and latitudes to account for differences in mineralogy, structure, and ice abundance, and dust cover that could impact these properties. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 5;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars Surface");
        attribute :>> dataType = ("Direct Sensing", "Sample Return");
        attribute :>> targetMeasurement = "Measure conductivity differences between two rods in ground (dielectric constant and loss tangent could be measured from returned sample). Measure particle size range, electrostatic properties, and chemical properties for impact on human systems.";
        attribute :>> currentState = "A few missions have obtained measurements of electrical properties, including the Insight (equatorial) & Phoenix (polar) landers - conductivity lower limit resistivity of 5e6 ohm m; and the Zhurong rover - dielectric constant, loss tangent using GPR (RoPeR). Orbital GPR measurements are available at larger scales.";
        attribute :>> impactStatement = "The electrical properties of Martian regolith and rocks must be fully understood to evaluate potential charging hazards and communications impacts, such as radio frequency propagation. Absence increases uncertainty for crew risk, planetary protection, system design, conops and procedure development (e.g., ingress/egress), habitation system development, EVA suit development, planetary protection risk assessment, and developing more accurate regolith simulant for testing and training purposes.";
        attribute :>> benefitStatement = "Evaluations of regolith and rock electrical properties will inform charging models for hardware on the Martian surface, provide guidance for communications architecture, and inform many other system designs, including human systems.  While it may be possible to design around limitations in our current understanding due to lack of data, the cost will likely be in human risk/safety as well as potential costs given the variability across different Martian terrains and associated uncertainty.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Architecture Analysis: Moderate");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-045 M'> 'In situ measurements of electrostatic charging effects by Martian atmospheric dust (natural tribocharging)' : DataGap {
        doc /* Measure the electrostatic charge produced from interactions between small airborne dust particles in the Martian atmosphere, particularly in dust devils, to inform charging effects during EDL and surface operations. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 5;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars Surface");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Charge distribution as a function of charge on each grain. Observations should be taken at day and night to account for solar effects. ";
        attribute :>> currentState = "No direct measurements. \"Mini-lightning\" or instances of triboelectric charging captured by Perseverance SuperCam microphone";
        attribute :>> impactStatement = "Dust charging in the Martian atmosphere is unconstrained. Charging of individual dust grains, and the subsequent charge that they impart on landers or surface assets, could be detrimental to electronics, enhance dust accumulation, or pose a safety hazard. Uncertain dust accumulation on seals, connectors, and mating/docking systems increases risk for ingress/egress operations and planetary protection.";
        attribute :>> benefitStatement = "Measurements of dust charging would inform asset design and provide information on dust mitigation needed to ensure successful continuous system operation and safe human interactions.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Technology Development: Moderate");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-046 M'> 'Characterization of airborne dust particle shape and size distribution in the Martian atmosphere' : DataGap {
        doc /* Evaluate the typical shape and size of dust particles that become suspended in the Martian atmosphere. Characterizing typical Martian dust properties enhances our understanding of how Martian dust will interact with surface assets, especially seals, connectors, and mating/docking systems. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 5;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars Atmosphere");
        attribute :>> dataType = ("Direct Sensing", "Sample Return");
        attribute :>> targetMeasurement = "Microscope observations (micron-scale) of grains, collected from air or from particles settled on a horizontal surface. Small sample size needed (a few grams). ";
        attribute :>> currentState = "Inferences about shape/size have been made by Curiosity and InSight based on camera obscuration, and from erosional and lofting process physics. Microscopic imagers MI (MERS), MAHLI (MSL), and OM (Phoenix) have been able to resolve grains down to ~10um, but these small grains are mixed with soils. No analysis exclusively of \"airborne\" dust. Phoenix's Atomic Force Microscope is the only instrument that has shape data of dust grains. ";
        attribute :>> impactStatement = "Martian dust that is able to be lofted will interact with virtually every exploration element from decent/ascent to surface operations, through dust storms, dust settling, and vortex events (dust devils). Martian dust fundamentally differs from lunar dust due to distinct geological processes operating on the particles, thus its physical properties must be characterized to fully understand its effects on design. Lack of data increases uncertainty for crew risk, planetary protection, and procedure development for ingress/egress operations.";
        attribute :>> benefitStatement = "Data on airborne dust shape and size distribution will provide valuable inputs into soil analogs for design testing, models for dust dynamics during landing, and increase the resiliency of surface assets through dust mitigation strategies. Data would enhance habitat system design and improve regolith simulant accuracy.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Technology Development: Moderate");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-047 M'> 'In situ measurements of Mars subsurface temperature and interior heat flux' : DataGap {
        doc /* Measure the subsurface temperature within the upper few meters of the surface to inform models on interior heat flux and provide typical thermal ranges that may be encountered during surface operations. Measurements should be made across diverse terrains to fully characterize the subsurface thermal environment. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 5;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars Surface");
        attribute :>> dataType = ("Direct Sensing", "Direct Monitoring");
        attribute :>> targetMeasurement = "Subsurface temperature ideally to a depth of 1-3 m. Measurements should be taken over at least one Martian year to assess diurnal and seasonal variation. Measurements should be collected from at least one equatorial and one high-latitude location, and/or at least on in a highlands location and one in a lowlands location. Measure conductivity and heat capacity as a function of depth.";
        attribute :>> currentState = "InSight had a heat flow probe (HP3). It was situated equatorially at the dichotomy boundary. It was able to measure down to ~30 cm for ~1 Martian year. No other subsurface temperature measurements exist. ";
        attribute :>> impactStatement = "Given the lack of subsurface temperature data, our understanding of this environment is derived indirectly from model and thus it's influence on human exploration is not well constrained. Potential impacts include unknown dynamics during plume surface interactions, or design constraints for habitats and other infrastructure that may require excavation. ";
        attribute :>> benefitStatement = "This data will inform thermal models of near-surface temperature behavior and large-scale heat flux models, which could be applied to predict the thermal environment at future landing sites. This will improve asset design and operations. Better PSI modelling will also improve landing and safety";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Scientific Advancement: Moderate");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-048 M'> 'Global assessment of Martian seismic activity' : DataGap {
        doc /* Conduct sustained monitoring of seismic activity on Mars from multiple globally-distributed stations to better constrain the frequency, magnitude, and duration of marsquakes. Identify activity centers or features from which quakes originate. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 5;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars Surface");
        attribute :>> dataType = ("Direct Monitoring");
        attribute :>> targetMeasurement = "Measure seismic amplitudes and attenuation as a function of frequency, across a wide range of frequencies. Additionally, measure event duration and the number of seismic events. Monitoring of seismic events should occur at  least three geographically diverse locations across Mars (including at least one equatorial and one high-latitude site, and representation of both highlands and lowlands terrain) for precise triangulation of event centers and to minimize effects of the core's shadow zone. Measurements should span at least one Martian year to capture seasonal variations in seismic activity.";
        attribute :>> currentState = "InSight had a seismometer (SEIS). It operated for ~2 Martian years and recorded +1000 events. It was able to identify a seismically active region with some uncertainties, but could not survey the entire planet (e.g. near Tharsis) due to the blocking of waves by the core (shadow zone). ";
        attribute :>> impactStatement = "Data from InSight shows that Mars is seismically active, with the strongest so far recorded at magnitude 4.7. This has implications for surface asset stability such as landers and habitats, especially those that will remain for longer periods of time.  ";
        attribute :>> benefitStatement = "Understanding the magnitude and frequency of larger quakes provides insight for designing robust surface assets. Better characterizing the most seismically active regions, such as near large rifts and volcanoes, will aid in site selection and safety assessments.  ";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Scientific Advancement: Major");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-049 M'> 'Mars exploration site regolith elemental and mineral composition' : DataGap {
        doc /* Characterize site-specific and depth-resolved mineralogical and elemental composition of the region to be explored, including regolith and rocks to support ISRU, site/mission planning, and science operations planning. A series of in situ measurements should be taken at multiple locations within the exploration area to investigate the horizontal and vertical variability of elemental and chemical composition. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 4;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars Surface");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Elemental and mineral composition of bulk rocks and mineral grains where possible, as well as relative abundances of regolith constituent components (to resolution of 0.1 wt%) over various locations and with depth. ";
        attribute :>> currentState = "Mineral composition measurements have been performed on multiple Mars landers and rovers at a variety of surface sites. Global dust composition has been characterized by Curiosity but limited by grain size. Abundant spectroscopy data has been captured from orbit.";
        attribute :>> impactStatement = "While the composition of Mars regolith has been measured at various sites, there is a large variance in the elemental and mineralogical composition of regolith across the surface of Mars. Aspects tied to mineral hardness/density could impact terrain stability, metal content may impact electrostatic interactions, and effective ISRU for critical minerals/metals would be limited. Inability to accurately anticipate or predict chemical reactions between elements or compounds in Martian regolith and surfaces or environments.";
        attribute :>> benefitStatement = "A better understanding of the chemical composition at Mars exploration sites would enable tighter constraints on regolith properties and critical mineral abundances. Will inform material selection to prevent or mitigate chemical reactivity effects between regolith and surface assets. A wider variety of regolith compositional data across the surface of Mars would support science outcomes.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate", "Resource Exploration: Moderate");
        attribute :>> benefitDrivers = ("Scientific Advancement: Major", "Architecture Analysis: Moderate");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-050 M'> 'Martian dust adhesion and cohesion properties on spacecraft materials' : DataGap {
        doc /* Characterize the tendency of Martian dust to adhere to spacecraft materials, including EVA suit materials, and cohere to itself under varied environmental conditions to inform dust accumulation predictions and mitigation strategies. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 5;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars Surface");
        attribute :>> dataType = ("Direct Monitoring");
        attribute :>> targetMeasurement = "Adhesive force of Martian dust on common spacecraft materials (metals, polymers, glass, thermal control surfaces) under varied environmental conditions (illuminated, shaded, pressurized). Cohesive force of dust particles to each other. Dust loading (mg/cm²) on horizontal and vertical surfaces over time. Thickness of dust accumulation on materials. Tendency of dust to accumulate in orifices, gaps, seals, and linear interfaces of various sizes.";
        attribute :>> currentState = "Modeling of van der Waals adhesion forces are estimated to range from 5 to 150 nN for Martian dust. Larger particles are likely heavily impacted by electrostatic charges rather than adhesion. Triboelectric charge testing of JSC Mars-1 dust simulate, indicates that 5 kV/m electric fields may be produced in a dust Mars environment. These electrostatic charges may be accumulated when rovers traverse over the Martian soil, as indicated by the Abrasion Experiment on the Pathfinder Sojourner Rover. Adhesion studies performed by Perko (1998) indicate that electrostatic charging to 100 V can cause dust adhesion forces as high a 1 μN. Because the mineral strength of Martian regolith is higher than the adhesion forces, vibrational and mechanical dust removal techniques are not feasible to remove highly charged particles.  Geotechnical properties of Martian regolith were collected by the InSight lander which landed in Elysium Planitia, primarily from the HP3 instrument, which drilled several meters into the Martian surface, and studied thermal and mechanical properties of Mars. MSL and Mars 2020, both have high resolution cameras and instrumentation to measure the chemical composition of regolith, which can be used to model adhesive and cohesive forces.";
        attribute :>> impactStatement = "Dust accumulation on seals, connectors, docking/mating interfaces, solar arrays, radiators, and optical surfaces creates operational risks including reduced power generation, thermal control degradation, contamination during ingress/egress, planetary protection violations, and mechanism failures. Uncertainty in dust adhesion properties increases design margins and mass for dust mitigation systems.";
        attribute :>> benefitStatement = "Quantifying dust adhesion and cohesion enables accurate prediction of dust loading on critical surfaces, informing targeted dust mitigation strategies, seal designs, and operational procedures. Reduces design uncertainty and mass penalties while improving reliability of solar power systems, thermal control, and crew interfaces.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Technology Development: Major");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-051 M'> 'Martian dust abrasive properties and mechanical wear on spacecraft materials' : DataGap {
        doc /* Characterize the abrasive and mechanical wear properties of Martian dust on spacecraft materials and mechanisms to inform design of seals, bearings, joints, and EVA suits for long-duration operations. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 5;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars Surface");
        attribute :>> dataType = ("Direct Monitoring");
        attribute :>> targetMeasurement = "Wear rates of common spacecraft materials (seals, bearings, fabrics, coatings) exposed to Martian dust under various interface types (oscillating, rolling, sliding). Particle size of dust able to penetrate seals and filters. Quantity of dust intrusion into moving mechanical assemblies. Material properties of dust particles (hardness, yield strength, angularity, 3D geometry). Abrasiveness of dust mixed with water or other fluids.";
        attribute :>> currentState = "Wind tunnel experiments indicate that above 89 m/s, dust laden wind begins to abrade and impact solar transmittance by up to 5 %. The Viking mission noted no lens abrasion. Hypervelocity impacts showed no impact to radiator efficiency due to abrasion.  MSL and Mars 2020, both have high resolution cameras and instrumentation to measure the chemical composition of regolith, which can be used to understand regolith shape, size, mass, and mineral hardness, which in conjunction with local wind speed and environmental conditions, can be used to model abrasion on a variety of spacecraft material.";
        attribute :>> impactStatement = "Dust abrasion differs from the expected properties of lunar dust due to expected erosion on Mars from wind and other environmental factors.  However, Martian dust will still degrade seals, bearings, mechanisms, EVA suit materials, and robotic joints, potentially causing failures during long-duration missions. Dust intrusion into mechanisms and habitats poses risks to crew safety, system reliability, and planetary protection. Insufficient characterization increases design margins and limits mission duration.";
        attribute :>> benefitStatement = "Understanding dust abrasive properties enables design of wear-resistant materials, effective seals, and appropriate maintenance intervals for mechanisms. Informs EVA suit design and operational limits. Reduces risk of premature failures and enables extended surface operations with confidence in system longevity.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Technology Development: Major");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-052 M'> 'Martian dust optical and thermal properties' : DataGap {
        doc /* Characterize the optical properties of Martian dust and its effects on thermal control surfaces, solar arrays, windows, and optical instruments to inform thermal management and power system designs. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 5;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars Surface");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Emittance, absorptance, reflectance, and opacity of Martian dust across relevant wavelengths (UV, visible, IR). Effect of varying dust contamination levels (mg/cm²) on effective emittance and absorptance of common thermal control surfaces, solar cell materials, windows, and optical coatings. Spectral properties of dust as a function of particle size and composition.";
        attribute :>> currentState = "Normal Array Measurements from the Pathfinder rover (independent from rover motion) indicate a 0.28 % per day performance loss due to solar obscuration from dust. Theoretical calculations from Landis and Jenkins (1997) indicate that best case, solar obscuration is ~0.018 % at best to 2.2 % at worst (during local dust storm). Orbital and rover instrumentation on a variety of NASA assets can be used to understand optical properties of Martian regolith. High resolution imagery and chemical composition measurement taken from the Mars Reconnaissance Orbiter (MRO) and thermal emissivity measurements on Mars Global Survey (MGS), can be used to monitor and model lofted dust opacity in the atmosphere and thermal properties of dust in the atmosphere on  the surface (e.g., thermal inertia cycles).";
        attribute :>> impactStatement = "Dust accumulation on solar arrays reduces power generation; dust on radiators degrades thermal control; dust on windows and optical instruments impairs visibility and sensor performance. Global dust storms can persist for months, making optical property degradation a mission-critical concern. Uncertainty in dust optical effects increases power system oversizing and thermal control margins.";
        attribute :>> benefitStatement = "Quantifying dust optical properties enables accurate prediction of solar array performance degradation, thermal control system effectiveness, and optical instrument contamination over mission duration. Informs dust mitigation strategies, cleaning schedules, and design margins. Critical for sizing power and thermal systems appropriately for Mars's dust environment, including global storm scenarios.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Technology Development: Major");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-053 M'> 'Martian airborne dust settling and deposition rates' : DataGap {
        doc /* Characterize the settling rates of airborne Martian dust under typical atmospheric conditions and the rate of dust deposition onto surfaces to inform operational planning following dust storms and landing events. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 5;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars Surface");
        attribute :>> dataType = ("Direct Monitoring");
        attribute :>> targetMeasurement = "Settling velocity of dust particles as a function of particle size and atmospheric conditions (pressure, temperature, winds). Rate of dust deposition (mg/cm²/day) onto horizontal and vertical surfaces following dust storms, dust devils, and plume-surface interaction events. Duration for dust to settle to specified concentrations after lofting events. Quantity and rate of dust migration to and from various surface materials and geometries.";
        attribute :>> currentState = "Dust is transported via atmospheric settling, dust storms, dust devils, near surface saltation, and artificial human/robotic disturbances of regolith. Atmospheric settling is a result of gravitation forces, vertical eddy mixing, and ice crystal nucleation and a resulting deposition rate of ~0.3 % per day use measured by the Pathfinder mission.  Dust accumulation and deposition rates have been studied on several landed/rover missions to Mars, where we have monitored dust accumulation on solar panels (e.g., InSight.) Orbital data can provide insight into dust settling and accumulation rates on a global scale. The Thermal Emission Spectrometer (TES) on the Mars Global Surveyor (MGS) provides thermal measurements that can be used to calculate sedimentation rates, calculating that 400 10^12 g of dust was transported globally in the atmosphere for a typical Mars year and that dust sedimentations cycle studies indicate 50 to 100 um of dust accumulation on the surface in certain locations (Valle Marineris or Meridiani Planum; Lopez-Cayuela, et al., 2024). The Rover Environmental Monitoring Station (REMS), ChemCam and Mastcam on the Curiosity Rover observations, have been used to characterize dust accumulation and lifting. The Mars Environmental Data Analyzer (MEDA) on Mars 2020 has also taken measurements of dust accumulation at it landing site, Jezero Crater.";
        attribute :>> impactStatement = "Uncertainty in dust settling rates affects operational planning following dust storms (when can EVA resume safely?), landing site selection (how long until dust from landing clears?), and assessment of contamination risks to science instruments and nearby assets. Inability to predict dust clearing times increases operational delays and safety margins.";
        attribute :>> benefitStatement = "Understanding dust settling rates enables accurate prediction of visibility restoration, contamination timelines, and safe operational windows following dust events. Informs scheduling of EVAs, robotic operations, and instrument deployments. Supports development of operational procedures that minimize dust exposure while maximizing mission productivity.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Technology Development: Major");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-054 M'> 'Surface radiation environment characterization across diverse Martian locations including Mars Orbit' : DataGap {
        doc /* Characterize the radiation environment at the Martian surface including galactic cosmic rays (GCR), solar energetic particle (SEP) events, and terrain shielding effects across diverse locations and throughout the solar cycle. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 4;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars");
        attribute :>> dataType = ("Direct Monitoring");
        attribute :>> targetMeasurement = "Dose rates and particle flux (GCR and SEP) measured continuously at the surface across diverse locations (varying latitude, longitude, altitude, and terrain types). Backscattered and secondary particles generated from surface bombardment. Radiation attenuation provided by terrain features (crater walls, cliffs, lava tubes). Variation in radiation exposure throughout the Martian day, seasonal cycles, and solar activity cycles. Spectral characterization of particle types and energies.";
        attribute :>> currentState = "Mars Science Laboratory's (Curiosity) Radiation Assessment Detector (RAD) measured cosmic ray and the energetic particle radiation environment on the surface on Mars, and subsequent dose and dose equivalent measurements have calculated from GCR and SEPs. These measurements, while taken over time, are limited to the location/traverse of the MSL rover (Gale Crater).";
        attribute :>> impactStatement = "Mars lacks a global magnetic field and has minimal atmospheric shielding, resulting in significant surface radiation exposure. Uncertainty in location-specific radiation levels affects crew exposure limits, habitat shielding requirements, EVA duration limits, and landing site selection. Insufficient data increases habitat mass for radiation protection and constrains operational flexibility.";
        attribute :>> benefitStatement = "Accurate characterization of surface radiation enables optimized habitat shielding design, identification of naturally shielded locations (reducing shielding mass requirements), informed crew exposure management, and confident EVA planning. Supports landing site selection that balances scientific objectives with crew safety. Validates radiation transport models for Mars, improving predictions for future mission sites.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Scientific Advancement: Major", "Technology Development: Moderate");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-055 M'> 'Martian environment effects on biological growth' : DataGap {
        doc /* Impact of the Martian environment on plant, animal, and microbial growth, physiology, and reproduction..

Characterize how the integrated Martian environment affects biology at the molecular, cellular, organismal, population, and ecosystem level. Considerations should be taken for multigenerational observation and sampling of model and small footprint organisms, and crop plants across various  locations on the Martian surface. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 4;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars");
        attribute :>> dataType = ("Direct Sensing", "Sample Return", "Human Assessment");
        attribute :>> targetMeasurement = "Evaluate the growth, development, and function of plant and animal models, and microbes during transit, landing, early exposure, and adaptation to the Martian environment, and determine when organisms have stabilized under Mars conditions. Acquire data on quantitative traits, population dynamics, biochemical markers, transcriptome, epigenome, proteome, and metabolome at selected time points of the organism's entire life cycle and over two or more generations.  Characterize human, plant, and built environment microbiome. Biofilm community composition in crop and human Mars habitats. Bioinformatics for data transfer, analysis, visualization, and archiving. ";
        attribute :>> currentState = "There is currently no data on how living systems respond and adapt to the Martian environment. Most of the data have been acquired on simulated environments, such as Martian regolith simulants, partial Mars gravity, and ground-based radiation facilities.";
        attribute :>> impactStatement = "The absence of data on how the integrated Martian environment and conditions during Mars transit affects biological processes will hinder our ability to support an enduring human presence on Mars. The foundational knowledge generated from filling this data gap will inform strategies to reduce human health risks. Technologies generated will  pave the way for  executing high-impact biological research on Mars.";
        attribute :>> benefitStatement = "Increased confidence in the production of fresh food, which will enable long-duration missions on the Martian surface. Space crops and other autotropic/heterotropic organisms  will reduce the need for food resupply from Earth. Increased understanding of how the Mars environment affects biological processes in ways not possible on human subjects, while mitigating/reducing risks to human health and performance.";
        attribute :>> impactDrivers = ("Technology Development: Moderate", "Scientific Advancement: Moderate");
        attribute :>> benefitDrivers = ("Risk Characterization: Moderate", "Operational Performance: Moderate");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-056 M'> 'Integration of crops into the physical-chemical architecture of life support systems.' : DataGap {
        doc /* Plants and crops will be a critical component of bioregenerative life support systems to support the enduring presence of humans on Mars. However, space crop production systems must be validated in the integrated Martian environment before becoming a part of a life support system. Considerations on how crops affect physical-chemical life support components and crew mental well-being, health, and performance. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 4;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars");
        attribute :>> dataType = ("Direct Sensing", "Sample Return", "Human Assessment");
        attribute :>> targetMeasurement = "Characterize crop growth rates (shoot/root biomass) and seed germination. Acquire physiological measurements  including but not limited to, CO2 uptake, O2 generation, respiration, nutrient uptake rates, transpiration, harvest index, secondary metabolite levels/phytonutrients, and water use/recycling. Resource generation from human/crop wastes. ";
        attribute :>> currentState = "Individual components of crop production systems have been tested  in isolation, in the microgravity environment of the ISS, and ground-based simulators. Data on functionality within an integrated life support system  and performance/validation of space crop subsystems on the Martian surface is missing. ";
        attribute :>> impactStatement = "Lack of data on space crop subsystem integration can lead to suboptimal performance of life support systems and inability to meet food and nutritional needs of the crew. ";
        attribute :>> benefitStatement = "Integrating crops and other photosynthetic organisms into life support systems will provide fresh food components to crew diet, enhance crew mental health and well-being, and help in habitat air revitalization and water purification.";
        attribute :>> impactDrivers = ("Technology Development: Moderate", "Scientific Advancement: Moderate");
        attribute :>> benefitDrivers = ("Risk Characterization: Moderate", "Operational Performance: Moderate");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-057 M'> 'Impact of the Martian environment on biological processes.' : DataGap {
        doc /* Increase understanding of how the Mars environment affects biological processes in ways not possible to ascertain on human subjects, while mitigating/reducing risks to human health and performance. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 4;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars");
        attribute :>> dataType = ("Direct Sensing", "Sample Return", "Human Assessment");
        attribute :>> targetMeasurement = "Characterize responses biological, cellular, molecular, responses for human and animal living organisms in the Martian partial gravity environment. Acquire physiological measurements that can be tied to human health. ";
        attribute :>> currentState = "Individual projects have investigated biological processes in microgravity on ISS as well as ground analogs. However, there is insufficient data to translate that knowledge to a partial gravity environment like Mars. ";
        attribute :>> impactStatement = "The absence of data on how partial gravity, particularly the Martian environment, affects biological processes will hinder our ability to support initial missions as well as longer term human presence on Mars. The foundational knowledge generated from filling this data gap will inform strategies to reduce human health risks. Technologies generated will  pave the way for  executing high-impact biological research on Mars.";
        attribute :>> benefitStatement = "Increased understanding of how the Mars environment affects biological processes in ways not possible using analog environments on Earth or the ISS. This work should use tools that enable science that is not possible to do on human subjects in an effort to mitigating/reducing risks to human health and performance.";
        attribute :>> impactDrivers = ("Technology Development: Moderate", "Scientific Advancement: Moderate");
        attribute :>> benefitDrivers = ("Risk Characterization: Moderate", "Operational Performance: Moderate");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-058 M'> 'Characterization of airborne dust particle composition' : DataGap {
        doc /* Characterize mineralogical and elemental composition of dust, both bulk and resolved in particles. Characterizing typical Martian dust properties enhances our understanding of how Martian dust will interact with surface assets, especially seals, connectors, and mating/docking systems. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 5;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars Surface");
        attribute :>> dataType = ("Direct Sensing", "Sample Return");
        attribute :>> targetMeasurement = "Bulk elemental and mineral composition of dust, as well as relative abundances of dust grain constituent components (to resolution of 0.1 wt%). ";
        attribute :>> currentState = "Global dust composition has been characterized by Curiosity but limited by grain size. Abundant spectroscopy data has been captured from orbit.";
        attribute :>> impactStatement = "Uncertainty in how dust will impact the integrity of seals, connectors, and docking interfaces of Mars surface assets. Additionally, lack of composition data will impact the design of ECLSS systems and filters to mitigate risk to crew.";
        attribute :>> benefitStatement = "Additional understanding of the weathering process on the surface of Mars and mineralogical evolution over time.";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Scientific Advancement: Moderate", "Architecture Analysis: Moderate");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-059 M'> 'Transport pathways for contaminants' : DataGap {
        doc /* Characterize Mars localized and global transport events to relevant levels that would impact microbe associated particles (micron size particles). Specific needs are identified for surface–atmosphere processes that move sand and raise dust and global dust storm phenomenon. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 5;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars Atmosphere");
        attribute :>> dataType = ("Direct Sensing");
        attribute :>> targetMeasurement = "Measure air pressure, air temperature, ground temperature within +/- 1 K once per hour, 3D wind profile, humidity, total dust opacity within =/- 0.03, downwell solar flux, dust size and concentrations +/- 0.05 M, dust saltation mass flux  +/- 10μm, 1m/s. All measurements should be taken in at least six 1 hour periods per sol with a sampling frequency of at least 4 hz.";
        attribute :>> currentState = "Orbital observations show dust storms can loft dust across the surface of Mars over long distances. Mars dust particles are large enough to encapsulate bacterial spores, potentially shielding and transporting them. Lack of direct experimental data on viability of microbes embedded in Mars‑like dust during transport.";
        attribute :>> impactStatement = "Data needed to support key performance based probability of contamination framework modeling parameters for transport and feasibility of a terrestrial based contaminate being transported on the Martian surface both locally and globally. Knowing meteorological parameters and dust characterization to the fidelity needed to generate meaningful transport models from the perspective of PP to predict dust transport ";
        attribute :>> benefitStatement = "Understanding the potential transport of contaminants in the Martian environment is key to determining the risk of harmful contamination that could affect scientific investigations of Mars and enable exploration of sensitive areas while preserving scientific return";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Scientific Advancement: Moderate", "Architecture Analysis: Moderate");
        attribute :>> priorityLists = ("Mars");
    }
    concern <'DN-060 M'> 'Characterization of surface biocidal effects for terrestrial life' : DataGap {
        doc /* Characterize the surface biocidal effects to understand the viability and persistence of terrestrial microorganisms including UV/radiation exposure, temperature, desiccation, water activity, and other parameters identified by NASEM limits of terrestrial life workshop. */
        @Source { document = "Architecture-Driven Data Gaps (2026)"; }
        attribute :>> tier = 4;
        attribute :>> destinations = ("Mars");
        attribute :>> location = ("Mars Surface");
        attribute :>> dataType = ("Direct Monitoring");
        attribute :>> targetMeasurement = "Measure surface UV flux in at least six 1 hour periods per sol (Sampling frequency > 4Hz). Measure UV attenuation by dust obscuration, temperature, seasonal/diurnal temperature and water availability. ";
        attribute :>> currentState = "Laboratory simulations show that UV on Mars is the dominant biocidal factor, capable of reducing microbial loads by 6 orders of magnitude under clear‑sky conditions within hours. UV exposure is highly sensitive to dust, shadows, micro‑terrain, but current datasets do not resolve these small‑scale variabilities. Lack of direct in situ data on UV attenuation by dust coatings, aggregates, or biofilms on real spacecraft surfaces.";
        attribute :>> impactStatement = "Data needed to support key performance based probability of contamination framework modeling parameters for survivability. Given that UV is a key biocidal impact on the Martian surface for terrestrial biology having this parameter defined and uncertainties mitigated will be necessary. Known survival parameters of a subset of terrestrial organisms helps to reduce the contamination threat at the landing site region ";
        attribute :>> benefitStatement = "Understanding the biocidal effects of the Martian environment on terrestrial microorganisms is key to determining the risk of harmful contamination that could affect scientific investigations of Mars and enable exploration of sensitive areas while preserving scientific return";
        attribute :>> impactDrivers = ("Risk Characterization: Moderate");
        attribute :>> benefitDrivers = ("Scientific Advancement: Major", "Architecture Analysis: Moderate");
        attribute :>> priorityLists = ("Mars");
    }

}
