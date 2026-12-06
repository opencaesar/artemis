package OperationalVision {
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
    private import Campaigns::*;
    private import Strategy::*;

    use case def <'N-GF-29'> 'Moon Base science in planetary science' :> UtilizationActivity {
        doc /* The Moon Base will enable cutting-edge science in a wide variety of disciplines, including planetary science. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Utilization Activities > Science Investigations"; quote = "The Moon Base will enable cutting-edge science in a wide variety of disciplines, including planetary science, human health, heliophysics, astrophysics, and more."; }
        attribute campaign = "Moon Base";
        attribute activity = "science";
    }
    use case def <'N-GF-30'> 'Moon Base science in human health' :> UtilizationActivity {
        doc /* The Moon Base will enable cutting-edge science in a wide variety of disciplines, including human health. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Utilization Activities > Science Investigations"; quote = "The Moon Base will enable cutting-edge science in a wide variety of disciplines, including planetary science, human health, heliophysics, astrophysics, and more."; }
        attribute campaign = "Moon Base";
        attribute activity = "science";
    }
    use case def <'N-GF-31'> 'Moon Base science in heliophysics' :> UtilizationActivity {
        doc /* The Moon Base will enable cutting-edge science in a wide variety of disciplines, including heliophysics. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Utilization Activities > Science Investigations"; quote = "The Moon Base will enable cutting-edge science in a wide variety of disciplines, including planetary science, human health, heliophysics, astrophysics, and more."; }
        attribute campaign = "Moon Base";
        attribute activity = "science";
    }
    use case def <'N-GF-32'> 'Moon Base science in astrophysics' :> UtilizationActivity {
        doc /* The Moon Base will enable cutting-edge science in a wide variety of disciplines, including astrophysics. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Utilization Activities > Science Investigations"; quote = "The Moon Base will enable cutting-edge science in a wide variety of disciplines, including planetary science, human health, heliophysics, astrophysics, and more."; }
        attribute campaign = "Moon Base";
        attribute activity = "science";
    }
    use case def <'N-GF-33'> 'Moon Base science through crewed EVA and IVA and robotic systems' :> UtilizationActivity {
        doc /* Crewed missions can enable specific investigations through a combination of extravehicular and intravehicular activities. During and between human missions, robotic systems can enable additional investigations. The communications approach enables the consistent, high-volume return of scientific data. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Utilization Activities > Science Investigations"; quote = "During and between human missions, robotic systems can enable additional investigations."; }
        attribute campaign = "Moon Base";
        attribute activity = "science";
    }
    use case def <'N-GF-34'> 'Moon Base evolves demonstrations into operational capabilities' :> UtilizationActivity {
        doc /* The Moon Base will serve as a site for demonstrating and developing new and advancing technologies. Evolution from small-scale technology demonstrations to full-scale operational capabilities is a core feature of NASA's Moon Base approach. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Utilization Activities > Technology Demonstrations"; quote = "Evolution from small-scale technology demonstrations to full-scale operational capabilities is a core feature of NASA's Moon Base approach."; }
        attribute campaign = "Moon Base";
        attribute activity = "technology demonstration";
    }
    use case def <'N-GF-35'> 'Moon Base as a site for large-scale ISRU' :> UtilizationActivity {
        doc /* The Moon Base will also serve as a site for advancing future technologies, like large-scale in-situ resource utilization. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Utilization Activities > Technology Demonstrations"; quote = "the Moon Base will also serve as a site for advancing future technologies, like large-scale in-situ resource utilization"; }
        attribute campaign = "Moon Base";
        attribute activity = "technology demonstration";
    }
    use case def <'N-GF-36'> 'Cameras capture the building of the Moon Base' :> UtilizationActivity {
        doc /* The Moon Base Program will conduct extensive public engagement and outreach. A wide range of systems will carry high-definition cameras to capture the process of building the base, and the communications approach will provide high-data rate transfer of video back to Earth. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Utilization Activities > Inspiration and Outreach"; quote = "A wide range of systems will carry high-definition cameras to capture the process of building the base"; }
        attribute campaign = "Moon Base";
        attribute activity = "outreach";
    }
    use case def <'N-GF-37'> 'Astronauts conduct inspiration and outreach alongside their work' :> UtilizationActivity {
        doc /* Astronauts will conduct inspiration and outreach activities alongside their scientific and operational work, achieving new firsts and inspiring the next generation. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Utilization Activities > Inspiration and Outreach"; quote = "Astronauts will conduct inspiration and outreach activities alongside their scientific and operational work"; }
        attribute campaign = "Moon Base";
        attribute activity = "outreach";
    }
    use case def <'N-GF-38'> 'Artemis science may help close data gaps' :> UtilizationActivity {
        doc /* In some cases, Artemis science investigations may contribute to the closure of architecture-driven data gaps. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Utilization Activities > Science Investigations"; quote = "In some cases, Artemis science investigations may contribute to the closure of architecture-driven data gaps."; }
        attribute campaign = "Artemis";
        attribute activity = "science";
    }
    use case def <'N-GF-39'> 'Artemis technology demonstrations by crew and secondary payloads' :> UtilizationActivity {
        doc /* For Artemis, technology demonstrations can include a wide variety of activities performed by crew and secondary payloads, seeking to advance the cutting edge of human spaceflight and the technological state of the art on Earth. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Utilization Activities > Technology Demonstrations"; quote = "For Artemis, technology demonstrations can include a wide variety of activities performed by crew and secondary payloads."; }
        attribute campaign = "Artemis";
        attribute activity = "technology demonstration";
    }
    use case def <'N-GF-40'> 'Artemis technology demonstrations may help close technology gaps' :> UtilizationActivity {
        doc /* In some cases, Artemis technology demonstrations may contribute to the closure of architecture-driven technology gaps. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Utilization Activities > Technology Demonstrations"; quote = "In some cases, Artemis technology demonstrations may contribute to the closure of architecture-driven technology gaps."; }
        attribute campaign = "Artemis";
        attribute activity = "technology demonstration";
    }
    use case def <'N-GF-41'> 'Artemis launch broadcasts and mission coverage inspire the public' :> UtilizationActivity {
        doc /* The launch of the Space Launch System and a crew's journey to the Moon on Orion offer ample opportunities to inspire the public. NASA maximizes the inspiration through launch broadcasts, extended mission coverage, and by connecting Artemis crews with the public after completion of their missions. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Utilization Activities > Inspiration and Outreach"; quote = "NASA maximizes the inspiration these missions provide through launch broadcasts, extended mission coverage, and by connecting Artemis crews with the public"; }
        attribute campaign = "Artemis";
        attribute activity = "outreach";
    }
    #About dependency from 'N-GF-41' to 'SLS';
    #About dependency from 'N-GF-41' to 'ORION';
    abstract interface def <'IS-LUNANET'> 'LunaNet Interoperability Specification' :> InterfaceStandard {
        doc /* LunaNet is an internationally coordinated framework for lunar C&PNT service interoperability extensible to Mars and beyond: a set of cooperating networks serving users in transit to, around and on the Moon. The specification is a structure of mutually agreed-upon standards, protocols and interface requirements. It also provides implementation support for NASA's spectrum plans. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Elements and Assets > Communications and PNT > Interoperability Considerations"; quote = "The LunaNet Interoperability Specification is a structure of mutually agreed-upon standards, protocols, and interface requirements"; }
        attribute url = "https://www.nasa.gov/directorates/somd/space-communications-navigation-program/lunanet-interoperability-specification/";
    }
    abstract interface def <'IS-ICSIS'> 'International Communications System Interoperability Standard' :> InterfaceStandard {
        doc /* Enables collaborative operations for the user community. NASA's current spectrum plans, developed in coordination with the International Telecommunications Union and the Space Frequency Coordination Group, are documented in it. Industry standards that deviate from its protocols may be implemented if the result is a more robust, industry-proven telecommunications approach. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Elements and Assets > Communications and PNT > Interoperability Considerations"; quote = "the International Communications System Interoperability Standard enables collaborative operations for the user community"; }
        attribute url = "https://ntrs.nasa.gov/citations/20240016079";
    }
    abstract interface def <'IS-CCSDS'> 'Consultative Committee for Space Data Systems standards' :> InterfaceStandard {
        doc /* The Consultative Committee for Space Data Systems provides implementation support for NASA's spectrum plans, alongside the International Communication System Interoperability Standards and the LunaNet Interoperability Standard. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Elements and Assets > Communications and PNT > Interoperability Considerations"; quote = "Implementation support for these plans come from the Consultative Committee for Space Data Systems"; }
    }
    abstract interface def <'IS-IDSS'> 'International Deep Space Standards' :> InterfaceStandard {
        doc /* Listed as a reference for C&PNT interoperability. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Elements and Assets > Communications and PNT > Interoperability Considerations"; quote = "International Deep Space Standards"; }
        attribute url = "https://www.nasa.gov/international-deep-space-standards/";
    }
    abstract interface def <'IS-3GPP'> '3GPP 5G terrestrial standards' :> InterfaceStandard {
        doc /* Terrestrial standards (e.g., 3GPP/5G) NASA is leveraging for surface-to-surface communications to increase mobility, positioning and system capacity. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Elements and Assets > Communications and PNT > Networks Evolution"; quote = "NASA is leveraging terrestrial standards (e.g., 3GPP/5G)"; }
    }
    use case def <'VG-SACD'> 'Surface access and cargo delivery vignette' :> OperationalVignette {
        doc /* In Phase 3, cargo landers of all sizes deliver Moon Base infrastructure, logistics, and other cargo, sustain payloads, offload and are decommissioned in place. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Operational Vignette: Surface Access and Cargo Delivery"; quote = "In Phase 3, cargo landers of all sizes deliver Moon Base infrastructure, logistics, and other cargo."; }
        action <'VS-SACD-1'> 'Launch and transit to cislunar space' : ScenarioStep {
            doc /* The cargo lander launches and transits to cislunar space. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Operational Vignette: Surface Access and Cargo Delivery"; quote = "After a successful launch and transit to cislunar space"; }
            attribute :>> order = 1;
        }
        action <'VS-SACD-2'> 'Provide power and communications in transit' : ScenarioStep {
            doc /* During transit the cargo lander provides power and communications services to its payloads. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Operational Vignette: Surface Access and Cargo Delivery"; quote = "During transit, it provides power and communications services to its payloads."; }
            attribute :>> order = 2;
        }
        action <'VS-SACD-3'> 'Precision landing at a strategic site' : ScenarioStep {
            doc /* The cargo lander achieves precision landing at a selected strategic site. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Operational Vignette: Surface Access and Cargo Delivery"; quote = "the cargo lander achieves precision landing at a selected strategic site"; }
            attribute :>> order = 3;
        }
        action <'VS-SACD-4'> 'Sustain payloads after landing' : ScenarioStep {
            doc /* Upon landing the lander sustains payloads for a defined time: the payload's operational life or until offloading. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Operational Vignette: Surface Access and Cargo Delivery"; quote = "Upon landing, it continues to sustain these payloads for a defined amount of time."; }
            attribute :>> order = 4;
        }
        action <'VS-SACD-5'> 'Offload cargo' : ScenarioStep {
            doc /* Offloading uses on-board systems like cranes or interfaces with mobility assets. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Operational Vignette: Surface Access and Cargo Delivery"; quote = "Offloading capabilities can include on-board systems like cranes or interfaces with mobility assets."; }
            attribute :>> order = 5;
        }
        action <'VS-SACD-6'> 'Decommission cargo lander in place' : ScenarioStep {
            doc /* Initially cargo landers are decommissioned in place at the end of their operational lives. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Operational Vignette: Surface Access and Cargo Delivery"; quote = "cargo landers are decommissioned in place at the end of their operational lives"; }
            attribute :>> order = 6;
        }
        action <'VS-SACD-7'> 'Human lander lifts off with crew' : ScenarioStep {
            doc /* Human landers loiter at their landing sites until mission end, then lift off to return crews to lunar orbit; future landers could add dedicated cargo return. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Operational Vignette: Surface Access and Cargo Delivery"; quote = "Human landers loiter at their landing sites until the conclusion of the mission"; }
            attribute :>> order = 7;
        }
    }
    #OccursIn dependency from 'VG-SACD' to 'OD-1';
    #OccursIn dependency from 'VG-SACD' to moonBase::'PH-3';
    #OccursIn dependency from 'VG-SACD' to moonBase::'PH-3';
    use case def <'VG-COMM'> 'Communications vignette' :> OperationalVignette {
        doc /* In Phase 3 complementary surface, orbital and Earth-based systems meet all lunar needs; analogous to a phone using WiFi at home, 5G around town and satellite in remote areas, balancing power usage, throughput and quality of service. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Communications & Positioning, Navigation, and Timing > Operational Vignette: Communications"; quote = "complementary surface, orbital and Earth based systems working together to meet all lunar needs"; }
        action <'VS-COMM-1'> 'Surface wireless in infrastructure areas' : ScenarioStep {
            doc /* Within centralized infrastructure areas low-power high-throughput surface wireless meets user needs with surplus for concurrent real-time video streams. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Communications & Positioning, Navigation, and Timing > Operational Vignette: Communications"; quote = "low-power, high throughput surface wireless communications will robustly meet the needs of users"; }
            attribute :>> order = 1;
        }
        action <'VS-COMM-2'> 'Off-surface RF between infrastructure areas' : ScenarioStep {
            doc /* As assets move between infrastructure areas off-surface RF technologies provide communication and navigation services. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Communications & Positioning, Navigation, and Timing > Operational Vignette: Communications"; quote = "As assets move between infrastructure areas, off-surface RF technologies provide the services needed to communicate and navigate"; }
            attribute :>> order = 2;
        }
        action <'VS-COMM-3'> 'Switch back to surface wireless' : ScenarioStep {
            doc /* Assets switch back to surface wireless networks when within range of the infrastructure site. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Communications & Positioning, Navigation, and Timing > Operational Vignette: Communications"; quote = "switching back to surface wireless networks when within range of the infrastructure site"; }
            attribute :>> order = 3;
        }
        action <'VS-COMM-4'> 'Relays connect sites and trunk to Earth' : ScenarioStep {
            doc /* Relay services connect multiple infrastructure sites and provide the trunk link back to Earth. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Communications & Positioning, Navigation, and Timing > Operational Vignette: Communications"; quote = "Relay services provide the connection of multiple infrastructure sites as well as the trunk link capability back to Earth."; }
            attribute :>> order = 4;
        }
    }
    #OccursIn dependency from 'VG-COMM' to 'OD-2';
    #OccursIn dependency from 'VG-COMM' to moonBase::'PH-3';
    #OccursIn dependency from 'VG-COMM' to moonBase::'PH-3';
    use case def <'VG-PWR'> 'Power vignette' :> OperationalVignette {
        doc /* In Phase 3 two complementary systems, the central grid and distributed remote power sites, enable year-round crewed and uncrewed operations. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power > Capability Vignette: Power"; quote = "supports sustained operations through two complementary systems working together across the lunar surface"; }
        action <'VS-PWR-1'> 'Central grid with co-routed power and fiber' : ScenarioStep {
            doc /* In the central habitation area an integrated grid provides generation, storage, distribution and data via co-routed high-voltage and fiberoptic lines. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power > Capability Vignette: Power"; quote = "co‑routed high‑voltage and fiberoptic lines"; }
            attribute :>> order = 1;
        }
        action <'VS-PWR-2'> 'Grid-connected assets receive stable power' : ScenarioStep {
            doc /* Grid-connected assets receive power for life support, logistics transfer, science and mobility charging; smart grid functions manage load across illumination and shadow. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power > Capability Vignette: Power"; quote = "smart grid functions managing load across variable illumination conditions"; }
            attribute :>> order = 2;
        }
        action <'VS-PWR-3'> 'Remote regions operate independent power sites' : ScenarioStep {
            doc /* Remote exploration regions field their own generation, storage, distribution and data, supporting hibernation, payloads, logistics storage and utilization. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power > Capability Vignette: Power"; quote = "remote exploration regions operate as independent surface power sites"; }
            attribute :>> order = 3;
        }
        action <'VS-PWR-4'> 'Mobility deploys and connects power units' : ScenarioStep {
            doc /* Mobility systems deploy, reposition and connect remote power units without dependence on the central grid. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power > Capability Vignette: Power"; quote = "Mobility systems deploy, reposition, and connect these power units as needed"; }
            attribute :>> order = 4;
        }
    }
    #OccursIn dependency from 'VG-PWR' to 'OD-3';
    #OccursIn dependency from 'VG-PWR' to moonBase::'PH-3';
    #OccursIn dependency from 'VG-PWR' to moonBase::'PH-3';
    use case def <'VG-MOB'> 'Mobility vignette' :> OperationalVignette {
        doc /* Mature mobility operations interface with and enable a wide variety of capabilities; examples for power infrastructure, logistics and crewed mobility. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Capability Vignette: Mobility"; quote = "Mature mobility operations interface with and enable a wide variety of capabilities."; }
        attribute phase = "Mature operations";
        use case def <'VG-MOB-PWR'> 'Mobility for power infrastructure vignette' :> OperationalVignette {
            doc /* Power Infrastructure example of mature mobility operations. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Capability Vignette: Mobility > Power Infrastructure"; quote = "An integrated lunar power grid will rely extensively on robotic mobility capabilities"; }
            attribute phase = "Mature operations";
            action <'VS-MOB-PWR-1'> 'Power system lands on cargo lander' : ScenarioStep {
                doc /* A power generation or storage system lands aboard a cargo lander. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Capability Vignette: Mobility > Power Infrastructure"; quote = "After a power generation or storage system lands aboard a cargo lander"; }
                attribute :>> order = 1;
            }
            action <'VS-MOB-PWR-2'> 'Mobility emplaces power system' : ScenarioStep {
                doc /* Mobility assets emplace these systems as needed. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Capability Vignette: Mobility > Power Infrastructure"; quote = "mobility assets will emplace these systems as needed"; }
                attribute :>> order = 2;
            }
            action <'VS-MOB-PWR-3'> 'Set up connections aboard the lander' : ScenarioStep {
                doc /* If the system stays aboard the lander a mobility asset uses manipulation tools (e.g., robotic arms) to deploy cables and connect with standard interfaces and connectors. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Capability Vignette: Mobility > Power Infrastructure"; quote = "using manipulation tools (e.g., robotic arms) to deploy cables or other transmission hardware"; }
                attribute :>> order = 3;
            }
            action <'VS-MOB-PWR-4'> 'Lay cable to other systems' : ScenarioStep {
                doc /* The mobility asset traverses and lays cable to storage systems, user interfaces or end users such as habitation systems. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Capability Vignette: Mobility > Power Infrastructure"; quote = "the mobility asset may traverse the lunar surface and lay cable to reach other systems"; }
                attribute :>> order = 4;
            }
            action <'VS-MOB-PWR-5'> 'Recharge at power supply location' : ScenarioStep {
                doc /* Mobility assets with onboard storage connect (physical or wireless) at designated sites and accept power from the grid. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Capability Vignette: Mobility > Power Infrastructure"; quote = "the mobility asset will establish a connection (e.g., physical, wireless charging) and accept power from the grid"; }
                attribute :>> order = 5;
            }
            action <'VS-MOB-PWR-6'> 'Hibernate through shadow and resume' : ScenarioStep {
                doc /* The mobility system loiters or hibernates through shadowing and resumes when favorable. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Capability Vignette: Mobility > Power Infrastructure"; quote = "loiter or hibernate through a period of shadowing and then resume operations"; }
                attribute :>> order = 6;
            }
            attribute order = 1;
        }
        use case def <'VG-MOB-LOG'> 'Mobility for logistics vignette' :> OperationalVignette {
            doc /* Logistics example of mature mobility operations. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Capability Vignette: Mobility > Logistics"; quote = "Mobility is an essential dimension of logistics operations."; }
            attribute phase = "Mature operations";
            action <'VS-MOB-LOG-1'> 'Navigate to lander and pick up cargo' : ScenarioStep {
                doc /* After a logistics lander lands a mobility asset navigates to it and picks up cargo, possibly offloading it. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Capability Vignette: Mobility > Logistics"; quote = "a mobility asset will navigate to it and pick up cargo, which can include performing an offloading function"; }
                attribute :>> order = 1;
            }
            action <'VS-MOB-LOG-2'> 'Power conditioned cargo in transit' : ScenarioStep {
                doc /* The mobility asset may power conditioned logistics or pallets while transporting them to the point of use. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Capability Vignette: Mobility > Logistics"; quote = "may provide power to sustain conditioned logistics or cargo pallets as it transports the cargo"; }
                attribute :>> order = 2;
            }
            action <'VS-MOB-LOG-3'> 'Connect containers to power at point of use' : ScenarioStep {
                doc /* At the point of use it may connect containers or pallets to a power source until crew use. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Capability Vignette: Mobility > Logistics"; quote = "it may manipulate connections to connect containers or pallets to a power source"; }
                attribute :>> order = 3;
            }
            action <'VS-MOB-LOG-4'> 'Remove waste and used containers' : ScenarioStep {
                doc /* Mobility assets may move waste, used logistics and containers to disposal or decommissioning sites. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Capability Vignette: Mobility > Logistics"; quote = "aid in the removal of waste, used logistics, and containers by moving them to disposal or decommissioning sites"; }
                attribute :>> order = 4;
            }
            attribute order = 2;
        }
        use case def <'VG-MOB-CREW'> 'Crewed mobility vignette' :> OperationalVignette {
            doc /* Crewed Mobility example of mature mobility operations. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Capability Vignette: Mobility > Crewed Mobility"; quote = "Crewed mobility significantly expands astronauts’ capabilities"; }
            attribute phase = "Mature operations";
            action <'VS-MOB-CREW-1'> 'Pick up crew at human lander' : ScenarioStep {
                doc /* A crewed mobility asset navigates autonomously to the human lander and transports crew to a habitat. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Capability Vignette: Mobility > Crewed Mobility"; quote = "navigate autonomously to the human lander to pick crew members up and transport them to a habitat"; }
                attribute :>> order = 1;
            }
            action <'VS-MOB-CREW-2'> 'Pressurized mobility provides habitation' : ScenarioStep {
                doc /* Pressurized mobility assets like the Pressurized Rover provide both habitation and mobility. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Capability Vignette: Mobility > Crewed Mobility"; quote = "Pressurized mobility assets, like the Pressurized Rover, can provide both habitation and mobility."; }
                ref part : 'PR';
                attribute :>> order = 2;
            }
            action <'VS-MOB-CREW-3'> 'Reach distant EVA locations' : ScenarioStep {
                doc /* The asset takes crews to EVA locations farther than walking (walk-back may be required), reducing travel time for utilization. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Capability Vignette: Mobility > Crewed Mobility"; quote = "enables crews to reach EVA locations farther than they could traverse on foot"; }
                attribute :>> order = 3;
            }
            action <'VS-MOB-CREW-4'> 'Move cargo and tools for maintenance' : ScenarioStep {
                doc /* Crew use the asset to move cargo, equipment and tools for repair and maintenance. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Capability Vignette: Mobility > Crewed Mobility"; quote = "Crew members can also use the mobility asset to move cargo, equipment, and tools"; }
                attribute :>> order = 4;
            }
            action <'VS-MOB-CREW-5'> 'Return crew to lander for ascent' : ScenarioStep {
                doc /* At mission end the asset returns the crew to their lander for ascent. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Capability Vignette: Mobility > Crewed Mobility"; quote = "the mobility asset returns the crew back to their lander for ascent"; }
                attribute :>> order = 5;
            }
            attribute order = 3;
        }
    }
    #OccursIn dependency from 'VG-MOB' to 'OD-4';
    #OccursIn dependency from 'VG-MOB'::'VG-MOB-PWR' to 'OD-4';
    #OccursIn dependency from 'VG-MOB'::'VG-MOB-PWR' to 'OD-3';
    #OccursIn dependency from 'VG-MOB'::'VG-MOB-LOG' to 'OD-4';
    #OccursIn dependency from 'VG-MOB'::'VG-MOB-LOG' to 'OD-5';
    #OccursIn dependency from 'VG-MOB'::'VG-MOB-CREW' to 'OD-4';
    part def <'CR-CPC'> 'Crew Portable Carrier' :> LogisticsCarrier {
        doc /* Small box-like pressurized containers carried by one or two EVA-suited crew; deliverable individually including co-manifest on HLS; require crew EVA time to move, load, pass airlocks, clean, stow and manipulate. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Initial Surface Habitat Logistics"; quote = "small, box-like pressurized containers that may be carried by one or two EVA-suited crew members"; }
        attribute pressurized = true;
        attribute crewCarriersMin = 1;
        attribute crewCarriersMax = 2;
        ref part : 'HLS';
        attribute order = 1;
    }
    part def <'CR-TANK'> 'Pressurized Tank' :> LogisticsCarrier {
        doc /* Holds and delivers resupply of oxygen and nitrogen, interfacing with habitable element life support systems. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Initial Surface Habitat Logistics"; quote = "Pressurized Tanks can hold and deliver necessary resupply of oxygen and nitrogen"; }
        attribute pressurized = true;
        attribute contents = "oxygen and nitrogen";
        attribute order = 2;
    }
    part def <'CR-PALLET'> 'Logistics Pallet' :> LogisticsCarrier {
        doc /* Palletized CPCs/Tanks aggregate CPC units or tanks on a standardized logistics interface; unpressurized; a fully loaded pallet is ~2 t delivered including structure, pressurized packaging, gas storage and cargo; PR pallets mostly support outfitting and contingency. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Pressurized Rover Logistics"; quote = "A fully loaded pallet has an approximate delivered mass of 2 metric tons"; }
        attribute pressurized = false;
        attribute deliveredMass = 2 [SI::tonne];
        attribute <'AS-CREW'> 'Crew-sustaining cargo' {
            doc /* Representative share of a 2-ton logistics pallet's delivered mass: Crew-sustaining cargo. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Pressurized Rover Logistics > Representative Mass Allocation for a 2-ton Logistics Pallet"; quote = "| Crew-sustaining cargo | ~27-32% |"; }
            attribute shareMin = 27 { doc /* in percent */ }
            attribute shareMax = 32 { doc /* in percent */ }
            attribute order = 1;
        }
        attribute <'AS-PKG'> 'Packaging (CPCs and CTBs)' {
            doc /* Representative share of a 2-ton logistics pallet's delivered mass: Packaging (CPCs and CTBs). */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Pressurized Rover Logistics > Representative Mass Allocation for a 2-ton Logistics Pallet"; quote = "| Packaging (CPCs, CTBs) | ~20-25% |"; }
            attribute shareMin = 20 { doc /* in percent */ }
            attribute shareMax = 25 { doc /* in percent */ }
            attribute order = 2;
        }
        attribute <'AS-STRUCT'> 'Pallet structure' {
            doc /* Representative share of a 2-ton logistics pallet's delivered mass: Pallet structure. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Pressurized Rover Logistics > Representative Mass Allocation for a 2-ton Logistics Pallet"; quote = "| Pallet structure | ~33% |"; }
            attribute share = 33 { doc /* in percent */ }
            attribute order = 3;
        }
        attribute <'AS-GAS'> 'Gas tanks' {
            doc /* Representative share of a 2-ton logistics pallet's delivered mass: Gas tanks. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Pressurized Rover Logistics > Representative Mass Allocation for a 2-ton Logistics Pallet"; quote = "| Gas tanks | ~15% |"; }
            attribute share = 15 { doc /* in percent */ }
            attribute order = 4;
        }
        attribute order = 3;
    }
    part def <'CR-MC'> 'Mated Carrier' :> LogisticsCarrier {
        doc /* Pressurized IVA-compatible carrier (~4-5 t loaded) that mates with a surface habitat, reducing reliance on CPCs, streamlining crew operations and shifting trades to integrated carrier design, reusability and utility; a lunar base-enabling capability. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Initial Surface Habitat Logistics"; quote = "Mated Carriers are a lunar base-enabling capability."; }
        attribute pressurized = true;
        attribute loadedMassMin = 4 [SI::tonne];
        attribute loadedMassMax = 5 [SI::tonne];
        attribute order = 4;
    }
    use case def <'LS-PR-7'> 'Two crew in Pressurized Rover for about 7 days' :> LogisticsScenario {
        doc /* Delivery: 1 unpressurized pallet; approx. delivered logistics mass ~2 tons. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Pressurized Rover Logistics > Delivered Logistics by Mission Scenario (Planning Estimates)"; quote = "2-Crew in PR (~7 days)"; }
        attribute crew = 2;
        attribute durationDays = 7 [SI::day];
        attribute mass = 2 [SI::tonne];
        attribute palletCount = 1;
        ref part : 'PR';
        attribute order = 1;
    }
    #Uses dependency from 'LS-PR-7' to 'CR-PALLET';
    use case def <'LS-PR-28'> 'Two crew in Pressurized Rover for about 28 days' :> LogisticsScenario {
        doc /* Delivery: ~2+ unpressurized pallets; approx. delivered logistics mass ~4+ tons. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Pressurized Rover Logistics > Delivered Logistics by Mission Scenario (Planning Estimates)"; quote = "2-crew in PR (~28 days)"; }
        attribute crew = 2;
        attribute durationDays = 28 [SI::day];
        attribute mass = 4 [SI::tonne] { doc /* at least */ }
        attribute palletCount = 2 { doc /* at least */ }
        ref part : 'PR';
        attribute order = 2;
    }
    #Uses dependency from 'LS-PR-28' to 'CR-PALLET';
    use case def <'LS-HAB-28'> 'Two crew in Surface Habitat for about 28 days' :> LogisticsScenario {
        doc /* Delivery: 1x pressurized mated carrier + TBD palletized (may need additional cargo, e.g. tanks, via external pallet); approx. delivered logistics mass ~4-5 tons. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Pressurized Rover Logistics > Delivered Logistics by Mission Scenario (Planning Estimates)"; quote = "2 crew in Surface Habitat (~28 days)"; }
        attribute crew = 2;
        attribute durationDays = 28 [SI::day];
        attribute massMin = 4 [SI::tonne];
        attribute massMax = 5 [SI::tonne];
        attribute matedCarrierCount = 1;
        attribute palletCount = "TBD";
        attribute order = 3;
    }
    #Uses dependency from 'LS-HAB-28' to 'CR-MC';
    #Uses dependency from 'LS-HAB-28' to 'CR-PALLET';
    use case def <'VG-LOG'> 'Logistics vignette' :> OperationalVignette {
        doc /* In Phase 3 logistics operate as a coordinated surface network moving cargo from landing sites to key operational regions on a cadence supporting sustained operations. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Capability Vignette: Logistics"; quote = "logistics systems operate as a coordinated surface network that moves cargo from landing sites to key operational regions"; }
        action <'VS-LOG-1'> 'Landers deliver mated carriers and pallets' : ScenarioStep {
            doc /* Cargo landers deliver pressurized mated carriers and unpressurized pallets. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Capability Vignette: Logistics"; quote = "Cargo landers deliver pressurized mated carriers and unpressurized pallets"; }
            attribute :>> order = 1;
        }
        action <'VS-LOG-2'> 'Mobility retrieves and transports cargo' : ScenarioStep {
            doc /* Mobility assets retrieve and transport cargo to habitation sites, logistics depots or staging areas. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Capability Vignette: Logistics"; quote = "mobility assets retrieve and transport to habitation sites, logistics depots, or staging areas"; }
            attribute :>> order = 2;
        }
        action <'VS-LOG-3'> 'Mate pressurized carriers for IVA transfer' : ScenarioStep {
            doc /* At compatible elements pressurized carriers mate to surface mating interfaces for intravehicular transfer, reducing EVA workload. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Capability Vignette: Logistics"; quote = "pressurized carriers are mated directly to surface mating interfaces"; }
            attribute :>> order = 3;
        }
        action <'VS-LOG-4'> 'Reposition pallets and remove waste' : ScenarioStep {
            doc /* Mobility systems reposition pallets, support waste removal and enable resupply for distributed sites. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Capability Vignette: Logistics"; quote = "Mobility systems reposition pallets, support waste removal, and enable routine resupply for distributed mission sites."; }
            attribute :>> order = 4;
        }
        action <'VS-LOG-5'> 'Condition carriers via power and data' : ScenarioStep {
            doc /* Carriers are conditioned through integrated power and data connections while mobility teams coordinate pallet movement. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Capability Vignette: Logistics"; quote = "Logistics carriers are conditioned as needed through integrated power and data connections"; }
            attribute :>> order = 5;
        }
        action <'VS-LOG-6'> 'Deliver supplies on cadence' : ScenarioStep {
            doc /* Consumables, gas, water, maintenance hardware and science payloads are delivered on a cadence supporting sustained operations. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Capability Vignette: Logistics"; quote = "consumables, gas, water, maintenance hardware, and science payloads are delivered on a cadence"; }
            attribute :>> order = 6;
        }
    }
    #OccursIn dependency from 'VG-LOG' to 'OD-5';
    #OccursIn dependency from 'VG-LOG' to moonBase::'PH-3';
    #OccursIn dependency from 'VG-LOG' to moonBase::'PH-3';
    #Uses dependency from 'VG-LOG'::'VS-LOG-1' to 'CR-MC';
    #Uses dependency from 'VG-LOG'::'VS-LOG-1' to 'CR-PALLET';
    #Uses dependency from 'VG-LOG'::'VS-LOG-3' to 'CR-MC';
    use case def <'VG-HAB'> 'Habitation vignette' :> OperationalVignette {
        doc /* In Phase 3 habitation elements form a connected pressurized complex, the central operational hub for a stable human presence at the lunar South Pole. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Habitation > Operational Vignette: Habitation"; quote = "the habitation elements form a connected pressurized complex that supports long duration crew missions"; }
        action <'VS-HAB-1'> 'Relocate and mate modules' : ScenarioStep {
            doc /* After delivery modules are relocated by mobility systems and connected through surface mating interfaces into a contiguous pressurized environment. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Habitation > Operational Vignette: Habitation"; quote = "individual modules are relocated into position by mobility systems and connected through surface mating interfaces"; }
            attribute :>> order = 1;
        }
        action <'VS-HAB-2'> 'Integrated region supports crew functions' : ScenarioStep {
            doc /* The assembled region supports life support, sleeping quarters, hygiene, exercise, laboratories, medical functions and utilization spaces. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Habitation > Operational Vignette: Habitation"; quote = "supports life support, sleeping quarters, hygiene facilities, exercise areas, laboratories, medical functions, and utilization spaces"; }
            attribute :>> order = 2;
        }
        action <'VS-HAB-3'> 'Crew work through intravehicular pathways' : ScenarioStep {
            doc /* Crews move between modules via intravehicular pathways coordinating science, planning, maintenance and teleoperations from inside. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Habitation > Operational Vignette: Habitation"; quote = "Crews move between modules through intravehicular pathways"; }
            attribute :>> order = 3;
        }
        action <'VS-HAB-4'> 'Connect external utilities' : ScenarioStep {
            doc /* External utilities connect the complex to power, communications and data nodes through extended shadow periods. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Habitation > Operational Vignette: Habitation"; quote = "External utilities connect the complex to power, communications, and data nodes"; }
            attribute :>> order = 4;
        }
        action <'VS-HAB-5'> 'Surface-dock logistics carriers' : ScenarioStep {
            doc /* Pressurized logistics carriers are surface-docked for IVA supply transfer and waste and trash offload without EVA. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Habitation > Operational Vignette: Habitation"; quote = "enabling waste and trash offload without EVA"; }
            attribute :>> order = 5;
        }
    }
    #OccursIn dependency from 'VG-HAB' to 'OD-6';
    #OccursIn dependency from 'VG-HAB' to moonBase::'PH-3';
    #OccursIn dependency from 'VG-HAB' to moonBase::'PH-3';
}
