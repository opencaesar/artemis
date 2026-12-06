package Campaigns {
    private import ModelingMetadata::*;
    private import SEMethod::*;
    private import ADDTailoring::*;
    private import StakeholderExpectations::*;
    private import Taxonomy::*;
    private import ConOps::*;
    private import Functions::*;
    private import Elements::*;
    private import Gaps::*;
    private import Decisions::*;
    private import Discrepancies::*;
    private import Judgments::*;
    private import Traces::*;
    private import OperationalVision::*;
    private import Strategy::*;

    occurrence <'M-ARTEMIS-I'> 'Artemis I' : ArtemisMission {
        doc /* The first success of the Artemis campaign, in 2022: tested uncrewed transportation to and from cislunar space, supporting ground infrastructure, communications and tracking system, and more. Initial Artemis missions tested the Space Launch System rocket, Orion spacecraft, Exploration Ground Systems, and supporting mission systems. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Artemis Objectives > Artemis Missions"; quote = "its first success in 2022 with the Artemis I mission, which tested uncrewed transportation to and from cislunar space"; }
        attribute year = 2022;
        attribute crewed = false;
        ref part : 'SLS';
        ref part : 'ORION';
        ref part : 'EGS';
        attribute order = 1;
    }
    occurrence <'M-ARTEMIS-II'> 'Artemis II' : ArtemisMission {
        doc /* Transported crew to and from cislunar space, sending humans around the Moon for the first time since Apollo. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Artemis Objectives > Artemis Missions"; quote = "Artemis II transported crew to and from cislunar space, sending humans around the Moon for the first time since Apollo."; }
        attribute crewed = true;
        attribute order = 2;
    }
    occurrence <'M-LEO-RENDEZVOUS'> 'Rendezvous and docking of test landers and Orion in low Earth orbit' : ArtemisMission {
        doc /* A future mission type that will demonstrate rendezvous and docking of test landers and Orion in low Earth orbit. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Artemis Objectives > Artemis Missions"; quote = "Future missions will demonstrate rendezvous and docking of test landers and Orion in low Earth orbit"; }
        ref part : 'ORION';
        attribute order = 3;
    }
    occurrence <'M-HLS-UNCREWED-DEMO'> 'Uncrewed demonstration of human landing systems' : ArtemisMission {
        doc /* A future mission type that will demonstrate human landing systems uncrewed. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Artemis Objectives > Artemis Missions"; quote = "uncrewed demonstrations of human landing systems"; }
        attribute crewed = false;
        ref part : 'HLS';
        attribute order = 4;
    }
    occurrence <'M-CREWED-LANDING'> 'Crewed lunar landing and return to cislunar space' : ArtemisMission {
        doc /* A future mission type landing humans on the Moon (TH-2) and returning them to cislunar space; the Artemis campaign will land humans on the Moon, including at the Moon Base, as well as other potential destinations on the lunar surface. Future missions will test integrated operations between Orion, the Human Landing System and the Exploration Extravehicular Activity Systems, then use the combination to land humans on and explore the lunar surface. The nominal Artemis mission launches four crewmembers aboard Orion atop SLS; two descend in the Human Landing System to a South Pole site while two remain aboard Orion in lunar orbit; Exploration Ground Systems recovers crew, samples and the Orion crew module after splashdown. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Artemis Objectives > Artemis Missions"; quote = "landing humans on the Moon (TH-2) and returning them to cislunar space"; }
        attribute crewed = true;
        attribute crewSize = 4;
        attribute surfaceCrew = 2;
        ref part : 'SLS';
        ref part : 'ORION';
        ref part : 'HLS';
        ref part : 'XEVAS';
        ref part : 'EGS';
        attribute order = 5;
    }
    #About dependency from 'M-CREWED-LANDING' to 'CONOPS-ARTEMIS';
    occurrence <'M-SURFACE-EVA'> 'Realization of a surface EVA capability' : ArtemisMission {
        doc /* Future missions will realize a surface extravehicular activity (EVA) capability. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Artemis Objectives > Artemis Missions"; quote = "realizing a surface extravehicular activity (EVA) capability"; }
        attribute crewed = true;
        attribute order = 6;
    }
    occurrence <'M-UNCREWED-CARGO'> 'Uncrewed payload and cargo delivery' : ArtemisMission {
        doc /* A future mission type delivering payloads and cargo uncrewed. The crewed transport section names the Human-Class Delivery Lander as the uncrewed element that transports cargo and lunar surface elements to the lunar surface. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Artemis Objectives > Artemis Missions"; quote = "and uncrewed payload and cargo delivery"; }
        attribute crewed = false;
        attribute order = 7;
    }
    occurrence <'M-EXTENDED'> 'Extended Artemis missions using Moon Base infrastructure' : ArtemisMission {
        doc /* Future missions can extend surface stay durations and crew complements as the campaign evolves. As Moon Base infrastructure is emplaced, Artemis crewmembers will be able to use habitation and mobility systems and supporting services like expanded communications, logistics and power to explore farther and more rigorously. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Target State > Operational Vision"; quote = "Future missions can extend surface stay durations and crew complements as the Artemis campaign evolves"; }
        attribute crewed = true;
        attribute order = 8;
    }
    requirement <'MO-INTEGRATED-OPS'> 'Develop competence in integrated operations' : MissionObjective {
        doc /* A key objective of Artemis is developing competence, experience, and expertise in integrated operations in space and on the lunar surface, including operations by multiple commercial providers and international partners. Future missions will test integrated operations between Orion, the Human Landing System and the Exploration Extravehicular Activity Systems. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Artemis Objectives > Integrated Operations"; quote = "A key objective of Artemis is developing competence, experience, and expertise in integrated operations in space and on the lunar surface"; }
        attribute order = 1;
    }
    #About dependency from 'MO-INTEGRATED-OPS' to 'ORION';
    #About dependency from 'MO-INTEGRATED-OPS' to 'HLS';
    #About dependency from 'MO-INTEGRATED-OPS' to 'XEVAS';
    requirement <'MO-HUMAN-RATING'> 'Human ratings and human-centered design across the architecture' : MissionObjective {
        doc /* Artemis elements require human ratings and human-centered design across the entire architecture. Training, mission planning, safety and comfort, and general crew wellbeing are paramount to all crewed missions. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Artemis Objectives > Human Systems"; quote = "Artemis elements require human ratings and human-centered design across the entire architecture."; }
        attribute order = 2;
    }
    requirement <'MO-HUMAN-HEALTH'> 'Advance human health and performance research' : MissionObjective {
        doc /* Artemis is advancing human health and performance research, exploring how humans live and work in space and how the human body reacts to the deep space and lunar surface environments; essential for an enduring presence at the Moon Base and paving the way to Mars. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Artemis Objectives > Human Systems"; quote = "Artemis is also advancing cutting-edge human health and performance research"; }
        attribute order = 3;
    }
    requirement <'MO-SCI-SOUTH-POLE'> 'Understand chronology composition and structure of the South Pole region' : MissionObjective {
        doc /* Initial Artemis mission objective: exploring the lunar South Pole region to understand chronology, composition, and structure of this region of the Moon. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Artemis Objectives > Lunar and Planetary Science"; quote = "exploring the lunar South Pole region to understand chronology, composition, and structure of this region of the Moon"; }
        attribute order = 4;
    }
    requirement <'MO-SCI-PSR-VOLATILES'> 'Understand volatiles and environment of shallow PSRs' : MissionObjective {
        doc /* Initial Artemis mission objective: understanding volatile composition and the environment of shallow permanently shadowed regions near the lunar South Pole. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Artemis Objectives > Lunar and Planetary Science"; quote = "understanding volatile composition and the environment of shallow permanently shadowed regions near the lunar South Pole"; }
        attribute order = 5;
    }
    requirement <'MO-SCI-SUN-HISTORY'> 'Assess the history of the Sun preserved in lunar regolith' : MissionObjective {
        doc /* Initial Artemis mission objective: assessing the history of the Sun as preserved in lunar regolith. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Artemis Objectives > Lunar and Planetary Science"; quote = "assessing the history of the Sun as preserved in lunar regolith"; }
        attribute order = 6;
    }
    requirement <'MO-SCI-SPACE-WEATHER'> 'Characterize space weather dynamics for future forecasting' : MissionObjective {
        doc /* Initial Artemis mission objective: characterizing space weather dynamics to enable future forecasting capabilities. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Artemis Objectives > Lunar and Planetary Science"; quote = "characterizing space weather dynamics to enable future forecasting capabilities"; }
        attribute order = 7;
    }
    requirement <'MO-SCI-PARTIAL-GRAVITY'> 'Characterize biological and human responses to partial gravity' : MissionObjective {
        doc /* Initial Artemis mission objective: characterizing plant, model organism/systems, and human physiological responses in partial-gravity environments. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Artemis Objectives > Lunar and Planetary Science"; quote = "characterizing plant, model organism/systems, and human physiological responses in partial-gravity environments"; }
        attribute order = 8;
    }
    part <'SS-LCRNS-INITIAL'> 'LCRNS initial service' : 'LCRNS' {
        doc /* Initially, LCRNS will cover a service volume from 80° S to the South Pole of the Moon and up to 125 km altitude. One bidirectional S-band link, one simultaneous Ka-band return link, and a broadcast Augmented Forward Signal will support C&PNT services. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Elements and Assets > Communications and PNT > Networks Evolution"; quote = "Initially, LCRNS will cover a service volume from 80° S to the South Pole of the Moon and up to 125 km altitude."; }
        attribute coverageLatitude = 80 [SI::'°'] { doc /* at least */ }
        attribute coverageHemisphere = "south (80° S to the South Pole)";
        attribute altitude = 125 [SI::km] { doc /* at most */ }
        attribute sBandBidirectionalLinks = 1;
        attribute kaBandReturnLinks = 1;
        attribute augmentedForwardSignal = "broadcast";
        attribute order = 1;
    }
    #About dependency from 'SS-LCRNS-INITIAL' to 'LCRNS';
    part <'SS-LCRNS-EXPANDED'> 'LCRNS expanded service' : 'LCRNS' {
        doc /* As exploration progresses, LCRNS service will expand its service volume to 75° S and up to 200 km and include two bidirectional, simultaneous S-band and Ka-band links, as well as multiple Augmented Forward Signal links. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Elements and Assets > Communications and PNT > Networks Evolution"; quote = "LCRNS service will expand its service volume to 75° S and up to 200 km and include two bidirectional, simultaneous S-band and Ka-band links"; }
        attribute coverageLatitude = 75 [SI::'°'] { doc /* at least */ }
        attribute coverageHemisphere = "south (75° S to the South Pole)";
        attribute altitude = 200 [SI::km] { doc /* at most */ }
        attribute sBandKaBandBidirectionalLinks = 2;
        attribute augmentedForwardSignal = "multiple links";
        attribute order = 2;
    }
    #About dependency from 'SS-LCRNS-EXPANDED' to 'LCRNS';
    part <'SS-SURFACE-COMMS-LEGACY'> 'Surface-to-surface communications on legacy systems' {
        doc /* Surface-to-surface communications may initially rely on legacy systems (e.g., ultra-high frequency and Wi-Fi). */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Elements and Assets > Communications and PNT > Networks Evolution"; quote = "Surface-to-surface communications may initially rely on legacy systems (e.g., ultra-high frequency and Wi-Fi)."; }
        attribute technology = "UHF and Wi-Fi";
        attribute order = 1;
    }
    part <'SS-SURFACE-COMMS-3GPP'> 'Surface-to-surface communications on terrestrial standards' {
        doc /* NASA is leveraging terrestrial standards (e.g., 3GPP/5G) to increase mobility, positioning, and system capacity as Artemis missions continue. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Elements and Assets > Communications and PNT > Networks Evolution"; quote = "NASA is leveraging terrestrial standards (e.g., 3GPP/5G) to increase mobility, positioning, and system capacity"; }
        attribute technology = "3GPP/5G";
        attribute order = 2;
    }
    #About dependency from 'SS-SURFACE-COMMS-3GPP' to 'IS-3GPP';
    part <'SS-NSN'> 'Near Space Network service reach' : 'SCAN' {
        doc /* The Near Space Network, a SCaN subnet, comprises geographically distributed ground stations and space relay assets operated by NASA and government, industry and international partners, and provides services out to two million kilometers from Earth. Through the commercial services contract it is contracting commercial providers for cislunar C&PNT; its LCRNS project validates commercial lunar relay services. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Elements and Assets > Communications and PNT > Networks Overview"; quote = "The Near Space Network provides services out to two million kilometers from Earth"; }
        attribute serviceRange = 2000000 [SI::km] { doc /* at most */ }
    }
    #About dependency from 'SS-NSN' to 'SCAN';
    #About dependency from 'SS-NSN' to 'LCRNS';
    part <'SS-DSN'> 'Deep Space Network ground sites' : 'SCAN' {
        doc /* The Deep Space Network, a SCaN subnet, comprises three facilities around the globe approximately 120 degrees apart in longitude (Goldstone California; Madrid Spain; Canberra Australia) with large diameter antennas supporting missions throughout the solar system including at the Moon and Mars. It supports the Mars Communications Relay Network and will support the first human missions to Mars. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Elements and Assets > Communications and PNT > Networks Overview"; quote = "The Deep Space Network comprises three facilities around the globe, approximately 120 degrees apart in longitude."; }
        attribute groundSites = 3;
        attribute siteLongitudeSpacing = 120 [SI::'°'];
    }
    #About dependency from 'SS-DSN' to 'SCAN';
    item <'WP-LUNAR-REFERENCE-FRAME'> 'Lunar reference frame considerations' : WhitePaper {
        doc /* The 2024 architecture white paper on lunar reference frame considerations (title not given in the source). */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Elements and Assets > Communications and PNT > Interoperability Considerations"; quote = "For more information about lunar reference frame considerations, see the associated 2024 architecture white paper."; }
        attribute year = 2024;
    }
    #Informs dependency from 'WP-LUNAR-REFERENCE-FRAME' to Notes::'Other notes'::'N-LUNAR-REFERENCE';
    item <'ES-NASEM-2025'> 'A Science Strategy for the Human Exploration of Mars' : ExternalStudy {
        doc /* Report of the National Academies of Sciences, Engineering, and Medicine responding to NASA's request to identify, with community consensus, the highest priority science objectives for human explorers on the surface of Mars. It named 11 science priorities and concluded that the search for existing or past life on Mars should be the top priority of a human Mars exploration campaign. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > National Academies Study"; quote = "In 2025, the National Academies of Sciences, Engineering, and Medicine published “A Science Strategy for the Human Exploration of Mars.”"; }
        attribute year = 2025;
        attribute organization = "National Academies of Sciences, Engineering, and Medicine";
        attribute priorityCount = 11;
        attribute url = "https://www.nationalacademies.org/projects/DEPS-SSB-23-02";
        requirement <'SPR-01'> 'Search for Life' : SciencePriority {
            doc /* Determine if evidence can be found on Mars of existing or extinct life, the planet’s habitability, or indigenous prebiotic chemistry. */
            @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > National Academies Study"; quote = "Search for Life: Determine if evidence can be found on Mars of existing or extinct life"; }
            attribute rank = 1;
        }
        requirement <'SPR-02'> 'Water and CO2 on Mars' : SciencePriority {
            doc /* Characterize the planet’s water and CO2 cycles to understand how they may have evolved. */
            @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > National Academies Study"; quote = "Water and CO2 on Mars: Characterize the planet’s water and CO2 cycles to understand how they may have evolved"; }
            attribute rank = 2;
        }
        requirement <'SPR-03'> 'Mars Geology' : SciencePriority {
            doc /* Characterize and map the geologic record to reveal Mars’ evolution. */
            @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > National Academies Study"; quote = "Mars Geology: Characterize and map the geologic record to reveal Mars’ evolution."; }
            attribute rank = 3;
        }
        requirement <'SPR-04'> 'Impact on Crew' : SciencePriority {
            doc /* Determine the impact of the Martian environment on crew physiological, cognitive, and emotional health, and on team dynamics. */
            @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > National Academies Study"; quote = "Impact on Crew: Determine the impact of the Martian environment on crew physiological, cognitive, and emotional health"; }
            attribute rank = 4;
        }
        requirement <'SPR-05'> 'Dust Storms' : SciencePriority {
            doc /* Determine what controls the onset and evolution of the major dust storms that make Mars’ atmosphere so variable. */
            @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > National Academies Study"; quote = "Dust Storms: Determine what controls the onset and evolution of the major dust storms"; }
            attribute rank = 5;
        }
        requirement <'SPR-06'> 'Explore Resources' : SciencePriority {
            doc /* Characterize the Martian environment for in situ resource utilization and processing needs, with an early focus on water and propellants, ultimately to explore materials that support permanent habitation. */
            @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > National Academies Study"; quote = "Explore Resources: Characterize the Martian environment for in situ resource utilization and processing needs"; }
            attribute rank = 6;
        }
        requirement <'SPR-07'> 'Effect of Mars on Genomes and Reproduction' : SciencePriority {
            doc /* Determine whether the Martian environment affects reproduction or the functional genome across multiple generations in at least one plant species and one animal species. */
            @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > National Academies Study"; quote = "Effect of Mars on Genomes and Reproduction: Determine whether the Martian environment affects reproduction or the functional genome"; }
            attribute rank = 7;
        }
        requirement <'SPR-08'> 'Understanding Microbes' : SciencePriority {
            doc /* Determine if microbial population dynamics and the distribution of microbial species in biological systems are stable on Mars, and are not detrimental to astronaut health and performance. */
            @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > National Academies Study"; quote = "Understanding Microbes: Determine if microbial population dynamics and the distribution of microbial species in biological systems are stable on Mars"; }
            attribute rank = 8;
        }
        requirement <'SPR-09'> 'Martian Dust' : SciencePriority {
            doc /* Characterize the effects of Martian dust on the human body and on hardware. */
            @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > National Academies Study"; quote = "Martian Dust: Characterize the effects of Martian dust on the human body and on hardware."; }
            attribute rank = 9;
        }
        requirement <'SPR-10'> 'Plants and Animals in an Ecosystem' : SciencePriority {
            doc /* Determine the impact of the Martian environment on plant and animal physiology and development across multiple generations, as part of an integrated ecosystem of plants, microbes, and animals. */
            @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > National Academies Study"; quote = "Plants and Animals in an Ecosystem: Determine the impact of the Martian environment on plant and animal physiology"; }
            attribute rank = 10;
        }
        requirement <'SPR-11'> 'Radiation Sampling' : SciencePriority {
            doc /* Characterize radiation at key locations in the crew habitat and at astrobiological sampling sites, both to contextualize sample collection and improve our estimates of the risk to future missions. */
            @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > National Academies Study"; quote = "Radiation Sampling: Characterize radiation at key locations in the crew habitat and at astrobiological sampling sites"; }
            attribute rank = 11;
        }
    }
    #Informs dependency from 'ES-NASEM-2025' to 'MD-01';
    #Informs dependency from 'ES-NASEM-2025' to 'ES-NASEM-2025'::'SPR-01';
    #Informs dependency from 'ES-NASEM-2025' to 'ES-NASEM-2025'::'SPR-02';
    #Informs dependency from 'ES-NASEM-2025' to 'ES-NASEM-2025'::'SPR-03';
    #Informs dependency from 'ES-NASEM-2025' to 'ES-NASEM-2025'::'SPR-04';
    #Informs dependency from 'ES-NASEM-2025' to 'ES-NASEM-2025'::'SPR-05';
    #Informs dependency from 'ES-NASEM-2025' to 'ES-NASEM-2025'::'SPR-06';
    #Informs dependency from 'ES-NASEM-2025' to 'ES-NASEM-2025'::'SPR-07';
    #Informs dependency from 'ES-NASEM-2025' to 'ES-NASEM-2025'::'SPR-08';
    #Informs dependency from 'ES-NASEM-2025' to 'ES-NASEM-2025'::'SPR-09';
    #Informs dependency from 'ES-NASEM-2025' to 'ES-NASEM-2025'::'SPR-10';
    #Informs dependency from 'ES-NASEM-2025' to 'ES-NASEM-2025'::'SPR-11';
    concern <'MFA-NUCLEAR'> 'Nuclear Technologies' : MarsForwardArea {
        doc /* Developing Moon Base nuclear power systems empowers Mars exploration, where NASA has already selected nuclear fission as primary power generation technology for its robustness to the planet’s environment (i.e., to dust storms). These efforts also benefit nuclear propulsion development for Mars transportation systems. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Introduction > Revision Updates > Moon Base and Mars"; quote = "NASA has already selected nuclear fission as primary power generation technology for its robustness to the planet’s environment"; }
        attribute order = 1;
    }
    #About dependency from 'MFA-NUCLEAR' to 'MD-07';
    concern <'MFA-INDEPENDENT-OPS'> 'Independent Operations' : MarsForwardArea {
        doc /* As explorers venture further for longer durations, Earth-independent operations become increasingly important. NASA can test many enabling capabilities and operational principles at the Moon Base, including autonomous systems, human/robotic interactions, and astronaut autonomy. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Introduction > Revision Updates > Moon Base and Mars"; quote = "Earth-independent operations become increasingly important"; }
        attribute order = 2;
    }
    concern <'MFA-HUMAN-FACTORS'> 'Human Factors' : MarsForwardArea {
        doc /* A continuous presence at the Moon Base means more data on astronaut performance in deep space than ever before, giving insight into human responses to spaceflight hazards and helping plan for prolonged missions, gravity adaptations, and partial gravity EVAs. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Introduction > Revision Updates > Moon Base and Mars"; quote = "A continuous presence at the Moon Base means more data on astronaut performance in deep space than ever before."; }
        attribute order = 3;
    }
    concern <'MFA-LOGISTICS'> 'Logistics Strategies' : MarsForwardArea {
        doc /* Long-term habitation at the Moon Base means developing long-term strategies for deep space logistics. Fostering a marketplace for lunar logistics will empower government and industry to develop capabilities and competencies needed for crewed Mars missions. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Introduction > Revision Updates > Moon Base and Mars"; quote = "Long-term habitation at the Moon Base means developing long-term strategies for deep space logistics."; }
        attribute order = 4;
    }
    concern <'MFA-DUST'> 'Dust Tolerance' : MarsForwardArea {
        doc /* Systems for the lunar and Martian surfaces both contend with dusty regolith that can damage systems or impede operations. Developing dust-tolerant systems or dust mitigation strategies at the Moon Base will advance capabilities for Mars. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Introduction > Revision Updates > Moon Base and Mars"; quote = "Developing dust-tolerant systems or dust mitigation strategies as a part of Moon Base implementation"; }
        attribute order = 5;
    }
    concern <'MFA-PLANETARY-PROTECTION'> 'Planetary Protection' : MarsForwardArea {
        doc /* Planetary protection protects the Moon and Mars from Earth-based contamination (forward contamination) and Earth from extraterrestrial contamination (backward contamination). Developing its principles and technologies for the Moon Base will help guide planetary protection for Mars missions. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Introduction > Revision Updates > Moon Base and Mars"; quote = "Developing planetary protection principles and technologies for the Moon Base will help guide planetary protection for Mars missions."; }
        attribute order = 6;
    }
    concern <'MFA-SYSTEMS'> 'Systems Development' : MarsForwardArea {
        doc /* Developing systems, technologies and capabilities for the Moon Base that can also be used at Mars benefits Mars architecture development; sharing systems between destinations can reduce cost, development times and risk, with shared engineering expertise adding synergies. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Introduction > Revision Updates > Moon Base and Mars"; quote = "Sharing systems between destinations can reduce cost, development times, and risk."; }
        attribute order = 7;
    }
    item <'WP-2022-MARS-TRANSPORTATION'> 'Mars Transportation' : WhitePaper {
        doc /* White paper relevant to Mars (listed as "Mars Transporatation"). */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Unique Considerations for Mars > White Papers"; quote = "2022 | Mars Transporatation"; }
        attribute year = 2022;
        attribute order = 1;
    }
    item <'WP-2022-MARS-FORWARD'> 'Mars-Forward Capabilities to be Tested at the Moon' : WhitePaper {
        doc /* White paper relevant to Mars. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Unique Considerations for Mars > White Papers"; quote = "2022 | Mars-Forward Capabilities to be Tested at the Moon"; }
        attribute year = 2022;
        attribute order = 2;
    }
    item <'WP-2023-HHP'> 'Human Health and Performance for Mars Missions' : WhitePaper {
        doc /* White paper relevant to Mars. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Unique Considerations for Mars > White Papers"; quote = "2023 | Human Health and Performance for Mars Missions"; }
        attribute year = 2023;
        attribute order = 3;
    }
    item <'WP-2023-MASS'> 'Round-Trip Mars Mission Mass Challenges' : WhitePaper {
        doc /* White paper relevant to Mars. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Unique Considerations for Mars > White Papers"; quote = "2023 | Round-Trip Mars Mission Mass Challenges"; }
        attribute year = 2023;
        attribute order = 4;
    }
    item <'WP-2023-SURFACE-POWER'> 'Mars Surface Power Generation' : WhitePaper {
        doc /* White paper relevant to Mars. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Unique Considerations for Mars > White Papers"; quote = "2023 | Mars Surface Power Generation"; }
        attribute year = 2023;
        attribute order = 5;
    }
    item <'WP-2023-ABORT'> 'Mars Mission Abort Considerations' : WhitePaper {
        doc /* White paper relevant to Mars. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Unique Considerations for Mars > White Papers"; quote = "2023 | Mars Mission Abort Considerations"; }
        attribute year = 2023;
        attribute order = 6;
    }
    item <'WP-2023-COMMS-DISRUPTION'> 'Mars Communications Disruption and Delay' : WhitePaper {
        doc /* White paper relevant to Mars. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Unique Considerations for Mars > White Papers"; quote = "2023 | Mars Communications Disruption and Delay"; }
        attribute year = 2023;
        attribute order = 7;
    }
    item <'WP-2023-SURFACE-EVA'> 'Surface Extravehicular Activity Architecture Drivers' : WhitePaper {
        doc /* White paper relevant to Mars. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Unique Considerations for Mars > White Papers"; quote = "2023 | Surface Extravehicular Activity Architecture Drivers"; }
        attribute year = 2023;
        attribute order = 8;
    }
    item <'WP-2024-PROPELLANT'> 'Mars Architecture Propellant Considerations' : WhitePaper {
        doc /* White paper relevant to Mars. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Unique Considerations for Mars > White Papers"; quote = "2024 | Mars Architecture Propellant Considerations"; }
        attribute year = 2024;
        attribute order = 9;
    }
    item <'WP-2024-EDL'> 'Mars Entry Descent and Landing Challenges' : WhitePaper {
        doc /* White paper relevant to Mars: "Mars Entry, Descent, and Landing Challenges". */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Unique Considerations for Mars > White Papers"; quote = "2024 | Mars Entry, Descent, and Landing Challenges"; }
        attribute year = 2024;
        attribute order = 10;
    }
    item <'WP-2024-POWER-DECISION'> 'Mars Surface Power Technology Decision' : WhitePaper {
        doc /* White paper relevant to Mars. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Unique Considerations for Mars > White Papers"; quote = "2024 | Mars Surface Power Technology Decision"; }
        attribute year = 2024;
        attribute order = 11;
    }
    #Informs dependency from 'WP-2024-POWER-DECISION' to 'MD-07';
    item <'WP-2024-CREW-COMPLEMENT'> 'Mars Crew Complement Considerations' : WhitePaper {
        doc /* White paper relevant to Mars. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Unique Considerations for Mars > White Papers"; quote = "2024 | Mars Crew Complement Considerations"; }
        attribute year = 2024;
        attribute order = 12;
    }
    item <'WP-2025-PLANETARY-PROTECTION'> 'Architecture-Driven Planetary Protection Considerations' : WhitePaper {
        doc /* White paper relevant to Mars. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Unique Considerations for Mars > White Papers"; quote = "2025 | Architecture-Driven Planetary Protection Considerations"; }
        attribute year = 2025;
        attribute order = 13;
    }
    item <'WP-2025-WHY-MOON-MARS'> 'Why Moon and Mars: Building an Evolutionary Architecture' : WhitePaper {
        doc /* White paper relevant to Mars. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Unique Considerations for Mars > White Papers"; quote = "2025 | Why Moon and Mars: Building an Evolutionary Architecture"; }
        attribute year = 2025;
        attribute order = 14;
    }
    occurrence <'AR-ACR-2024'> '2024 Architecture Concept Review' : ArchitectureReview {
        doc /* At the 2024 Architecture Concept Review the agency selected fission power as the baseline primary surface power generation technology for the initial Humans to Mars segment (MD-07). */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Mars Architecture Definition > MD-07"; quote = "At the 2024 Architecture Concept Review, the agency selected nuclear power technology (specifically, fission power)"; }
        attribute year = 2024;
    }
    #About dependency from 'AR-ACR-2024' to 'MD-07';
    occurrence <'AR-ACR-2025'> '2025 Architecture Concept Review' : ArchitectureReview {
        doc /* At the 2025 Architecture Concept Review the agency completed the down-select for the initial Humans to Mars segment target state (MD-02) and approved the loss of crew risk methodology (MD-04). */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Mars Architecture Definition > MD-02"; quote = "At the 2025 Architecture Concept Review, the agency completed a down-select for the initial Humans to Mars segment target state"; }
        attribute year = 2025;
    }
    #About dependency from 'AR-ACR-2025' to 'MD-02';
    #About dependency from 'AR-ACR-2025' to 'MD-04';
    occurrence <'AR-ACR-2026'> '2026 Architecture Concept Review' : ArchitectureReview {
        doc /* At the 2026 Architecture Concept Review the agency approved the loss of mission risk methodology (MD-08). */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Mars Architecture Definition > MD-08"; quote = "At the 2026 Architecture Concept Review, the agency approved a loss of mission risk methodology"; }
        attribute year = 2026;
    }
    #About dependency from 'AR-ACR-2026' to 'MD-08';
    requirement <'MR-MD05-MIN-CREW'> 'No fewer than four crew to the Mars surface' : MissionRequirement {
        doc /* The initial Humans to Mars segment will target no fewer than four (4) crew to the surface. Crew health and performance and mission and operational risk were the main drivers; there is stakeholder consensus that fewer than four crew would present unacceptable crew risk. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Mars Architecture Definition > MD-05"; quote = "will target no fewer than four (4) crew to the surface"; }
        attribute surfaceCrew;
        require constraint { surfaceCrew >= 4 }
    }
    #Informs dependency from 'MD-05' to 'MR-MD05-MIN-CREW';
    #About dependency from 'MR-MD05-MIN-CREW' to 'SEG-4';
    requirement <'MR-MD05-SIX-CREW'> 'Consider no fewer than six crew to the Mars surface' : MissionRequirement {
        doc /* Consideration for no fewer than six (6) crew to enhance mission capability and/or provide risk reduction. A minimum of six crew, while providing crew task redundancy and mission and utilization opportunity, will increase challenge to architecture feasibility. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Mars Architecture Definition > MD-05"; quote = "with consideration for no fewer than six (6) crew to enhance mission capability and/or provide risk reduction"; }
        attribute surfaceCrew;
        require constraint { surfaceCrew >= 6 }
        attribute consideration = true;
    }
    #Informs dependency from 'MD-05' to 'MR-MD05-SIX-CREW';
    #About dependency from 'MR-MD05-SIX-CREW' to 'SEG-4';
    requirement <'MR-MD07-FISSION'> 'Fission as the primary Mars surface power generation technology' : MissionRequirement {
        doc /* Fission power is baselined over photovoltaic arrays with energy storage as the primary surface power generation technology in the initial Humans to Mars segment. Mitigating loss-of-mission risk was the primary driver: fission is more robust to Martian environmental and atmospheric conditions, giving consistent power across a wide range of landing sites, around the clock and during global dust storms, plus a landed mass and volume advantage at the needed power levels. NASA's Moon Base nuclear and other power work will serve as a foundation for the Mars surface power strategy. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Elements and Assets > Power"; quote = "In 2024, NASA selected nuclear fission as the primary surface power generation technology"; }
        attribute technology = "fission";
        subject subj : 'EC-PWR';
    }
    #Informs dependency from 'MD-07' to 'MR-MD07-FISSION';
    #Informs dependency from 'MD-07' to 'EC-PWR';
    #About dependency from 'MR-MD07-FISSION' to 'SEG-4';
    requirement <'MR-MD12-TWO-WAY-COMMS'> 'Two-way crew-Earth communication including during solar conjunction' : MissionRequirement {
        doc /* The architecture shall provide systems that enable two-way communication between the crew and Earth during nominal operations, including periods during which line-of-sight to Earth is obscured (such as during a solar conjunction event). Unmitigated conjunction blackouts increase loss of mission or crew risk from a failure needing MCC response; a communication relay is one potential mitigation option. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Mars Architecture Definition > MD-12"; quote = "the architecture shall provide systems that enable two-way communication between the crew and Earth during nominal operations"; }
    }
    #Informs dependency from 'MD-12' to 'MR-MD12-TWO-WAY-COMMS';
    #About dependency from 'MR-MD12-TWO-WAY-COMMS' to Environment::'EF-CONJUNCTION';
    requirement <'MO-MARS-LPS'> 'Mars lunar and planetary science' : MissionObjective {
        doc /* Initial crewed missions to Mars will advance understanding of the inner solar system, the geologic processes on rocky worlds beyond Earth, and the origins of life. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Utilization Activities > Science Investigations"; quote = "For lunar and planetary science objectives, initial crewed missions to Mars will advance humanity’s understanding of the inner solar system"; }
        attribute order = 1;
    }
    #refinement dependency from 'MO-MARS-LPS' to 'LPS';
    #About dependency from 'MO-MARS-LPS' to 'SEG-4';
    requirement <'MO-MARS-HS'> 'Mars heliophysics science' : MissionObjective {
        doc /* Initial crewed missions to Mars will advance understanding of the Sun, including improving space weather observation and prediction, characterizing fundamental plasma processes, and documenting the history of the Sun as recorded in Martian regolith. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Utilization Activities > Science Investigations"; quote = "For heliophysics science objectives, initial crewed missions to Mars will advance humanity’s understanding of the Sun"; }
        attribute order = 2;
    }
    #refinement dependency from 'MO-MARS-HS' to 'HS';
    #About dependency from 'MO-MARS-HS' to 'SEG-4';
    requirement <'MO-MARS-HBS'> 'Mars human and biological science' : MissionObjective {
        doc /* Initial crewed missions to Mars will advance understanding of long-duration spaceflight effects on human health and performance and the development of effective countermeasures. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Utilization Activities > Science Investigations"; quote = "For human and biological science objectives, initial crewed missions to Mars will advance humanity’s understanding of the long-duration spaceflight"; }
        attribute order = 3;
    }
    #refinement dependency from 'MO-MARS-HBS' to 'HBS';
    #About dependency from 'MO-MARS-HBS' to 'SEG-4';
    requirement <'MO-MARS-PPS'> 'Mars physics and physical science' : MissionObjective {
        doc /* Initial crewed missions to Mars will advance understanding of fundamental physics utilizing the unique environments at and in transit to Mars. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Utilization Activities > Science Investigations"; quote = "For physics and physical science objectives, initial crewed missions to Mars will advance humanity’s understanding of fundamental physics"; }
        attribute order = 4;
    }
    #refinement dependency from 'MO-MARS-PPS' to 'PPS';
    #About dependency from 'MO-MARS-PPS' to 'SEG-4';
    requirement <'MO-MARS-SE'> 'Mars science-enabling technologies and competencies' : MissionObjective {
        doc /* Initial crewed missions to Mars will advance key technologies and operational competencies for science, including telerobotics, in-situ analysis, sample return, and more. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Utilization Activities > Science Investigations"; quote = "For science-enabling objectives, initial crewed missions to Mars will advance key technologies and operational competencies for science"; }
        attribute order = 5;
    }
    #refinement dependency from 'MO-MARS-SE' to 'SE';
    #About dependency from 'MO-MARS-SE' to 'SEG-4';
    requirement <'MO-MARS-AS'> 'Mars applied science' : MissionObjective {
        doc /* Initial crewed missions to Mars will conduct research that advances future Mars mission design and lays the foundation for human missions to other destinations in the solar system. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Utilization Activities > Science Investigations"; quote = "For applied science objectives, initial crewed missions to Mars will conduct research that advances future Mars mission design"; }
        attribute order = 6;
    }
    #refinement dependency from 'MO-MARS-AS' to 'AS';
    #About dependency from 'MO-MARS-AS' to 'SEG-4';
}
