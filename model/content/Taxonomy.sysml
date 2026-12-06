package Taxonomy {
    private import SEMethod::*;
    private import ADDTailoring::*;
    private import StakeholderExpectations::*;
    private import ConOps::*;
    private import Functions::*;
    private import Elements::*;
    private import Gaps::*;
    private import Decisions::*;
    private import Discrepancies::*;
    private import Judgments::*;
    private import Traces::*;
    private import Campaigns::*;
    private import OperationalVision::*;
    private import Strategy::*;

    view <'SA-A'> 'Autonomous Systems and Robotics' : SubArchitecture {
        doc /* The Autonomous Systems and Robotics sub-architecture integrates the unique and complementary capabilities of humans and robotic systems to maximize crew efficiency, provide needed capabilities during uncrewed mission phases, and expand exploration, science, and utilization opportunities across the architecture. Robots are not only well suited to tedious, highly repetitive, or hazardous tasks, but can also augment the abilities of human explorers through tailored suites of instruments or capabilities. This assistance enables crew to focus on higher-priority activities and improves safety without sacrificing operational effectiveness or mission reach. Mobile robotics can also improve access to areas of scientific interest; asset handling, repositioning, and utilization; logistics management; and infrastructure assembly, outfitting, and maintenance. They also enable robotic reconnaissance (e.g., scouting, surveying, mapping, collecting samples) in advance of crewed missions. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Sub-Architectures"; }
        attribute :>> letter = "A";
        viewpoint :>> vp {
            frame Gaps::'TG-1001';
            frame Gaps::'TG-1003';
            frame Gaps::'TG-1004';
            frame Gaps::'TG-1002';
            frame Gaps::'TG-1005';
        }
        view <'FA-A-100'> 'Robotic Assistance' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-A-101 L';
            expose 'FN-A-102 L';
            expose 'FN-A-103 L';
            expose 'FN-A-104 L';
            expose 'FN-A-105 L';
            expose 'UC-A-101 L';
            expose 'UC-A-103 L';
            expose 'UC-A-104 L';
            expose 'UC-A-105 L';
            expose 'UC-A-106 L';
        }
        view <'FA-A-200'> 'Control of Robotics' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-A-201 L';
            expose 'FN-A-202 L';
            expose 'UC-A-201 L';
        }
        view <'FA-A-300'> 'Robotic Safeguards' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-A-301 L';
            expose 'FN-A-302 L';
            expose 'UC-A-301 L';
        }
        view <'FA-A-400'> 'Element Autonomy' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-A-401 L';
            expose 'FN-A-402 L';
            expose 'FN-A-403 L';
            expose 'FN-A-404 L';
            expose 'UC-A-401 L';
            expose 'UC-A-402 L';
        }
    }
    view <'SA-C'> 'Communications and PNT Systems' : SubArchitecture {
        doc /* Communications and Positioning, Navigation, and Timing Systems.

The Communications and Positioning, Navigation, and Timing (C&PNT) sub-architecture enables transmission and reception of end-to-end data flows and exploitable signals across all exploration assets. It provides services to accurately and precisely determine current location and orientation; determine path to desired position; and acquire and maintain accurate and precise time from a coordinated lunar time standard traceable to Earth's Coordinated Universal Time. C&PNT sub-architecture considerations include service regions, delivery mechanisms, and user burden, as well as how they evolve through the segments. Additionally, minimizing manual network management and maximizing interoperability of C&PNT services are key considerations in establishing an architecture that supports many different providers and users (e.g., government, commercial, scientific, international). The C&PNT sub-architecture and concept of operations will mature in response to user needs. Services may improve (e.g., with high-throughput optical and radio frequency links, autonomous network management, higher accuracy, increased capacity and availability, additional cislunar and lunar surface infrastructure), and service regions may expand beyond the lunar South Pole. Positioning, navigation, and timing (PNT) services may grow to realize Global Navigation Satellite System (GNSS)–like capabilities, providing extended regional or global services. More accurate PNT information will empower precision navigation, tracking, surveying, geolocation services, and temporal and spatial science. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Sub-Architectures"; }
        attribute :>> letter = "C";
        viewpoint :>> vp {
            frame Gaps::'TG-0103';
            frame Gaps::'TG-0101';
            frame Gaps::'TG-0104';
            frame Gaps::'TG-0102';
        }
        view <'FA-C-100'> 'Communication' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-C-101 L';
            expose 'FN-C-103 L';
            expose 'FN-C-105 L';
            expose 'FN-C-106 L';
            expose 'FN-C-107 L';
            expose 'FN-C-108 L';
            expose 'UC-C-101 L';
            expose 'UC-C-102 L';
            expose 'UC-C-103 L';
            expose 'UC-C-104 L';
        }
        view <'FA-C-200'> 'PNT' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-C-201 L';
            expose 'FN-C-202 L';
            expose 'FN-C-203 L';
            expose 'FN-C-204 L';
            expose 'FN-C-205 L';
            expose 'UC-C-201 L';
            expose 'UC-C-202 L';
            expose 'UC-C-203 L';
            expose 'UC-C-204 L';
            expose 'UC-C-205 L';
            expose 'UC-C-206 L';
            expose 'UC-C-207 L';
        }
    }
    view <'SA-D'> 'Data Systems and Management' : SubArchitecture {
        doc /* The Data Systems and Management sub-architecture includes capabilities that work together to manage, compute, store, secure, and protect data within acceptable latency constraints for use throughout the architecture. This sub-architecture is tightly coupled with the C&PNT, Human Systems, and Autonomous Systems and Robotics sub-architectures and considers data interoperability and availability across the architecture. This sub-architecture encompasses the comprehensive framework that governs how the architecture manages, uses, and stores data as well as the subset of tools, models, processes, representations, and technologies designed to capture, store, process, and retrieve data efficiently and securely. From small-scale payloads to large, complex mission sequences, effective data management across the architecture ensures that NASA can derive valuable insights can be derived from raw data. The sub-architecture defines avionics and software systems; logical and conceptual data models using element-level data specifications; and relationships between elements. It addresses environment-tolerant avionics hardware; related software and databases; and systems that organize and maintain data. Sub-architecture responsibilities include analyzing data handling across communications and computational systems to ensure effective use of bandwidth and interoperability between current and future technologies. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Sub-Architectures"; }
        attribute :>> letter = "D";
        viewpoint :>> vp {
            frame Gaps::'TG-0201';
            frame Gaps::'TG-0202';
        }
        view <'FA-D-100'> 'Data Storage' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-D-101 L';
            expose 'FN-D-103 L';
            expose 'FN-D-105 L';
            expose 'UC-D-101 L';
        }
        view <'FA-D-200'> 'Data Processing' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-D-201 L';
            expose 'FN-D-203 L';
            expose 'UC-D-201 L';
        }
    }
    view <'SA-H'> 'Habitation Systems' : SubArchitecture {
        doc /* The Habitation Systems sub-architecture comprises controlled environments that ensure crew health and performance over the course of missions. The sub-architecture encompasses many exploration assets and capabilities throughout the architecture, each tailored to suit specific locations and the environments (e.g., deep space, lunar surface, Martian surface). Habitation functions include environmental control, life support, thermal control, EVA support, crew habitability (e.g., hygiene, nutrition, waste management, sleep, exercise), crew health, and crew survival. Habitation structures can vary drastically and can include modular, connected, pressurized volumes of various materials (e.g., inflatable soft goods, metallic structures, in-situ constructed components). Habitats scale in size and complexity based on crew size, mission duration, operational environment, and their ability to share functionality through interfaces with other exploration systems (e.g., consumables and power transfer). Other factors like gravity environment, crew tasks, and required crew motions also factor into overall volume. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Sub-Architectures"; }
        attribute :>> letter = "H";
        viewpoint :>> vp {
            frame Gaps::'TG-0301';
            frame Gaps::'TG-0303';
            frame Gaps::'TG-0304';
            frame Gaps::'TG-0305';
            frame Gaps::'TG-0302';
            frame Gaps::'TG-0307';
            frame Gaps::'TG-0306';
            frame Gaps::'TG-0308';
        }
        view <'FA-H-100'> 'Crewed' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-H-101 L';
            expose 'FN-H-102 L';
            expose 'FN-H-103 L';
            expose 'UC-H-101 L';
            expose 'UC-H-102 L';
            expose 'UC-H-105 L';
        }
        view <'FA-H-200'> 'Uncrewed' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-H-201 L';
            expose 'UC-H-201 L';
        }
    }
    view <'SA-X'> 'Human Systems' : SubArchitecture {
        doc /* The Human Systems sub-architecture comprises the capabilities of flight crew, ground/mission teams, and systems required to develop and execute safe and successful crewed and uncrewed missions. The sub-architecture focuses on providing an integrated, multidisciplinary, human-centered approach to design, development, operation, and performance of systems. While Human Systems is tightly coupled with all the other sub-architectures, it is also unique from hardware-based sub-architectures and includes the domains of human factors, habitability and environment, operations, training, maintainability and supportability, and safety. Thus, the Human Systems sub-architecture addresses human health and well-being, safety, risks, concept of operations, human/hardware/software interfaces and interactions in various environments, functional architecture, design integration, requirements development, verification and validation, and flight certification considerations. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Sub-Architectures"; }
        attribute :>> letter = "X";
        viewpoint :>> vp {
            frame Gaps::'TG-0406';
            frame Gaps::'TG-0405';
            frame Gaps::'TG-0403';
            frame Gaps::'TG-0404';
            frame Gaps::'TG-0401';
            frame Gaps::'TG-0402';
        }
        view <'FA-X-100'> 'Medical' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-X-101 L';
            expose 'FN-X-103 L';
            expose 'UC-X-101 L';
            expose 'UC-X-103 L';
        }
        view <'FA-X-200'> 'Training' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-X-201 L';
            expose 'UC-X-201 L';
            expose 'UC-X-203 L';
        }
    }
    view <'SA-G'> 'Infrastructure Support' : SubArchitecture {
        doc /* The Infrastructure Support sub-architecture comprises systems supporting crewed and robotic operations across the Earth (ground), in space, and in extraterrestrial surface domains. It includes the facilities, systems, equipment, and services required to support other sub-architectures. Many exploration activities require additional equipment and support functions. For example, ground processing and landing and recovery of spaceflight elements and logistics items support the Transportation sub-architecture. On the lunar surface, equipment for handling, accessing, and transferring dry goods and fluid commodities; common and portable lighting support equipment; and prepared regolith structures are all likely to be shared across sub-architectures. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Sub-Architectures"; }
        attribute :>> letter = "G";
        viewpoint :>> vp {
            frame Gaps::'TG-0501';
            frame Gaps::'TG-0505';
            frame Gaps::'TG-0504';
            frame Gaps::'TG-0503';
            frame Gaps::'TG-0502';
        }
        view <'FA-G-100'> 'Launch Services' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-G-101 L';
            expose 'FN-G-102 L';
            expose 'FN-G-103 L';
            expose 'FN-G-104 L';
            expose 'FN-G-105 L';
            expose 'FN-G-106 L';
            expose 'FN-G-107 L';
            expose 'UC-G-101 L';
        }
        view <'FA-G-200'> 'Recovery' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-G-201 L';
            expose 'FN-G-202 L';
            expose 'FN-G-203 L';
            expose 'FN-G-204 L';
            expose 'FN-G-205 L';
            expose 'FN-G-206 L';
            expose 'FN-G-207 L';
            expose 'UC-G-201 L';
            expose 'UC-G-202 L';
        }
        view <'FA-G-300'> 'Astronaut Ground Training' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'UC-G-301 L';
        }
    }
    view <'SA-I'> 'In-situ Resource Utilization Systems' : SubArchitecture {
        doc /* The  In-situ Resource Utilization Systems (ISRU) sub-architecture comprises systems designed to generate products or consumables from local resources on exploration missions. ISRU involves locating, mapping, and estimating extraterrestrial resource reserves and then extracting and processing them to generate products instead. The practice of ISRU reduces mission dependance on delivering products and consumables from Earth. As humans stay longer and go farther into space, ISRU practices empower Earth independence and more sustainable commercial operations. ISRU starts with resource identification, characterization, and mapping. This can include natural resources (e.g., regolith, water, atmosphere, etc.) and mission waste (e.g., crew trash, discarded hardware, etc.) ISRU production opportunities that can reduce mission cost or enable new operations include water, oxygen, and metals; human consumables and food production; feedstock for construction, manufacturing, and energy; and commodities for transportation vehicles, mobility systems, and propellant depots. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Sub-Architectures"; }
        attribute :>> letter = "I";
        viewpoint :>> vp {
            frame Gaps::'TG-0605';
            frame Gaps::'TG-0603';
            frame Gaps::'TG-0601';
            frame Gaps::'TG-0604';
            frame Gaps::'TG-0606';
        }
        view <'FA-I-100'> 'Resource Production' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-I-101 L';
            expose 'FN-I-102 L';
            expose 'FN-I-103 L';
            expose 'FN-I-104 L';
            expose 'FN-I-105 L';
            expose 'FN-I-106 L';
            expose 'FN-I-107 L';
            expose 'FN-I-108 L';
            expose 'UC-I-101 L';
            expose 'UC-I-102 L';
            expose 'UC-I-103 L';
            expose 'UC-I-104 L';
            expose 'UC-I-105 L';
            expose 'UC-I-106 L';
        }
        view <'FA-I-200'> 'Construction' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-I-201 L';
            expose 'FN-I-202 L';
            expose 'FN-I-203 L';
            expose 'FN-I-204 L';
            expose 'FN-I-205 L';
            expose 'FN-I-206 L';
            expose 'FN-I-207 L';
            expose 'UC-I-201 L';
            expose 'UC-I-202 L';
            expose 'UC-I-203 L';
            expose 'UC-I-204 L';
        }
    }
    view <'SA-L'> 'Logistics Systems' : SubArchitecture {
        doc /* The Logistics Systems sub-architecture includes systems and capabilities needed for packaging, handling, staging, and transferring logistics items. These items include equipment, materials, supplies, and consumables needed to meet functional needs. The sub-architecture also includes approaches and capabilities for addressing trash and waste management (including meeting planetary protection requirements). Initially, logistics items and consumables are limited to those that arrive with crew. As time advances, the architecture introduces additional capabilities that fulfill broadening logistics needs, including supporting longer durations (e.g., for Mars missions). As the sub-architecture matures, it takes advantage of increased automation and/or in-situ sourcing of logistics resources. The amount and types of logistics items needed, along with their interfaces with surface elements, drive the type and quantity of the logistics carriers needed. Carrier types could include those suitable for EVA transfer (e.g., carriable through a hatch or an airlock). */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Sub-Architectures"; }
        attribute :>> letter = "L";
        viewpoint :>> vp {
            frame Gaps::'TG-0701';
            frame Gaps::'TG-0702';
        }
        expose 'FN-L-401 L';
        expose 'FN-L-402 L';
        expose 'FN-L-403 L';
        view <'FA-L-100'> 'Mating' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-L-101 L';
        }
        view <'FA-L-200'> 'Logisitcs Transfer' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-L-201 L';
            expose 'FN-L-202 L';
            expose 'FN-L-203 L';
            expose 'FN-L-205 L';
            expose 'UC-L-201 L';
            expose 'UC-L-202 L';
        }
        view <'FA-L-300'> 'Waste' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-L-301 L';
        }
    }
    view <'SA-M'> 'Mobility Systems' : SubArchitecture {
        doc /* The Mobility Systems sub-architecture comprises capabilities that convey crew and/or cargo on and around a destination, including EVA systems. It spans robotic and crewed systems with both pressurized and unpressurized capabilities that extend exploration and utilization ranges. For the Human Lunar Return segment, spacesuits provide local lunar surface mobility. As the sub-architecture progresses to later segments, NASA adds mobility systems that provide unpressurized and pressurized local surface mobility for crewed and uncrewed periods. These systems provide faster and farther traverses as well as significantly increased carrying capacity. Autonomous and/or tele-operations enable key activities during uncrewed periods such as logistics resupply, outfitting, laying and connecting cables, and additional science and utilization opportunities. Additional capabilities provided by this sub-architecture may include the aggregation of infrastructure, including for larger elements like habitation and power systems. Associated mobility elements would transport these systems (up to 15 tons) from landing sites to points of use, which can be kilometers away in mountainous terrain. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Sub-Architectures"; }
        attribute :>> letter = "M";
        viewpoint :>> vp {
            frame Gaps::'TG-0805';
            frame Gaps::'TG-0806';
            frame Gaps::'TG-0801';
            frame Gaps::'TG-0807';
            frame Gaps::'TG-0808';
            frame Gaps::'TG-0804';
            frame Gaps::'TG-0802';
            frame Gaps::'TG-0803';
        }
        expose 'FN-M-701 L';
        view <'FA-M-100'> 'EVA' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-M-101 L';
            expose 'FN-M-102 L';
            expose 'FN-M-103 L';
            expose 'UC-M-101 L';
            expose 'UC-M-103 L';
        }
        view <'FA-M-200'> 'Ingress/Egress' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-M-201 L';
            expose 'FN-M-202 L';
            expose 'FN-M-203 L';
        }
        view <'FA-M-300'> 'Crew Mobility' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-M-302 L';
            expose 'FN-M-303 L';
            expose 'FN-M-304 L';
            expose 'FN-M-305 L';
            expose 'UC-M-301 L';
            expose 'UC-M-302 L';
            expose 'UC-M-303 L';
        }
        view <'FA-M-400'> 'Cargo Unloading' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-M-401 L';
            expose 'FN-M-402 L';
            expose 'FN-M-403 L';
            expose 'UC-M-401 L';
            expose 'UC-M-402 L';
        }
        view <'FA-M-500'> 'Cargo Repositioining' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-M-501 L';
            expose 'FN-M-502 L';
            expose 'FN-M-503 L';
            expose 'FN-M-504 L';
            expose 'FN-M-505 L';
            expose 'FN-M-506 L';
            expose 'FN-M-507 L';
            expose 'FN-M-508 L';
            expose 'FN-M-509 L';
            expose 'FN-M-510 L';
        }
        view <'FA-M-600'> 'Asset Relocation' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-M-601 L';
            expose 'FN-M-602 L';
            expose 'UC-M-601 L';
            expose 'UC-M-602 L';
        }
    }
    view <'SA-P'> 'Power Systems' : SubArchitecture {
        doc /* The Power Systems sub-architecture comprises capabilities that supply electrical energy to elements and exploration assets. These capabilities include components and hardware for power generation (e.g., solar arrays, fission surface power), power distribution (e.g., electrical cables, induction, power management, control and distribution electronics), and energy storage (e.g., batteries, regenerative fuel cells). Interoperability is a key aspect of the Power Systems sub-architecture. This includes standardization of power interfaces (i.e., either hard or inductive connections) and the development of compatible power quality standards. The power sub-architecture includes coordination of missions where elements provide their own power as well as developing electrical energy infrastructure to support future needs and an over-all robust, resilient, and reliable architecture. Initially, the architecture presumes that each element and exploration asset can provide the power and energy storage needed to perform their intended missions. As the architecture progresses, the sub-architecture expands to include options such as internal augmentation, external augmentation, and/or a lunar power grid (utilizing standard bi-directional power interfaces). The potential use of multiple power units enables a broader deployment strategy with an increase in operational locations and enhanced capabilities for users. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Sub-Architectures"; }
        attribute :>> letter = "P";
        viewpoint :>> vp {
            frame Gaps::'TG-0903';
            frame Gaps::'TG-0901';
            frame Gaps::'TG-0902';
        }
        view <'FA-P-100'> 'Generation' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-P-101 L';
            expose 'FN-P-102 L';
            expose 'UC-P-101 L';
            expose 'UC-P-102 L';
        }
        view <'FA-P-200'> 'Storage' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-P-201 L';
            expose 'FN-P-202 L';
        }
        view <'FA-P-300'> 'Distribution' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-P-301 L';
            expose 'FN-P-302 L';
            expose 'FN-P-305 L';
            expose 'UC-P-301 L';
            expose 'UC-P-302 L';
        }
        view <'FA-P-400'> 'Utilization Power' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-P-401 L';
            expose 'FN-P-402 L';
        }
        view <'FA-P-500'> 'Contingency' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'UC-P-501 L';
            expose 'UC-P-502 L';
        }
    }
    view <'SA-T'> 'Transportation Systems' : SubArchitecture {
        doc /* The Transportation Systems sub-architecture comprises capabilities that provide transportation functions for all phases of Moon and Mars exploration for both crew and cargo. This includes launch; transportation through space; entry, descent, and landing; ascent; and Earth re-entry. Transportation systems interface with a variety of systems and payloads in a variety of space and surface environments. These include habitation and other human support systems, ground and in-space communications systems, as well as refueling or recharging systems. Initial lunar segments will include transportation capabilities for the transit of crew and cargo to cislunar space, the landing of crew and cargo on the lunar surface, ascent of crew and limited cargo to cislunar space, and the safe return of crew and cargo to Earth. As missions expand to Mars, the transportation sub-architecture will evolve to include Mars transit; entry, descent, and landing; and ascent systems for cargo and crew. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Sub-Architectures"; }
        attribute :>> letter = "T";
        viewpoint :>> vp {
            frame Gaps::'TG-1103';
            frame Gaps::'TG-1104';
            frame Gaps::'TG-1101';
            frame Gaps::'TG-1105';
            frame Gaps::'TG-1107';
            frame Gaps::'TG-1106';
            frame Gaps::'TG-1102';
        }
        view <'FA-T-100'> 'Crew Transportation' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-T-101 L';
            expose 'FN-T-102 L';
            expose 'FN-T-103 L';
            expose 'FN-T-104 L';
            expose 'FN-T-105 L';
            expose 'FN-T-106 L';
            expose 'FN-T-107 L';
            expose 'FN-T-108 L';
            expose 'FN-T-109 L';
            expose 'FN-T-110 L';
            expose 'FN-T-111 L';
            expose 'FN-T-112 L';
            expose 'FN-T-113 L';
            expose 'UC-T-101 L';
            expose 'UC-T-102 L';
            expose 'UC-T-105 L';
            expose 'UC-T-106 L';
            expose 'UC-T-107 L';
            expose 'UC-T-108 L';
        }
        view <'FA-T-200'> 'Cargo Transportation' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-T-201 L';
            expose 'FN-T-202 L';
            expose 'FN-T-203 L';
            expose 'FN-T-204 L';
            expose 'FN-T-205 L';
            expose 'FN-T-206 L';
            expose 'FN-T-207 L';
            expose 'FN-T-208 L';
            expose 'FN-T-209 L';
            expose 'FN-T-210 L';
            expose 'FN-T-211 L';
            expose 'FN-T-212 L';
            expose 'UC-T-201 L';
            expose 'UC-T-202 L';
            expose 'UC-T-203 L';
            expose 'UC-T-204 L';
        }
        view <'FA-T-300'> 'Cargo Conditioning' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-T-301 L';
            expose 'FN-T-302 L';
            expose 'FN-T-303 L';
            expose 'FN-T-304 L';
            expose 'FN-T-305 L';
            expose 'FN-T-306 L';
            expose 'FN-T-307 L';
            expose 'FN-T-308 L';
            expose 'FN-T-309 L';
            expose 'UC-T-301 L';
            expose 'UC-T-302 L';
            expose 'UC-T-303 L';
            expose 'UC-T-304 L';
            expose 'UC-T-305 L';
            expose 'UC-T-306 L';
            expose 'UC-T-307 L';
            expose 'UC-T-308 L';
            expose 'UC-T-310 L';
        }
        view <'FA-T-400'> 'Landing' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-T-401 L';
            expose 'FN-T-402 L';
            expose 'FN-T-403 L';
            expose 'UC-T-401 L';
            expose 'UC-T-402 L';
        }
        view <'FA-T-500'> 'Contingency' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'UC-T-501 L';
        }
    }
    view <'SA-U'> 'Utilization Systems' : SubArchitecture {
        doc /* Utilization encompasses a range of activities that occur as part of the exploration campaign. These include science, research, test and evaluation, public outreach, education, and industrialization. The Utilization Systems sub-architecture comprises capabilities whose primary function is accomplishing these science, technology, and other activities, including sample and utilization cargo return to Earth. All sub-architectures ultimately support utilization; and utilization systems levy functions and use cases across all other sub-architectures. For instance, the return of a frozen lunar surface sample would not only necessitate the use of dedicated utilization payloads and equipment for collection, stowage, and conditioning, but also leverage systems such as mobility and C&PNT to reach the sample, power for long-term surface stowage, and transportation and ground systems to return the sample to a facility on Earth. Similarly, some items may serve multiple functions (e.g., engineering cameras designed for operations but can provide valuable data to science). However, the Utilization Systems sub-architecture includes systems that focus primarily on utilization. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Sub-Architectures"; }
        attribute :>> letter = "U";
        viewpoint :>> vp {
            frame Gaps::'TG-1201';
            frame Gaps::'TG-1202';
        }
        view <'FA-U-100'> 'Observation' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-U-101 L';
            expose 'FN-U-102 L';
            expose 'FN-U-103 L';
            expose 'UC-U-101 L';
            expose 'UC-U-102 L';
            expose 'UC-U-103 L';
            expose 'UC-U-104 L';
            expose 'UC-U-105 L';
            expose 'UC-U-106 L';
            expose 'UC-U-107 L';
            expose 'UC-U-108 L';
        }
        view <'FA-U-200'> 'Resource Provision' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-U-203 L';
            expose 'FN-U-204 L';
            expose 'FN-U-206 L';
            expose 'UC-U-201 L';
            expose 'UC-U-204 L';
        }
        view <'FA-U-300'> 'Recover Samples' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-U-301 L';
            expose 'FN-U-302 L';
            expose 'FN-U-303 L';
            expose 'FN-U-304 L';
            expose 'FN-U-305 L';
            expose 'FN-U-306 L';
            expose 'UC-U-301 L';
            expose 'UC-U-302 L';
            expose 'UC-U-303 L';
            expose 'UC-U-304 L';
            expose 'UC-U-305 L';
            expose 'UC-U-306 L';
            expose 'UC-U-307 L';
            expose 'UC-U-308 L';
        }
        view <'FA-U-400'> 'Store Samples' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-U-401 L';
            expose 'FN-U-402 L';
            expose 'FN-U-403 L';
            expose 'FN-U-404 L';
            expose 'FN-U-405 L';
            expose 'FN-U-406 L';
            expose 'FN-U-407 L';
            expose 'FN-U-408 L';
            expose 'FN-U-409 L';
            expose 'FN-U-410 L';
            expose 'FN-U-411 L';
            expose 'FN-U-412 L';
            expose 'FN-U-413 L';
            expose 'FN-U-414 L';
            expose 'FN-U-415 L';
            expose 'FN-U-416 L';
        }
        view <'FA-U-500'> 'Propellant Demonstration' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-U-501 L';
            expose 'FN-U-502 L';
            expose 'FN-U-503 L';
            expose 'FN-U-504 L';
            expose 'FN-U-505 L';
            expose 'FN-U-506 L';
            expose 'FN-U-507 L';
            expose 'FN-U-509 L';
            expose 'UC-U-501 L';
            expose 'UC-U-503 L';
            expose 'UC-U-504 L';
        }
        view <'FA-U-600'> 'ECLSS Demonstration' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'FN-U-601 L';
            expose 'FN-U-602 L';
            expose 'UC-U-602 L';
            expose 'UC-U-603 L';
        }
        view <'FA-U-700'> 'Science' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'UC-U-701 L';
            expose 'UC-U-702 L';
            expose 'UC-U-703 L';
            expose 'UC-U-704 L';
            expose 'UC-U-705 L';
            expose 'UC-U-709 L';
            expose 'UC-U-710 L';
            expose 'UC-U-711 L';
            expose 'UC-U-712 L';
            expose 'UC-U-714 L';
            expose 'UC-U-716 L';
            expose 'UC-U-717 L';
            expose 'UC-U-718 L';
            expose 'UC-U-719 L';
            expose 'UC-U-720 L';
            expose 'UC-U-723 L';
            expose 'UC-U-724 L';
            expose 'UC-U-725 L';
            expose 'UC-U-726 L';
            expose 'UC-U-727 L';
            expose 'UC-U-728 L';
        }
        view <'FA-U-800'> 'Other' : FunctionalArea {
            @Source { document = "Lunar Objective Decomposition (2026)"; section = "Key"; }
            expose 'UC-U-801 L';
            expose 'UC-U-802 L';
            expose 'UC-U-803 L';
            expose 'UC-U-804 L';
            expose 'UC-U-805 L';
            expose 'UC-U-806 L';
            expose 'UC-U-807 L';
        }
    }

    occurrence <'SEG-1'> 'Human Lunar Return' : Segment {
        doc /* The Human Lunar Return segment includes the initial capabilities, systems, and operations necessary to re-establish human presence and initial utilization (science, etc.) on and around the Moon for the first time in over 50 years. This segment primarily focuses on establishing supporting infrastructure to perform crewed missions to the Moon. Segment systems and capabilities span Earth, cislunar orbiting platforms, and foothold capabilities on the lunar surface. Initial utilization focuses on human-conducted science, sample collection, human research, and more. This segment includes initial Moon Base technology demonstrations. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Segments"; }
        attribute :>> order = 1;
    }
    occurrence <'SEG-2'> 'Foundational Exploration' : Segment {
        doc /* The Foundational Exploration segment includes increasingly complex missions and excursions to a variety of sites of interest on the lunar surface for science and utilization. This segment also helps evaluate the systems, operations, human adaptations, and technologies required for Mars. The segment will enable surface missions of increasing duration and mobility that address identified research, testing, and demonstration objectives to enable Mars missions. These precursor missions will inform element design, testing, and operation for Mars missions. Foundational Exploration also begins the development of a sustainable human presence with the deployment of demonstrations and capabilities that will enable long-term infrastructure and sustained surface operations. This segment includes the majority of Moon Base development activities. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Segments"; }
        attribute :>> order = 2;
    }
    occurrence <'SEG-3'> 'Sustained Lunar Evolution' : Segment {
        doc /* The Sustained Lunar Evolution segment is the broad future state that builds on the Human Lunar Return and Foundational Exploration segments and enables capabilities, systems, and operations to support regional and global utilization (science, etc.), expanded economic opportunity, and a steady cadence of human presence on and around the Moon. Here, we can envision various uses of the lunar surface and cislunar space to enable science, commerce, and further deep space exploration initiatives. This segment uses Moon Base infrastructure to enable an enduring human presence. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Segments"; }
        attribute :>> order = 3;
    }
    occurrence <'SEG-4'> 'Humans to Mars' : Segment {
        doc /* The Humans to Mars segment captures the capabilities, systems, and operations necessary to enable the initial human exploration of the Red Planet. These systems will represent transportation, logistics, utilization, and more. This segment is an enabling capability of continued deep space exploration, with additional efforts to be identified as the architecture matures. The Moon Base serves as a testing ground for the operational capabilities and operational competencies needed for successful human Mars missions. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Segments"; }
        attribute :>> order = 4;
    }

    individual part def 'Moon Base' {
        doc /* The Moon Base: the one base its phases build up. Source: Vol 02 Moon Base Phases. */
    }
    individual part moonBase : 'Moon Base' {
        doc /* The Moon Base over its phases. Source: Vol 02 Moon Base Phases. */
        timeslice part <'PH-1'> 'Phase 1: Access and Awareness' : MoonBasePhase {
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Moon Base Phases"; }
            attribute :>> order = 1;
            perform action : 'FN-T-101 L';
            perform action : 'FN-T-102 L';
            perform action : 'FN-T-104 L';
            perform action : 'FN-T-105 L';
            perform action : 'FN-T-106 L';
            perform action : 'FN-T-107 L';
            perform action : 'FN-T-108 L';
            perform action : 'FN-T-110 L';
            perform action : 'FN-T-111 L';
            perform action : 'FN-T-112 L';
            perform action : 'FN-T-113 L';
            perform action : 'FN-T-201 L';
            perform action : 'FN-T-202 L';
            perform action : 'FN-T-207 L' { @DeclaredUnallocated; }
            perform action : 'FN-T-209 L';
            perform action : 'FN-T-210 L';
            perform action : 'FN-T-211 L';
            perform action : 'FN-T-401 L';
            perform action : 'FN-T-402 L';
            perform action : 'FN-T-403 L';
            perform action : 'FN-G-101 L';
            perform action : 'FN-G-102 L';
            perform action : 'FN-G-103 L';
            perform action : 'FN-G-104 L';
            perform action : 'FN-G-105 L';
            perform action : 'FN-G-201 L';
            perform action : 'FN-G-202 L';
            perform action : 'FN-G-203 L';
            perform action : 'FN-G-204 L' { @DeclaredUnallocated; }
            perform action : 'FN-H-101 L';
            perform action : 'FN-H-103 L';
            perform action : 'FN-L-202 L';
            perform action : 'FN-P-101 L' { @DeclaredUnallocated; }
            perform action : 'FN-P-401 L' { @DeclaredUnallocated; }
            perform action : 'FN-M-101 L';
            perform action : 'FN-M-102 L';
            perform action : 'FN-M-201 L';
            perform action : 'FN-M-202 L';
            perform action : 'FN-M-203 L';
            perform action : 'FN-M-302 L';
            perform action : 'FN-M-304 L';
            perform action : 'FN-M-401 L';
            perform action : 'FN-M-504 L';
            perform action : 'FN-M-701 L';
            perform action : 'FN-C-101 L';
            perform action : 'FN-C-103 L';
            perform action : 'FN-C-201 L';
            perform action : 'FN-C-205 L' { @DeclaredUnallocated; }
            perform action : 'FN-D-101 L';
            perform action : 'FN-A-103 L';
            perform action : 'FN-A-201 L' { @DeclaredUnallocated; }
            perform action : 'FN-A-202 L' { @DeclaredUnallocated; }
            perform action : 'FN-A-301 L' { @DeclaredUnallocated; }
            perform action : 'FN-A-401 L' { @DeclaredUnallocated; }
            perform action : 'FN-A-402 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-104 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-101 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-102 L';
            perform action : 'FN-U-103 L';
            perform action : 'FN-U-206 L';
            perform action : 'FN-U-301 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-302 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-303 L';
            perform action : 'FN-U-304 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-401 L';
            part : 'CLPS';
            part : 'SCAN';
            part : 'LTV-HAM';
            part : 'LTV';
            part : 'HLS';
            part : 'XEVAS';
            part : 'LSCL';
            part : 'MOONFALL';
            part : 'PROSPECT';
            part : 'VIPER';
            allocate 'FN-T-101 L' to 'EC-CRT';
            allocate 'FN-T-102 L' to 'EC-CRT';
            allocate 'FN-T-104 L' to 'EC-CRT';
            allocate 'FN-T-105 L' to 'EC-CRT';
            allocate 'FN-T-106 L' to 'EC-CRT';
            allocate 'FN-T-107 L' to 'EC-CRT';
            allocate 'FN-T-108 L' to 'EC-CRT';
            allocate 'FN-T-110 L' to 'EC-CRT';
            allocate 'FN-T-111 L' to 'EC-CRT';
            allocate 'FN-T-112 L' to 'EC-CRT';
            allocate 'FN-T-113 L' to 'EC-CRT';
            allocate 'FN-T-201 L' to 'EC-CT';
            allocate 'FN-T-201 L' to 'EC-CRT';
            allocate 'FN-T-202 L' to 'EC-CT';
            allocate 'FN-T-209 L' to 'EC-CRT';
            allocate 'FN-T-210 L' to 'EC-CRT';
            allocate 'FN-T-211 L' to 'EC-CRT';
            allocate 'FN-T-401 L' to 'EC-CRT';
            allocate 'FN-T-402 L' to 'EC-CT';
            allocate 'FN-T-403 L' to 'EC-CT';
            allocate 'FN-T-403 L' to 'EC-CRT';
            allocate 'FN-G-101 L' to 'EC-EGS';
            allocate 'FN-G-102 L' to 'EC-CRT';
            allocate 'FN-G-102 L' to 'EC-EGS';
            allocate 'FN-G-103 L' to 'EC-EGS';
            allocate 'FN-G-104 L' to 'EC-CRT';
            allocate 'FN-G-104 L' to 'EC-EGS';
            allocate 'FN-G-105 L' to 'EC-CRT';
            allocate 'FN-G-105 L' to 'EC-EGS';
            allocate 'FN-G-201 L' to 'EC-EGS';
            allocate 'FN-G-202 L' to 'EC-EGS';
            allocate 'FN-G-203 L' to 'EC-EGS';
            allocate 'FN-H-101 L' to 'EC-CRT';
            allocate 'FN-H-103 L' to 'EC-CRT';
            allocate 'FN-L-202 L' to 'EC-CRT';
            allocate 'FN-M-101 L' to 'EC-EVA';
            allocate 'FN-M-102 L' to 'EC-EVA';
            allocate 'FN-M-201 L' to 'EC-EVA';
            allocate 'FN-M-202 L' to 'EC-CRT';
            allocate 'FN-M-203 L' to 'EC-CRT';
            allocate 'FN-M-302 L' to 'EC-CM';
            allocate 'FN-M-304 L' to 'EC-CM';
            allocate 'FN-M-401 L' to 'EC-CT';
            allocate 'FN-M-401 L' to 'EC-CRT';
            allocate 'FN-M-504 L' to 'EC-CM';
            allocate 'FN-M-701 L' to 'EC-CM';
            allocate 'FN-C-101 L' to 'EC-CPNT';
            allocate 'FN-C-103 L' to 'EC-CM';
            allocate 'FN-C-201 L' to 'EC-CPNT';
            allocate 'FN-D-101 L' to 'EC-CM';
            allocate 'FN-A-103 L' to 'EC-CM';
            allocate 'FN-A-103 L' to 'EC-UM';
            allocate 'FN-U-102 L' to 'EC-CRT';
            allocate 'FN-U-102 L' to 'EC-CM';
            allocate 'FN-U-102 L' to 'EC-EVA';
            allocate 'FN-U-102 L' to 'EC-UM';
            allocate 'FN-U-103 L' to 'EC-UTL';
            allocate 'FN-U-206 L' to 'EC-CRT';
            allocate 'FN-U-303 L' to 'EC-EVA';
            allocate 'FN-U-303 L' to 'EC-UTL';
            allocate 'FN-U-401 L' to 'EC-CRT';
            allocate 'FN-U-401 L' to 'EC-CM';
            allocate 'FN-T-101 L' to 'SLS';
            allocate 'FN-T-101 L' to 'ORION';
            allocate 'FN-T-102 L' to 'HLS-INITIAL';
            allocate 'FN-T-104 L' to 'HLS-INITIAL';
            allocate 'FN-T-105 L' to 'ORION';
            allocate 'FN-T-106 L' to 'HLS-INITIAL';
            allocate 'FN-T-106 L' to 'ORION';
            allocate 'FN-T-107 L' to 'ORION';
            allocate 'FN-T-108 L' to 'HLS-INITIAL';
            allocate 'FN-T-110 L' to 'HLS-INITIAL';
            allocate 'FN-T-111 L' to 'ORION';
            allocate 'FN-T-112 L' to 'SLS';
            allocate 'FN-T-112 L' to 'ORION';
            allocate 'FN-T-113 L' to 'HLS-INITIAL';
            allocate 'FN-T-201 L' to 'CLPS';
            allocate 'FN-T-201 L' to 'HLS-INITIAL';
            allocate 'FN-T-209 L' to 'HLS-INITIAL';
            allocate 'FN-T-210 L' to 'HLS-INITIAL';
            allocate 'FN-T-211 L' to 'ORION';
            allocate 'FN-T-401 L' to 'HLS-INITIAL';
            allocate 'FN-T-402 L' to 'CLPS';
            allocate 'FN-T-403 L' to 'CLPS';
            allocate 'FN-T-403 L' to 'HLS-INITIAL';
            allocate 'FN-G-101 L' to 'EGS';
            allocate 'FN-G-102 L' to 'SLS';
            allocate 'FN-G-102 L' to 'EGS';
            allocate 'FN-G-103 L' to 'EGS';
            allocate 'FN-G-104 L' to 'SLS';
            allocate 'FN-G-104 L' to 'EGS';
            allocate 'FN-G-105 L' to 'SLS';
            allocate 'FN-G-105 L' to 'EGS';
            allocate 'FN-G-201 L' to 'EGS';
            allocate 'FN-G-202 L' to 'EGS';
            allocate 'FN-G-203 L' to 'EGS';
            allocate 'FN-H-101 L' to 'HLS-INITIAL';
            allocate 'FN-H-103 L' to 'HLS-INITIAL';
            allocate 'FN-H-103 L' to 'ORION';
            allocate 'FN-L-202 L' to 'HLS-INITIAL';
            allocate 'FN-L-202 L' to 'ORION';
            allocate 'FN-M-101 L' to 'XEVAS';
            allocate 'FN-M-102 L' to 'XEVAS';
            allocate 'FN-M-201 L' to 'XEVAS';
            allocate 'FN-M-202 L' to 'HLS-INITIAL';
            allocate 'FN-M-203 L' to 'HLS-INITIAL';
            allocate 'FN-M-302 L' to 'LTV';
            allocate 'FN-M-304 L' to 'LTV';
            allocate 'FN-M-401 L' to 'CLPS';
            allocate 'FN-M-401 L' to 'HLS-INITIAL';
            allocate 'FN-M-504 L' to 'LTV';
            allocate 'FN-M-701 L' to 'LTV';
            allocate 'FN-C-101 L' to 'SCAN';
            allocate 'FN-C-101 L' to 'LCRNS';
            allocate 'FN-C-103 L' to 'LTV';
            allocate 'FN-C-201 L' to 'LCRNS';
            allocate 'FN-D-101 L' to 'LTV';
            allocate 'FN-A-103 L' to 'LTV';
            allocate 'FN-A-103 L' to 'MOONFALL';
            allocate 'FN-U-102 L' to 'HLS-INITIAL';
            allocate 'FN-U-102 L' to 'LTV';
            allocate 'FN-U-102 L' to 'XEVAS';
            allocate 'FN-U-102 L' to 'MOONFALL';
            allocate 'FN-U-103 L' to 'VIPER';
            allocate 'FN-U-206 L' to 'ORION';
            allocate 'FN-U-303 L' to 'XEVAS';
            allocate 'FN-U-303 L' to 'UPE';
            allocate 'FN-U-401 L' to 'HLS-INITIAL';
            allocate 'FN-U-401 L' to 'LTV';
            satisfy StakeholderExpectations::'MBO-1A';
            satisfy StakeholderExpectations::'MBO-1B';
            satisfy StakeholderExpectations::'MBO-1C';
            satisfy StakeholderExpectations::'MBO-1D';
            satisfy StakeholderExpectations::'KPP-01';
            satisfy StakeholderExpectations::'KPP-03';
            satisfy StakeholderExpectations::'KPP-05';
            satisfy StakeholderExpectations::'KPP-07';
            satisfy StakeholderExpectations::'KPP-10';
            satisfy StakeholderExpectations::'KPP-13';
        }
        timeslice part <'PH-2'> 'Phase 2: Enabling Infrastructure' : MoonBasePhase {
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Moon Base Phases"; }
            attribute :>> order = 2;
            perform action : 'FN-T-101 L';
            perform action : 'FN-T-102 L';
            perform action : 'FN-T-103 L';
            perform action : 'FN-T-104 L';
            perform action : 'FN-T-105 L';
            perform action : 'FN-T-106 L';
            perform action : 'FN-T-107 L';
            perform action : 'FN-T-108 L';
            perform action : 'FN-T-109 L';
            perform action : 'FN-T-110 L';
            perform action : 'FN-T-111 L';
            perform action : 'FN-T-112 L';
            perform action : 'FN-T-113 L';
            perform action : 'FN-T-201 L';
            perform action : 'FN-T-202 L';
            perform action : 'FN-T-203 L';
            perform action : 'FN-T-206 L';
            perform action : 'FN-T-207 L' { @DeclaredUnallocated; }
            perform action : 'FN-T-209 L';
            perform action : 'FN-T-210 L';
            perform action : 'FN-T-211 L';
            perform action : 'FN-T-301 L' { @DeclaredUnallocated; }
            perform action : 'FN-T-302 L' { @DeclaredUnallocated; }
            perform action : 'FN-T-304 L';
            perform action : 'FN-T-305 L';
            perform action : 'FN-T-307 L';
            perform action : 'FN-T-308 L';
            perform action : 'FN-T-401 L';
            perform action : 'FN-T-402 L';
            perform action : 'FN-T-403 L';
            perform action : 'FN-G-101 L';
            perform action : 'FN-G-102 L';
            perform action : 'FN-G-103 L';
            perform action : 'FN-G-104 L';
            perform action : 'FN-G-105 L';
            perform action : 'FN-G-201 L';
            perform action : 'FN-G-202 L';
            perform action : 'FN-G-203 L';
            perform action : 'FN-G-204 L' { @DeclaredUnallocated; }
            perform action : 'FN-G-205 L' { @DeclaredUnallocated; }
            perform action : 'FN-G-206 L' { @DeclaredUnallocated; }
            perform action : 'FN-H-101 L';
            perform action : 'FN-H-103 L';
            perform action : 'FN-H-201 L';
            perform action : 'FN-X-101 L';
            perform action : 'FN-L-201 L';
            perform action : 'FN-L-202 L';
            perform action : 'FN-L-203 L' { @DeclaredUnallocated; }
            perform action : 'FN-L-205 L' { @DeclaredUnallocated; }
            perform action : 'FN-L-301 L' { @DeclaredUnallocated; }
            perform action : 'FN-L-401 L' { @DeclaredUnallocated; }
            perform action : 'FN-L-402 L' { @DeclaredUnallocated; }
            perform action : 'FN-L-403 L' { @DeclaredUnallocated; }
            perform action : 'FN-P-101 L' { @DeclaredUnallocated; }
            perform action : 'FN-P-202 L' { @DeclaredUnallocated; }
            perform action : 'FN-P-301 L' { @DeclaredUnallocated; }
            perform action : 'FN-P-305 L';
            perform action : 'FN-P-401 L';
            perform action : 'FN-P-402 L';
            perform action : 'FN-M-101 L';
            perform action : 'FN-M-102 L';
            perform action : 'FN-M-201 L';
            perform action : 'FN-M-202 L';
            perform action : 'FN-M-203 L';
            perform action : 'FN-M-302 L';
            perform action : 'FN-M-304 L';
            perform action : 'FN-M-305 L' { @DeclaredUnallocated; }
            perform action : 'FN-M-401 L';
            perform action : 'FN-M-402 L' { @DeclaredUnallocated; }
            perform action : 'FN-M-403 L';
            perform action : 'FN-M-501 L';
            perform action : 'FN-M-503 L';
            perform action : 'FN-M-504 L';
            perform action : 'FN-M-505 L' { @DeclaredUnallocated; }
            perform action : 'FN-M-506 L';
            perform action : 'FN-M-507 L' { @DeclaredUnallocated; }
            perform action : 'FN-M-508 L';
            perform action : 'FN-M-509 L' { @DeclaredUnallocated; }
            perform action : 'FN-M-601 L';
            perform action : 'FN-M-701 L';
            perform action : 'FN-C-101 L';
            perform action : 'FN-C-103 L';
            perform action : 'FN-C-105 L';
            perform action : 'FN-C-106 L';
            perform action : 'FN-C-107 L';
            perform action : 'FN-C-108 L' { @DeclaredUnallocated; }
            perform action : 'FN-C-201 L';
            perform action : 'FN-C-204 L';
            perform action : 'FN-C-205 L' { @DeclaredUnallocated; }
            perform action : 'FN-D-101 L';
            perform action : 'FN-D-105 L';
            perform action : 'FN-D-201 L';
            perform action : 'FN-A-103 L';
            perform action : 'FN-A-104 L';
            perform action : 'FN-A-105 L';
            perform action : 'FN-A-201 L';
            perform action : 'FN-A-202 L';
            perform action : 'FN-A-301 L' { @DeclaredUnallocated; }
            perform action : 'FN-A-401 L';
            perform action : 'FN-A-402 L';
            perform action : 'FN-A-403 L';
            perform action : 'FN-I-101 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-102 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-103 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-104 L';
            perform action : 'FN-U-101 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-102 L';
            perform action : 'FN-U-103 L';
            perform action : 'FN-U-206 L';
            perform action : 'FN-U-301 L';
            perform action : 'FN-U-302 L';
            perform action : 'FN-U-303 L';
            perform action : 'FN-U-304 L';
            perform action : 'FN-U-401 L';
            perform action : 'FN-U-402 L';
            perform action : 'FN-U-403 L';
            perform action : 'FN-U-405 L';
            perform action : 'FN-U-406 L';
            perform action : 'FN-U-408 L';
            perform action : 'FN-U-409 L';
            perform action : 'FN-U-411 L';
            perform action : 'FN-U-412 L';
            perform action : 'FN-U-414 L';
            perform action : 'FN-U-415 L';
            part : 'CLPS';
            part : 'HDL';
            part : 'SCAN';
            part : 'LTV';
            part : 'HLS';
            part : 'XEVAS';
            part : 'PR';
            part : 'LSCL';
            part : 'LUR';
            allocate 'FN-T-101 L' to 'EC-CRT';
            allocate 'FN-T-102 L' to 'EC-CRT';
            allocate 'FN-T-103 L' to 'EC-CRT';
            allocate 'FN-T-104 L' to 'EC-CRT';
            allocate 'FN-T-105 L' to 'EC-CRT';
            allocate 'FN-T-106 L' to 'EC-CRT';
            allocate 'FN-T-107 L' to 'EC-CRT';
            allocate 'FN-T-108 L' to 'EC-CRT';
            allocate 'FN-T-109 L' to 'EC-CRT';
            allocate 'FN-T-110 L' to 'EC-CRT';
            allocate 'FN-T-111 L' to 'EC-CRT';
            allocate 'FN-T-112 L' to 'EC-CRT';
            allocate 'FN-T-113 L' to 'EC-CRT';
            allocate 'FN-T-201 L' to 'EC-CT';
            allocate 'FN-T-201 L' to 'EC-CRT';
            allocate 'FN-T-202 L' to 'EC-CT';
            allocate 'FN-T-203 L' to 'EC-CT';
            allocate 'FN-T-203 L' to 'EC-CRT';
            allocate 'FN-T-206 L' to 'EC-CT';
            allocate 'FN-T-209 L' to 'EC-CRT';
            allocate 'FN-T-210 L' to 'EC-CRT';
            allocate 'FN-T-211 L' to 'EC-CRT';
            allocate 'FN-T-304 L' to 'EC-CRT';
            allocate 'FN-T-305 L' to 'EC-CRT';
            allocate 'FN-T-307 L' to 'EC-CRT';
            allocate 'FN-T-308 L' to 'EC-CRT';
            allocate 'FN-T-401 L' to 'EC-CRT';
            allocate 'FN-T-402 L' to 'EC-CT';
            allocate 'FN-T-403 L' to 'EC-CT';
            allocate 'FN-T-403 L' to 'EC-CRT';
            allocate 'FN-G-101 L' to 'EC-EGS';
            allocate 'FN-G-102 L' to 'EC-CRT';
            allocate 'FN-G-102 L' to 'EC-EGS';
            allocate 'FN-G-103 L' to 'EC-EGS';
            allocate 'FN-G-104 L' to 'EC-CRT';
            allocate 'FN-G-104 L' to 'EC-EGS';
            allocate 'FN-G-105 L' to 'EC-CRT';
            allocate 'FN-G-105 L' to 'EC-EGS';
            allocate 'FN-G-201 L' to 'EC-EGS';
            allocate 'FN-G-202 L' to 'EC-EGS';
            allocate 'FN-G-203 L' to 'EC-EGS';
            allocate 'FN-H-101 L' to 'EC-HAB';
            allocate 'FN-H-103 L' to 'EC-CRT';
            allocate 'FN-H-201 L' to 'EC-HAB';
            allocate 'FN-X-101 L' to 'EC-HAB';
            allocate 'FN-L-201 L' to 'EC-HAB';
            allocate 'FN-L-202 L' to 'EC-CRT';
            allocate 'FN-P-305 L' to 'EC-CT';
            allocate 'FN-P-305 L' to 'EC-CRT';
            allocate 'FN-P-305 L' to 'EC-CM';
            allocate 'FN-P-305 L' to 'EC-HAB';
            allocate 'FN-P-401 L' to 'EC-HAB';
            allocate 'FN-P-402 L' to 'EC-HAB';
            allocate 'FN-M-101 L' to 'EC-EVA';
            allocate 'FN-M-102 L' to 'EC-EVA';
            allocate 'FN-M-201 L' to 'EC-EVA';
            allocate 'FN-M-202 L' to 'EC-CRT';
            allocate 'FN-M-202 L' to 'EC-HAB';
            allocate 'FN-M-203 L' to 'EC-CRT';
            allocate 'FN-M-203 L' to 'EC-HAB';
            allocate 'FN-M-302 L' to 'EC-CM';
            allocate 'FN-M-304 L' to 'EC-CM';
            allocate 'FN-M-401 L' to 'EC-CT';
            allocate 'FN-M-401 L' to 'EC-CRT';
            allocate 'FN-M-403 L' to 'EC-CT';
            allocate 'FN-M-501 L' to 'EC-CM';
            allocate 'FN-M-501 L' to 'EC-UM';
            allocate 'FN-M-503 L' to 'EC-UM';
            allocate 'FN-M-504 L' to 'EC-CM';
            allocate 'FN-M-506 L' to 'EC-CM';
            allocate 'FN-M-508 L' to 'EC-CM';
            allocate 'FN-M-601 L' to 'EC-CM';
            allocate 'FN-M-701 L' to 'EC-CM';
            allocate 'FN-M-701 L' to 'EC-UM';
            allocate 'FN-C-101 L' to 'EC-CPNT';
            allocate 'FN-C-101 L' to 'EC-HAB';
            allocate 'FN-C-103 L' to 'EC-CM';
            allocate 'FN-C-103 L' to 'EC-HAB';
            allocate 'FN-C-105 L' to 'EC-CPNT';
            allocate 'FN-C-105 L' to 'EC-HAB';
            allocate 'FN-C-106 L' to 'EC-CPNT';
            allocate 'FN-C-107 L' to 'EC-HAB';
            allocate 'FN-C-201 L' to 'EC-CPNT';
            allocate 'FN-C-204 L' to 'EC-CPNT';
            allocate 'FN-D-101 L' to 'EC-CRT';
            allocate 'FN-D-101 L' to 'EC-CM';
            allocate 'FN-D-101 L' to 'EC-HAB';
            allocate 'FN-D-105 L' to 'EC-CRT';
            allocate 'FN-D-105 L' to 'EC-HAB';
            allocate 'FN-D-201 L' to 'EC-HAB';
            allocate 'FN-A-103 L' to 'EC-CM';
            allocate 'FN-A-103 L' to 'EC-UM';
            allocate 'FN-A-104 L' to 'EC-CM';
            allocate 'FN-A-104 L' to 'EC-UM';
            allocate 'FN-A-105 L' to 'EC-UM';
            allocate 'FN-A-201 L' to 'EC-CPNT';
            allocate 'FN-A-202 L' to 'EC-CPNT';
            allocate 'FN-A-401 L' to 'EC-CPNT';
            allocate 'FN-A-402 L' to 'EC-CPNT';
            allocate 'FN-A-403 L' to 'EC-CM';
            allocate 'FN-A-403 L' to 'EC-HAB';
            allocate 'FN-I-104 L' to 'EC-UTL';
            allocate 'FN-U-102 L' to 'EC-CRT';
            allocate 'FN-U-102 L' to 'EC-CM';
            allocate 'FN-U-102 L' to 'EC-EVA';
            allocate 'FN-U-102 L' to 'EC-UM';
            allocate 'FN-U-103 L' to 'EC-UTL';
            allocate 'FN-U-206 L' to 'EC-CRT';
            allocate 'FN-U-301 L' to 'EC-EVA';
            allocate 'FN-U-302 L' to 'EC-EVA';
            allocate 'FN-U-303 L' to 'EC-EVA';
            allocate 'FN-U-303 L' to 'EC-UTL';
            allocate 'FN-U-304 L' to 'EC-EVA';
            allocate 'FN-U-304 L' to 'EC-UTL';
            allocate 'FN-U-401 L' to 'EC-CM';
            allocate 'FN-U-401 L' to 'EC-HAB';
            allocate 'FN-U-402 L' to 'EC-UTL';
            allocate 'FN-U-403 L' to 'EC-UTL';
            allocate 'FN-U-405 L' to 'EC-CRT';
            allocate 'FN-U-405 L' to 'EC-UTL';
            allocate 'FN-U-406 L' to 'EC-UTL';
            allocate 'FN-U-408 L' to 'EC-UTL';
            allocate 'FN-U-409 L' to 'EC-UTL';
            allocate 'FN-U-411 L' to 'EC-CM';
            allocate 'FN-U-412 L' to 'EC-CM';
            allocate 'FN-U-414 L' to 'EC-CRT';
            allocate 'FN-U-414 L' to 'EC-HAB';
            allocate 'FN-U-415 L' to 'EC-CRT';
            allocate 'FN-U-415 L' to 'EC-HAB';
            allocate 'FN-T-101 L' to 'SLS';
            allocate 'FN-T-101 L' to 'ORION';
            allocate 'FN-T-102 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-103 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-104 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-105 L' to 'ORION';
            allocate 'FN-T-106 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-106 L' to 'ORION';
            allocate 'FN-T-107 L' to 'ORION';
            allocate 'FN-T-108 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-109 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-110 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-111 L' to 'ORION';
            allocate 'FN-T-112 L' to 'SLS';
            allocate 'FN-T-112 L' to 'ORION';
            allocate 'FN-T-113 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-201 L' to 'CLPS';
            allocate 'FN-T-201 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-203 L' to 'CLPS';
            allocate 'FN-T-203 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-206 L' to 'HDL';
            allocate 'FN-T-209 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-210 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-211 L' to 'ORION';
            allocate 'FN-T-304 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-305 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-307 L' to 'ORION';
            allocate 'FN-T-308 L' to 'ORION';
            allocate 'FN-T-401 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-402 L' to 'CLPS';
            allocate 'FN-T-402 L' to 'HDL';
            allocate 'FN-T-403 L' to 'CLPS';
            allocate 'FN-T-403 L' to 'HDL';
            allocate 'FN-T-403 L' to 'HLS-SUSTAINED';
            allocate 'FN-G-101 L' to 'EGS';
            allocate 'FN-G-102 L' to 'SLS';
            allocate 'FN-G-102 L' to 'EGS';
            allocate 'FN-G-103 L' to 'EGS';
            allocate 'FN-G-104 L' to 'SLS';
            allocate 'FN-G-104 L' to 'EGS';
            allocate 'FN-G-105 L' to 'SLS';
            allocate 'FN-G-105 L' to 'EGS';
            allocate 'FN-G-201 L' to 'EGS';
            allocate 'FN-G-202 L' to 'EGS';
            allocate 'FN-G-203 L' to 'EGS';
            allocate 'FN-H-101 L' to 'PR';
            allocate 'FN-H-103 L' to 'HLS-SUSTAINED';
            allocate 'FN-H-103 L' to 'ORION';
            allocate 'FN-H-201 L' to 'PR';
            allocate 'FN-X-101 L' to 'PR';
            allocate 'FN-L-201 L' to 'PR';
            allocate 'FN-L-202 L' to 'HLS-SUSTAINED';
            allocate 'FN-L-202 L' to 'ORION';
            allocate 'FN-P-305 L' to 'HDL';
            allocate 'FN-P-305 L' to 'HLS-SUSTAINED';
            allocate 'FN-P-305 L' to 'LTV';
            allocate 'FN-P-305 L' to 'PR';
            allocate 'FN-P-401 L' to 'PR';
            allocate 'FN-P-402 L' to 'PR';
            allocate 'FN-M-101 L' to 'XEVAS';
            allocate 'FN-M-102 L' to 'XEVAS';
            allocate 'FN-M-201 L' to 'XEVAS';
            allocate 'FN-M-202 L' to 'HLS-SUSTAINED';
            allocate 'FN-M-202 L' to 'PR';
            allocate 'FN-M-203 L' to 'HLS-SUSTAINED';
            allocate 'FN-M-203 L' to 'PR';
            allocate 'FN-M-302 L' to 'LTV';
            allocate 'FN-M-304 L' to 'LTV';
            allocate 'FN-M-401 L' to 'CLPS';
            allocate 'FN-M-401 L' to 'HLS-SUSTAINED';
            allocate 'FN-M-403 L' to 'HDL';
            allocate 'FN-M-501 L' to 'LTV';
            allocate 'FN-M-501 L' to 'LUR';
            allocate 'FN-M-503 L' to 'LUR';
            allocate 'FN-M-504 L' to 'LTV';
            allocate 'FN-M-506 L' to 'LTV';
            allocate 'FN-M-508 L' to 'LTV';
            allocate 'FN-M-601 L' to 'LTV';
            allocate 'FN-M-701 L' to 'LTV';
            allocate 'FN-M-701 L' to 'LUR';
            allocate 'FN-C-101 L' to 'SCAN';
            allocate 'FN-C-101 L' to 'LCRNS';
            allocate 'FN-C-101 L' to 'PR';
            allocate 'FN-C-103 L' to 'LTV';
            allocate 'FN-C-103 L' to 'PR';
            allocate 'FN-C-105 L' to 'SCAN';
            allocate 'FN-C-105 L' to 'LCRNS';
            allocate 'FN-C-105 L' to 'PR';
            allocate 'FN-C-106 L' to 'SCAN';
            allocate 'FN-C-106 L' to 'LCRNS';
            allocate 'FN-C-107 L' to 'PR';
            allocate 'FN-C-201 L' to 'LCRNS';
            allocate 'FN-C-204 L' to 'SCAN';
            allocate 'FN-C-204 L' to 'LCRNS';
            allocate 'FN-D-101 L' to 'HLS-SUSTAINED';
            allocate 'FN-D-101 L' to 'LTV';
            allocate 'FN-D-101 L' to 'PR';
            allocate 'FN-D-105 L' to 'HLS-SUSTAINED';
            allocate 'FN-D-105 L' to 'PR';
            allocate 'FN-D-201 L' to 'PR';
            allocate 'FN-A-103 L' to 'LTV';
            allocate 'FN-A-103 L' to 'MOONFALL';
            allocate 'FN-A-104 L' to 'LTV';
            allocate 'FN-A-104 L' to 'LUR';
            allocate 'FN-A-105 L' to 'LUR';
            allocate 'FN-A-201 L' to 'SCAN';
            allocate 'FN-A-202 L' to 'SCAN';
            allocate 'FN-A-401 L' to 'SCAN';
            allocate 'FN-A-402 L' to 'SCAN';
            allocate 'FN-A-403 L' to 'LTV';
            allocate 'FN-A-403 L' to 'PR';
            allocate 'FN-I-104 L' to 'PROSPECT';
            allocate 'FN-U-102 L' to 'HLS-SUSTAINED';
            allocate 'FN-U-102 L' to 'LTV';
            allocate 'FN-U-102 L' to 'XEVAS';
            allocate 'FN-U-102 L' to 'MOONFALL';
            allocate 'FN-U-103 L' to 'VIPER';
            allocate 'FN-U-206 L' to 'ORION';
            allocate 'FN-U-301 L' to 'XEVAS';
            allocate 'FN-U-302 L' to 'XEVAS';
            allocate 'FN-U-303 L' to 'XEVAS';
            allocate 'FN-U-303 L' to 'UPE';
            allocate 'FN-U-304 L' to 'XEVAS';
            allocate 'FN-U-304 L' to 'UPE';
            allocate 'FN-U-401 L' to 'LTV';
            allocate 'FN-U-401 L' to 'PR';
            allocate 'FN-U-402 L' to 'UPE';
            allocate 'FN-U-403 L' to 'UPE';
            allocate 'FN-U-405 L' to 'HLS-SUSTAINED';
            allocate 'FN-U-405 L' to 'UPE';
            allocate 'FN-U-406 L' to 'UPE';
            allocate 'FN-U-408 L' to 'UPE';
            allocate 'FN-U-409 L' to 'UPE';
            allocate 'FN-U-411 L' to 'LTV';
            allocate 'FN-U-412 L' to 'LTV';
            allocate 'FN-U-414 L' to 'HLS-SUSTAINED';
            allocate 'FN-U-414 L' to 'PR';
            allocate 'FN-U-415 L' to 'HLS-SUSTAINED';
            allocate 'FN-U-415 L' to 'PR';
            satisfy StakeholderExpectations::'MBO-2A';
            satisfy StakeholderExpectations::'MBO-2B';
            satisfy StakeholderExpectations::'MBO-2C';
            satisfy StakeholderExpectations::'MBO-2D';
            satisfy StakeholderExpectations::'KPP-02';
            satisfy StakeholderExpectations::'KPP-04';
            satisfy StakeholderExpectations::'KPP-06';
            satisfy StakeholderExpectations::'KPP-08';
            satisfy StakeholderExpectations::'KPP-11';
            satisfy StakeholderExpectations::'KPP-14';
        }
        timeslice part <'PH-3'> 'Phase 3: Living and Working' : MoonBasePhase {
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Moon Base Phases"; }
            attribute :>> order = 3;
            perform action : 'FN-T-101 L';
            perform action : 'FN-T-102 L';
            perform action : 'FN-T-103 L';
            perform action : 'FN-T-104 L';
            perform action : 'FN-T-105 L';
            perform action : 'FN-T-106 L';
            perform action : 'FN-T-107 L';
            perform action : 'FN-T-108 L';
            perform action : 'FN-T-109 L';
            perform action : 'FN-T-110 L';
            perform action : 'FN-T-111 L';
            perform action : 'FN-T-112 L';
            perform action : 'FN-T-113 L';
            perform action : 'FN-T-201 L';
            perform action : 'FN-T-202 L';
            perform action : 'FN-T-203 L';
            perform action : 'FN-T-206 L';
            perform action : 'FN-T-207 L' { @DeclaredUnallocated; }
            perform action : 'FN-T-208 L' { @DeclaredUnallocated; }
            perform action : 'FN-T-209 L';
            perform action : 'FN-T-210 L';
            perform action : 'FN-T-211 L';
            perform action : 'FN-T-212 L' { @DeclaredUnallocated; }
            perform action : 'FN-T-301 L' { @DeclaredUnallocated; }
            perform action : 'FN-T-302 L' { @DeclaredUnallocated; }
            perform action : 'FN-T-304 L';
            perform action : 'FN-T-305 L';
            perform action : 'FN-T-307 L';
            perform action : 'FN-T-308 L';
            perform action : 'FN-T-401 L';
            perform action : 'FN-T-402 L';
            perform action : 'FN-T-403 L';
            perform action : 'FN-G-101 L';
            perform action : 'FN-G-102 L';
            perform action : 'FN-G-103 L';
            perform action : 'FN-G-104 L';
            perform action : 'FN-G-105 L';
            perform action : 'FN-G-106 L';
            perform action : 'FN-G-107 L';
            perform action : 'FN-G-201 L';
            perform action : 'FN-G-202 L';
            perform action : 'FN-G-203 L';
            perform action : 'FN-G-204 L' { @DeclaredUnallocated; }
            perform action : 'FN-G-205 L' { @DeclaredUnallocated; }
            perform action : 'FN-G-206 L' { @DeclaredUnallocated; }
            perform action : 'FN-H-101 L';
            perform action : 'FN-H-102 L' { @DeclaredUnallocated; }
            perform action : 'FN-H-103 L';
            perform action : 'FN-H-201 L';
            perform action : 'FN-X-101 L';
            perform action : 'FN-X-103 L' { @DeclaredUnallocated; }
            perform action : 'FN-X-201 L' { @DeclaredUnallocated; }
            perform action : 'FN-L-101 L';
            perform action : 'FN-L-201 L';
            perform action : 'FN-L-202 L';
            perform action : 'FN-L-203 L' { @DeclaredUnallocated; }
            perform action : 'FN-L-205 L' { @DeclaredUnallocated; }
            perform action : 'FN-L-301 L' { @DeclaredUnallocated; }
            perform action : 'FN-L-401 L' { @DeclaredUnallocated; }
            perform action : 'FN-L-402 L' { @DeclaredUnallocated; }
            perform action : 'FN-L-403 L' { @DeclaredUnallocated; }
            perform action : 'FN-P-101 L';
            perform action : 'FN-P-202 L' { @DeclaredUnallocated; }
            perform action : 'FN-P-301 L';
            perform action : 'FN-P-305 L';
            perform action : 'FN-P-401 L';
            perform action : 'FN-P-402 L';
            perform action : 'FN-M-101 L';
            perform action : 'FN-M-102 L';
            perform action : 'FN-M-201 L';
            perform action : 'FN-M-202 L';
            perform action : 'FN-M-203 L';
            perform action : 'FN-M-302 L';
            perform action : 'FN-M-304 L';
            perform action : 'FN-M-305 L' { @DeclaredUnallocated; }
            perform action : 'FN-M-401 L';
            perform action : 'FN-M-402 L' { @DeclaredUnallocated; }
            perform action : 'FN-M-403 L';
            perform action : 'FN-M-501 L';
            perform action : 'FN-M-503 L';
            perform action : 'FN-M-504 L';
            perform action : 'FN-M-505 L' { @DeclaredUnallocated; }
            perform action : 'FN-M-506 L';
            perform action : 'FN-M-507 L' { @DeclaredUnallocated; }
            perform action : 'FN-M-508 L';
            perform action : 'FN-M-509 L' { @DeclaredUnallocated; }
            perform action : 'FN-M-601 L';
            perform action : 'FN-M-701 L';
            perform action : 'FN-C-101 L';
            perform action : 'FN-C-103 L';
            perform action : 'FN-C-105 L';
            perform action : 'FN-C-106 L';
            perform action : 'FN-C-107 L';
            perform action : 'FN-C-108 L';
            perform action : 'FN-C-201 L';
            perform action : 'FN-C-204 L';
            perform action : 'FN-C-205 L' { @DeclaredUnallocated; }
            perform action : 'FN-D-101 L';
            perform action : 'FN-D-103 L' { @DeclaredUnallocated; }
            perform action : 'FN-D-105 L';
            perform action : 'FN-D-201 L';
            perform action : 'FN-D-203 L' { @DeclaredUnallocated; }
            perform action : 'FN-A-101 L' { @DeclaredUnallocated; }
            perform action : 'FN-A-102 L' { @DeclaredUnallocated; }
            perform action : 'FN-A-103 L';
            perform action : 'FN-A-104 L';
            perform action : 'FN-A-105 L';
            perform action : 'FN-A-201 L';
            perform action : 'FN-A-202 L';
            perform action : 'FN-A-301 L' { @DeclaredUnallocated; }
            perform action : 'FN-A-302 L';
            perform action : 'FN-A-401 L';
            perform action : 'FN-A-402 L';
            perform action : 'FN-A-403 L';
            perform action : 'FN-A-404 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-101 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-102 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-103 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-104 L';
            perform action : 'FN-I-105 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-106 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-107 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-108 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-201 L';
            perform action : 'FN-I-202 L';
            perform action : 'FN-I-203 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-204 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-205 L';
            perform action : 'FN-I-206 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-207 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-101 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-102 L';
            perform action : 'FN-U-103 L';
            perform action : 'FN-U-203 L';
            perform action : 'FN-U-204 L';
            perform action : 'FN-U-206 L';
            perform action : 'FN-U-301 L';
            perform action : 'FN-U-302 L';
            perform action : 'FN-U-303 L';
            perform action : 'FN-U-304 L';
            perform action : 'FN-U-401 L';
            perform action : 'FN-U-402 L';
            perform action : 'FN-U-403 L';
            perform action : 'FN-U-405 L';
            perform action : 'FN-U-406 L';
            perform action : 'FN-U-408 L';
            perform action : 'FN-U-409 L';
            perform action : 'FN-U-411 L';
            perform action : 'FN-U-412 L';
            perform action : 'FN-U-414 L';
            perform action : 'FN-U-415 L';
            perform action : 'FN-U-507 L' { @DeclaredUnallocated; }
            perform action : 'FN-T-306 L' { @DeclaredUnallocated; }
            part : 'CLPS';
            part : 'HDL';
            part : 'SCAN';
            part : 'LTV';
            part : 'HLS';
            part : 'XEVAS';
            part : 'ISH';
            part : 'PR';
            part : 'LSCL';
            part : 'LR1';
            part : 'LUR';
            allocate 'FN-T-101 L' to 'EC-CRT';
            allocate 'FN-T-102 L' to 'EC-CRT';
            allocate 'FN-T-103 L' to 'EC-CRT';
            allocate 'FN-T-104 L' to 'EC-CRT';
            allocate 'FN-T-105 L' to 'EC-CRT';
            allocate 'FN-T-106 L' to 'EC-CRT';
            allocate 'FN-T-107 L' to 'EC-CRT';
            allocate 'FN-T-108 L' to 'EC-CRT';
            allocate 'FN-T-109 L' to 'EC-CRT';
            allocate 'FN-T-110 L' to 'EC-CRT';
            allocate 'FN-T-111 L' to 'EC-CRT';
            allocate 'FN-T-112 L' to 'EC-CRT';
            allocate 'FN-T-113 L' to 'EC-CRT';
            allocate 'FN-T-201 L' to 'EC-CT';
            allocate 'FN-T-201 L' to 'EC-CRT';
            allocate 'FN-T-202 L' to 'EC-CT';
            allocate 'FN-T-203 L' to 'EC-CT';
            allocate 'FN-T-203 L' to 'EC-CRT';
            allocate 'FN-T-206 L' to 'EC-CT';
            allocate 'FN-T-209 L' to 'EC-CRT';
            allocate 'FN-T-210 L' to 'EC-CRT';
            allocate 'FN-T-211 L' to 'EC-CRT';
            allocate 'FN-T-304 L' to 'EC-CRT';
            allocate 'FN-T-305 L' to 'EC-CRT';
            allocate 'FN-T-307 L' to 'EC-CRT';
            allocate 'FN-T-308 L' to 'EC-CRT';
            allocate 'FN-T-401 L' to 'EC-CRT';
            allocate 'FN-T-402 L' to 'EC-CT';
            allocate 'FN-T-403 L' to 'EC-CT';
            allocate 'FN-T-403 L' to 'EC-CRT';
            allocate 'FN-G-101 L' to 'EC-EGS';
            allocate 'FN-G-102 L' to 'EC-CRT';
            allocate 'FN-G-102 L' to 'EC-EGS';
            allocate 'FN-G-103 L' to 'EC-EGS';
            allocate 'FN-G-104 L' to 'EC-CRT';
            allocate 'FN-G-104 L' to 'EC-EGS';
            allocate 'FN-G-105 L' to 'EC-CRT';
            allocate 'FN-G-105 L' to 'EC-EGS';
            allocate 'FN-G-106 L' to 'EC-EGS';
            allocate 'FN-G-107 L' to 'EC-EGS';
            allocate 'FN-G-201 L' to 'EC-EGS';
            allocate 'FN-G-202 L' to 'EC-EGS';
            allocate 'FN-G-203 L' to 'EC-EGS';
            allocate 'FN-H-101 L' to 'EC-HAB';
            allocate 'FN-H-103 L' to 'EC-CRT';
            allocate 'FN-H-201 L' to 'EC-HAB';
            allocate 'FN-X-101 L' to 'EC-HAB';
            allocate 'FN-L-101 L' to 'EC-HAB';
            allocate 'FN-L-201 L' to 'EC-HAB';
            allocate 'FN-L-202 L' to 'EC-CRT';
            allocate 'FN-P-101 L' to 'EC-PWR';
            allocate 'FN-P-301 L' to 'EC-PWR';
            allocate 'FN-P-305 L' to 'EC-CT';
            allocate 'FN-P-305 L' to 'EC-CRT';
            allocate 'FN-P-305 L' to 'EC-CM';
            allocate 'FN-P-305 L' to 'EC-HAB';
            allocate 'FN-P-401 L' to 'EC-HAB';
            allocate 'FN-P-401 L' to 'EC-PWR';
            allocate 'FN-P-402 L' to 'EC-HAB';
            allocate 'FN-M-101 L' to 'EC-EVA';
            allocate 'FN-M-102 L' to 'EC-EVA';
            allocate 'FN-M-201 L' to 'EC-EVA';
            allocate 'FN-M-202 L' to 'EC-CRT';
            allocate 'FN-M-202 L' to 'EC-HAB';
            allocate 'FN-M-203 L' to 'EC-CRT';
            allocate 'FN-M-203 L' to 'EC-HAB';
            allocate 'FN-M-302 L' to 'EC-CM';
            allocate 'FN-M-304 L' to 'EC-CM';
            allocate 'FN-M-401 L' to 'EC-CT';
            allocate 'FN-M-401 L' to 'EC-CRT';
            allocate 'FN-M-403 L' to 'EC-CT';
            allocate 'FN-M-501 L' to 'EC-CM';
            allocate 'FN-M-501 L' to 'EC-UM';
            allocate 'FN-M-503 L' to 'EC-UM';
            allocate 'FN-M-504 L' to 'EC-CM';
            allocate 'FN-M-506 L' to 'EC-CM';
            allocate 'FN-M-508 L' to 'EC-CM';
            allocate 'FN-M-601 L' to 'EC-CM';
            allocate 'FN-M-701 L' to 'EC-CM';
            allocate 'FN-M-701 L' to 'EC-UM';
            allocate 'FN-C-101 L' to 'EC-CPNT';
            allocate 'FN-C-101 L' to 'EC-HAB';
            allocate 'FN-C-103 L' to 'EC-CM';
            allocate 'FN-C-103 L' to 'EC-HAB';
            allocate 'FN-C-105 L' to 'EC-CPNT';
            allocate 'FN-C-105 L' to 'EC-HAB';
            allocate 'FN-C-106 L' to 'EC-CPNT';
            allocate 'FN-C-107 L' to 'EC-HAB';
            allocate 'FN-C-108 L' to 'EC-HAB';
            allocate 'FN-C-201 L' to 'EC-CPNT';
            allocate 'FN-C-204 L' to 'EC-CPNT';
            allocate 'FN-D-101 L' to 'EC-CRT';
            allocate 'FN-D-101 L' to 'EC-CM';
            allocate 'FN-D-101 L' to 'EC-HAB';
            allocate 'FN-D-105 L' to 'EC-CRT';
            allocate 'FN-D-105 L' to 'EC-HAB';
            allocate 'FN-D-201 L' to 'EC-HAB';
            allocate 'FN-A-103 L' to 'EC-CM';
            allocate 'FN-A-103 L' to 'EC-UM';
            allocate 'FN-A-104 L' to 'EC-CM';
            allocate 'FN-A-104 L' to 'EC-UM';
            allocate 'FN-A-105 L' to 'EC-UM';
            allocate 'FN-A-201 L' to 'EC-CPNT';
            allocate 'FN-A-202 L' to 'EC-CPNT';
            allocate 'FN-A-302 L' to 'EC-CM';
            allocate 'FN-A-302 L' to 'EC-UM';
            allocate 'FN-A-401 L' to 'EC-CPNT';
            allocate 'FN-A-402 L' to 'EC-CPNT';
            allocate 'FN-A-403 L' to 'EC-CM';
            allocate 'FN-A-403 L' to 'EC-HAB';
            allocate 'FN-I-104 L' to 'EC-UTL';
            allocate 'FN-I-201 L' to 'EC-UTL';
            allocate 'FN-I-202 L' to 'EC-UTL';
            allocate 'FN-I-205 L' to 'EC-UTL';
            allocate 'FN-U-102 L' to 'EC-CRT';
            allocate 'FN-U-102 L' to 'EC-CM';
            allocate 'FN-U-102 L' to 'EC-EVA';
            allocate 'FN-U-102 L' to 'EC-UM';
            allocate 'FN-U-103 L' to 'EC-UTL';
            allocate 'FN-U-203 L' to 'EC-HAB';
            allocate 'FN-U-204 L' to 'EC-HAB';
            allocate 'FN-U-206 L' to 'EC-CRT';
            allocate 'FN-U-301 L' to 'EC-EVA';
            allocate 'FN-U-302 L' to 'EC-EVA';
            allocate 'FN-U-303 L' to 'EC-EVA';
            allocate 'FN-U-303 L' to 'EC-UTL';
            allocate 'FN-U-304 L' to 'EC-EVA';
            allocate 'FN-U-304 L' to 'EC-UTL';
            allocate 'FN-U-401 L' to 'EC-CM';
            allocate 'FN-U-401 L' to 'EC-HAB';
            allocate 'FN-U-402 L' to 'EC-UTL';
            allocate 'FN-U-403 L' to 'EC-UTL';
            allocate 'FN-U-405 L' to 'EC-CRT';
            allocate 'FN-U-405 L' to 'EC-UTL';
            allocate 'FN-U-406 L' to 'EC-UTL';
            allocate 'FN-U-408 L' to 'EC-UTL';
            allocate 'FN-U-409 L' to 'EC-UTL';
            allocate 'FN-U-411 L' to 'EC-CM';
            allocate 'FN-U-412 L' to 'EC-CM';
            allocate 'FN-U-414 L' to 'EC-CRT';
            allocate 'FN-U-414 L' to 'EC-HAB';
            allocate 'FN-U-415 L' to 'EC-CRT';
            allocate 'FN-U-415 L' to 'EC-HAB';
            allocate 'FN-T-101 L' to 'SLS';
            allocate 'FN-T-101 L' to 'ORION';
            allocate 'FN-T-102 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-103 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-104 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-105 L' to 'ORION';
            allocate 'FN-T-106 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-106 L' to 'ORION';
            allocate 'FN-T-107 L' to 'ORION';
            allocate 'FN-T-108 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-109 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-110 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-111 L' to 'ORION';
            allocate 'FN-T-112 L' to 'SLS';
            allocate 'FN-T-112 L' to 'ORION';
            allocate 'FN-T-113 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-201 L' to 'CLPS';
            allocate 'FN-T-201 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-203 L' to 'CLPS';
            allocate 'FN-T-203 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-206 L' to 'HDL';
            allocate 'FN-T-209 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-210 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-211 L' to 'ORION';
            allocate 'FN-T-304 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-305 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-307 L' to 'ORION';
            allocate 'FN-T-308 L' to 'ORION';
            allocate 'FN-T-401 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-402 L' to 'CLPS';
            allocate 'FN-T-402 L' to 'HDL';
            allocate 'FN-T-403 L' to 'CLPS';
            allocate 'FN-T-403 L' to 'HDL';
            allocate 'FN-T-403 L' to 'HLS-SUSTAINED';
            allocate 'FN-G-101 L' to 'EGS';
            allocate 'FN-G-102 L' to 'SLS';
            allocate 'FN-G-102 L' to 'EGS';
            allocate 'FN-G-103 L' to 'EGS';
            allocate 'FN-G-104 L' to 'SLS';
            allocate 'FN-G-104 L' to 'EGS';
            allocate 'FN-G-105 L' to 'SLS';
            allocate 'FN-G-105 L' to 'EGS';
            allocate 'FN-G-106 L' to 'EGS';
            allocate 'FN-G-107 L' to 'EGS';
            allocate 'FN-G-201 L' to 'EGS';
            allocate 'FN-G-202 L' to 'EGS';
            allocate 'FN-G-203 L' to 'EGS';
            allocate 'FN-H-101 L' to 'PR';
            allocate 'FN-H-101 L' to 'ISH';
            allocate 'FN-H-103 L' to 'HLS-SUSTAINED';
            allocate 'FN-H-103 L' to 'ORION';
            allocate 'FN-H-201 L' to 'PR';
            allocate 'FN-H-201 L' to 'ISH';
            allocate 'FN-X-101 L' to 'PR';
            allocate 'FN-X-101 L' to 'ISH';
            allocate 'FN-L-101 L' to 'PR';
            allocate 'FN-L-101 L' to 'ISH';
            allocate 'FN-L-201 L' to 'PR';
            allocate 'FN-L-201 L' to 'ISH';
            allocate 'FN-L-202 L' to 'HLS-SUSTAINED';
            allocate 'FN-L-202 L' to 'ORION';
            allocate 'FN-P-101 L' to 'LR1';
            allocate 'FN-P-301 L' to 'LR1';
            allocate 'FN-P-305 L' to 'HDL';
            allocate 'FN-P-305 L' to 'HLS-SUSTAINED';
            allocate 'FN-P-305 L' to 'LTV';
            allocate 'FN-P-305 L' to 'PR';
            allocate 'FN-P-305 L' to 'ISH';
            allocate 'FN-P-401 L' to 'PR';
            allocate 'FN-P-401 L' to 'ISH';
            allocate 'FN-P-401 L' to 'LR1';
            allocate 'FN-P-402 L' to 'PR';
            allocate 'FN-P-402 L' to 'ISH';
            allocate 'FN-M-101 L' to 'XEVAS';
            allocate 'FN-M-102 L' to 'XEVAS';
            allocate 'FN-M-201 L' to 'XEVAS';
            allocate 'FN-M-202 L' to 'HLS-SUSTAINED';
            allocate 'FN-M-202 L' to 'PR';
            allocate 'FN-M-202 L' to 'ISH';
            allocate 'FN-M-203 L' to 'HLS-SUSTAINED';
            allocate 'FN-M-203 L' to 'PR';
            allocate 'FN-M-203 L' to 'ISH';
            allocate 'FN-M-302 L' to 'LTV';
            allocate 'FN-M-304 L' to 'LTV';
            allocate 'FN-M-401 L' to 'CLPS';
            allocate 'FN-M-401 L' to 'HLS-SUSTAINED';
            allocate 'FN-M-403 L' to 'HDL';
            allocate 'FN-M-501 L' to 'LTV';
            allocate 'FN-M-501 L' to 'LUR';
            allocate 'FN-M-503 L' to 'LUR';
            allocate 'FN-M-504 L' to 'LTV';
            allocate 'FN-M-506 L' to 'LTV';
            allocate 'FN-M-508 L' to 'LTV';
            allocate 'FN-M-601 L' to 'LTV';
            allocate 'FN-M-701 L' to 'LTV';
            allocate 'FN-M-701 L' to 'LUR';
            allocate 'FN-C-101 L' to 'SCAN';
            allocate 'FN-C-101 L' to 'LCRNS';
            allocate 'FN-C-101 L' to 'PR';
            allocate 'FN-C-101 L' to 'ISH';
            allocate 'FN-C-103 L' to 'LTV';
            allocate 'FN-C-103 L' to 'PR';
            allocate 'FN-C-103 L' to 'ISH';
            allocate 'FN-C-105 L' to 'SCAN';
            allocate 'FN-C-105 L' to 'LCRNS';
            allocate 'FN-C-105 L' to 'PR';
            allocate 'FN-C-105 L' to 'ISH';
            allocate 'FN-C-106 L' to 'SCAN';
            allocate 'FN-C-106 L' to 'LCRNS';
            allocate 'FN-C-107 L' to 'PR';
            allocate 'FN-C-107 L' to 'ISH';
            allocate 'FN-C-108 L' to 'ISH';
            allocate 'FN-C-201 L' to 'LCRNS';
            allocate 'FN-C-204 L' to 'SCAN';
            allocate 'FN-C-204 L' to 'LCRNS';
            allocate 'FN-D-101 L' to 'HLS-SUSTAINED';
            allocate 'FN-D-101 L' to 'LTV';
            allocate 'FN-D-101 L' to 'PR';
            allocate 'FN-D-101 L' to 'ISH';
            allocate 'FN-D-105 L' to 'HLS-SUSTAINED';
            allocate 'FN-D-105 L' to 'PR';
            allocate 'FN-D-105 L' to 'ISH';
            allocate 'FN-D-201 L' to 'PR';
            allocate 'FN-D-201 L' to 'ISH';
            allocate 'FN-A-103 L' to 'LTV';
            allocate 'FN-A-103 L' to 'MOONFALL';
            allocate 'FN-A-104 L' to 'LTV';
            allocate 'FN-A-104 L' to 'LUR';
            allocate 'FN-A-105 L' to 'LUR';
            allocate 'FN-A-201 L' to 'SCAN';
            allocate 'FN-A-202 L' to 'SCAN';
            allocate 'FN-A-302 L' to 'LTV';
            allocate 'FN-A-302 L' to 'LUR';
            allocate 'FN-A-401 L' to 'SCAN';
            allocate 'FN-A-402 L' to 'SCAN';
            allocate 'FN-A-403 L' to 'LTV';
            allocate 'FN-A-403 L' to 'PR';
            allocate 'FN-A-403 L' to 'ISH';
            allocate 'FN-I-104 L' to 'PROSPECT';
            allocate 'FN-I-201 L' to 'PROSPECT';
            allocate 'FN-I-202 L' to 'PROSPECT';
            allocate 'FN-I-205 L' to 'PROSPECT';
            allocate 'FN-U-102 L' to 'HLS-SUSTAINED';
            allocate 'FN-U-102 L' to 'LTV';
            allocate 'FN-U-102 L' to 'XEVAS';
            allocate 'FN-U-102 L' to 'MOONFALL';
            allocate 'FN-U-103 L' to 'VIPER';
            allocate 'FN-U-203 L' to 'PR';
            allocate 'FN-U-203 L' to 'ISH';
            allocate 'FN-U-204 L' to 'PR';
            allocate 'FN-U-204 L' to 'ISH';
            allocate 'FN-U-206 L' to 'ORION';
            allocate 'FN-U-301 L' to 'XEVAS';
            allocate 'FN-U-302 L' to 'XEVAS';
            allocate 'FN-U-303 L' to 'XEVAS';
            allocate 'FN-U-303 L' to 'UPE';
            allocate 'FN-U-304 L' to 'XEVAS';
            allocate 'FN-U-304 L' to 'UPE';
            allocate 'FN-U-401 L' to 'LTV';
            allocate 'FN-U-401 L' to 'PR';
            allocate 'FN-U-401 L' to 'ISH';
            allocate 'FN-U-402 L' to 'UPE';
            allocate 'FN-U-403 L' to 'UPE';
            allocate 'FN-U-405 L' to 'HLS-SUSTAINED';
            allocate 'FN-U-405 L' to 'UPE';
            allocate 'FN-U-406 L' to 'UPE';
            allocate 'FN-U-408 L' to 'UPE';
            allocate 'FN-U-409 L' to 'UPE';
            allocate 'FN-U-411 L' to 'LTV';
            allocate 'FN-U-412 L' to 'LTV';
            allocate 'FN-U-414 L' to 'HLS-SUSTAINED';
            allocate 'FN-U-414 L' to 'PR';
            allocate 'FN-U-414 L' to 'ISH';
            allocate 'FN-U-415 L' to 'HLS-SUSTAINED';
            allocate 'FN-U-415 L' to 'PR';
            allocate 'FN-U-415 L' to 'ISH';
            satisfy StakeholderExpectations::'KPP-09';
            satisfy StakeholderExpectations::'KPP-12';
        }
        timeslice part <'PH-B'> 'Beyond Phase 3' : MoonBasePhase {
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Moon Base Phases"; }
            attribute :>> order = 4;
            perform action : 'FN-T-101 L';
            perform action : 'FN-T-102 L';
            perform action : 'FN-T-103 L';
            perform action : 'FN-T-104 L';
            perform action : 'FN-T-105 L';
            perform action : 'FN-T-106 L';
            perform action : 'FN-T-107 L';
            perform action : 'FN-T-108 L';
            perform action : 'FN-T-109 L';
            perform action : 'FN-T-110 L';
            perform action : 'FN-T-111 L';
            perform action : 'FN-T-112 L';
            perform action : 'FN-T-113 L';
            perform action : 'FN-T-201 L';
            perform action : 'FN-T-202 L';
            perform action : 'FN-T-203 L';
            perform action : 'FN-T-204 L';
            perform action : 'FN-T-205 L';
            perform action : 'FN-T-206 L';
            perform action : 'FN-T-207 L' { @DeclaredUnallocated; }
            perform action : 'FN-T-208 L' { @DeclaredUnallocated; }
            perform action : 'FN-T-209 L';
            perform action : 'FN-T-210 L';
            perform action : 'FN-T-211 L';
            perform action : 'FN-T-212 L' { @DeclaredUnallocated; }
            perform action : 'FN-T-301 L' { @DeclaredUnallocated; }
            perform action : 'FN-T-302 L' { @DeclaredUnallocated; }
            perform action : 'FN-T-303 L' { @DeclaredUnallocated; }
            perform action : 'FN-T-304 L';
            perform action : 'FN-T-305 L';
            perform action : 'FN-T-306 L' { @DeclaredUnallocated; }
            perform action : 'FN-T-307 L';
            perform action : 'FN-T-308 L';
            perform action : 'FN-T-309 L' { @DeclaredUnallocated; }
            perform action : 'FN-T-401 L';
            perform action : 'FN-T-402 L';
            perform action : 'FN-T-403 L';
            perform action : 'FN-G-101 L';
            perform action : 'FN-G-102 L';
            perform action : 'FN-G-103 L';
            perform action : 'FN-G-104 L';
            perform action : 'FN-G-105 L';
            perform action : 'FN-G-106 L';
            perform action : 'FN-G-107 L';
            perform action : 'FN-G-201 L';
            perform action : 'FN-G-202 L';
            perform action : 'FN-G-203 L';
            perform action : 'FN-G-204 L' { @DeclaredUnallocated; }
            perform action : 'FN-G-205 L' { @DeclaredUnallocated; }
            perform action : 'FN-G-206 L' { @DeclaredUnallocated; }
            perform action : 'FN-G-207 L' { @DeclaredUnallocated; }
            perform action : 'FN-H-101 L';
            perform action : 'FN-H-102 L' { @DeclaredUnallocated; }
            perform action : 'FN-H-103 L';
            perform action : 'FN-H-201 L';
            perform action : 'FN-X-101 L';
            perform action : 'FN-X-103 L' { @DeclaredUnallocated; }
            perform action : 'FN-X-201 L' { @DeclaredUnallocated; }
            perform action : 'FN-L-101 L';
            perform action : 'FN-L-201 L';
            perform action : 'FN-L-202 L';
            perform action : 'FN-L-203 L' { @DeclaredUnallocated; }
            perform action : 'FN-L-205 L' { @DeclaredUnallocated; }
            perform action : 'FN-L-301 L' { @DeclaredUnallocated; }
            perform action : 'FN-L-401 L' { @DeclaredUnallocated; }
            perform action : 'FN-L-402 L' { @DeclaredUnallocated; }
            perform action : 'FN-L-403 L' { @DeclaredUnallocated; }
            perform action : 'FN-P-101 L';
            perform action : 'FN-P-102 L' { @DeclaredUnallocated; }
            perform action : 'FN-P-201 L' { @DeclaredUnallocated; }
            perform action : 'FN-P-202 L' { @DeclaredUnallocated; }
            perform action : 'FN-P-301 L';
            perform action : 'FN-P-302 L' { @DeclaredUnallocated; }
            perform action : 'FN-P-305 L';
            perform action : 'FN-P-401 L';
            perform action : 'FN-P-402 L';
            perform action : 'FN-M-101 L';
            perform action : 'FN-M-102 L';
            perform action : 'FN-M-103 L' { @DeclaredUnallocated; }
            perform action : 'FN-M-201 L';
            perform action : 'FN-M-202 L';
            perform action : 'FN-M-203 L';
            perform action : 'FN-M-302 L';
            perform action : 'FN-M-303 L' { @DeclaredUnallocated; }
            perform action : 'FN-M-304 L';
            perform action : 'FN-M-305 L' { @DeclaredUnallocated; }
            perform action : 'FN-M-401 L';
            perform action : 'FN-M-402 L' { @DeclaredUnallocated; }
            perform action : 'FN-M-403 L';
            perform action : 'FN-M-501 L';
            perform action : 'FN-M-502 L' { @DeclaredUnallocated; }
            perform action : 'FN-M-503 L';
            perform action : 'FN-M-504 L';
            perform action : 'FN-M-505 L' { @DeclaredUnallocated; }
            perform action : 'FN-M-506 L';
            perform action : 'FN-M-507 L' { @DeclaredUnallocated; }
            perform action : 'FN-M-508 L';
            perform action : 'FN-M-509 L' { @DeclaredUnallocated; }
            perform action : 'FN-M-510 L' { @DeclaredUnallocated; }
            perform action : 'FN-M-601 L';
            perform action : 'FN-M-602 L' { @DeclaredUnallocated; }
            perform action : 'FN-M-701 L';
            perform action : 'FN-C-101 L';
            perform action : 'FN-C-103 L';
            perform action : 'FN-C-105 L';
            perform action : 'FN-C-106 L';
            perform action : 'FN-C-107 L';
            perform action : 'FN-C-108 L';
            perform action : 'FN-C-201 L';
            perform action : 'FN-C-202 L' { @DeclaredUnallocated; }
            perform action : 'FN-C-203 L' { @DeclaredUnallocated; }
            perform action : 'FN-C-204 L';
            perform action : 'FN-C-205 L' { @DeclaredUnallocated; }
            perform action : 'FN-D-101 L';
            perform action : 'FN-D-103 L' { @DeclaredUnallocated; }
            perform action : 'FN-D-105 L';
            perform action : 'FN-D-201 L';
            perform action : 'FN-D-203 L' { @DeclaredUnallocated; }
            perform action : 'FN-A-101 L' { @DeclaredUnallocated; }
            perform action : 'FN-A-102 L' { @DeclaredUnallocated; }
            perform action : 'FN-A-103 L';
            perform action : 'FN-A-104 L';
            perform action : 'FN-A-105 L';
            perform action : 'FN-A-201 L';
            perform action : 'FN-A-202 L';
            perform action : 'FN-A-301 L' { @DeclaredUnallocated; }
            perform action : 'FN-A-302 L';
            perform action : 'FN-A-401 L';
            perform action : 'FN-A-402 L';
            perform action : 'FN-A-403 L';
            perform action : 'FN-A-404 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-101 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-102 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-103 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-104 L';
            perform action : 'FN-I-105 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-106 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-107 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-108 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-201 L';
            perform action : 'FN-I-202 L';
            perform action : 'FN-I-203 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-204 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-205 L';
            perform action : 'FN-I-206 L' { @DeclaredUnallocated; }
            perform action : 'FN-I-207 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-101 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-102 L';
            perform action : 'FN-U-103 L';
            perform action : 'FN-U-203 L';
            perform action : 'FN-U-204 L';
            perform action : 'FN-U-206 L';
            perform action : 'FN-U-301 L';
            perform action : 'FN-U-302 L';
            perform action : 'FN-U-303 L';
            perform action : 'FN-U-304 L';
            perform action : 'FN-U-305 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-306 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-401 L';
            perform action : 'FN-U-402 L';
            perform action : 'FN-U-403 L';
            perform action : 'FN-U-404 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-405 L';
            perform action : 'FN-U-406 L';
            perform action : 'FN-U-407 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-408 L';
            perform action : 'FN-U-409 L';
            perform action : 'FN-U-410 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-411 L';
            perform action : 'FN-U-412 L';
            perform action : 'FN-U-413 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-414 L';
            perform action : 'FN-U-415 L';
            perform action : 'FN-U-416 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-501 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-502 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-503 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-504 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-505 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-506 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-507 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-509 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-601 L' { @DeclaredUnallocated; }
            perform action : 'FN-U-602 L' { @DeclaredUnallocated; }
            part : 'CLPS';
            part : 'HDL';
            part : 'SCAN';
            part : 'LTV';
            part : 'HLS';
            part : 'XEVAS';
            part : 'ISH';
            part : 'PR';
            part : 'LSCL';
            part : 'LR1';
            part : 'LUR';
            allocate 'FN-T-101 L' to 'EC-CRT';
            allocate 'FN-T-102 L' to 'EC-CRT';
            allocate 'FN-T-103 L' to 'EC-CRT';
            allocate 'FN-T-104 L' to 'EC-CRT';
            allocate 'FN-T-105 L' to 'EC-CRT';
            allocate 'FN-T-106 L' to 'EC-CRT';
            allocate 'FN-T-107 L' to 'EC-CRT';
            allocate 'FN-T-108 L' to 'EC-CRT';
            allocate 'FN-T-109 L' to 'EC-CRT';
            allocate 'FN-T-110 L' to 'EC-CRT';
            allocate 'FN-T-111 L' to 'EC-CRT';
            allocate 'FN-T-112 L' to 'EC-CRT';
            allocate 'FN-T-113 L' to 'EC-CRT';
            allocate 'FN-T-201 L' to 'EC-CT';
            allocate 'FN-T-201 L' to 'EC-CRT';
            allocate 'FN-T-202 L' to 'EC-CT';
            allocate 'FN-T-203 L' to 'EC-CT';
            allocate 'FN-T-203 L' to 'EC-CRT';
            allocate 'FN-T-204 L' to 'EC-CT';
            allocate 'FN-T-205 L' to 'EC-CT';
            allocate 'FN-T-206 L' to 'EC-CT';
            allocate 'FN-T-209 L' to 'EC-CRT';
            allocate 'FN-T-210 L' to 'EC-CRT';
            allocate 'FN-T-211 L' to 'EC-CRT';
            allocate 'FN-T-304 L' to 'EC-CRT';
            allocate 'FN-T-305 L' to 'EC-CRT';
            allocate 'FN-T-307 L' to 'EC-CRT';
            allocate 'FN-T-308 L' to 'EC-CRT';
            allocate 'FN-T-401 L' to 'EC-CRT';
            allocate 'FN-T-402 L' to 'EC-CT';
            allocate 'FN-T-403 L' to 'EC-CT';
            allocate 'FN-T-403 L' to 'EC-CRT';
            allocate 'FN-G-101 L' to 'EC-EGS';
            allocate 'FN-G-102 L' to 'EC-CRT';
            allocate 'FN-G-102 L' to 'EC-EGS';
            allocate 'FN-G-103 L' to 'EC-EGS';
            allocate 'FN-G-104 L' to 'EC-CRT';
            allocate 'FN-G-104 L' to 'EC-EGS';
            allocate 'FN-G-105 L' to 'EC-CRT';
            allocate 'FN-G-105 L' to 'EC-EGS';
            allocate 'FN-G-106 L' to 'EC-EGS';
            allocate 'FN-G-107 L' to 'EC-EGS';
            allocate 'FN-G-201 L' to 'EC-EGS';
            allocate 'FN-G-202 L' to 'EC-EGS';
            allocate 'FN-G-203 L' to 'EC-EGS';
            allocate 'FN-H-101 L' to 'EC-HAB';
            allocate 'FN-H-103 L' to 'EC-CRT';
            allocate 'FN-H-201 L' to 'EC-HAB';
            allocate 'FN-X-101 L' to 'EC-HAB';
            allocate 'FN-L-101 L' to 'EC-HAB';
            allocate 'FN-L-201 L' to 'EC-HAB';
            allocate 'FN-L-202 L' to 'EC-CRT';
            allocate 'FN-P-101 L' to 'EC-PWR';
            allocate 'FN-P-301 L' to 'EC-PWR';
            allocate 'FN-P-305 L' to 'EC-CT';
            allocate 'FN-P-305 L' to 'EC-CRT';
            allocate 'FN-P-305 L' to 'EC-CM';
            allocate 'FN-P-305 L' to 'EC-HAB';
            allocate 'FN-P-401 L' to 'EC-HAB';
            allocate 'FN-P-401 L' to 'EC-PWR';
            allocate 'FN-P-402 L' to 'EC-HAB';
            allocate 'FN-M-101 L' to 'EC-EVA';
            allocate 'FN-M-102 L' to 'EC-EVA';
            allocate 'FN-M-201 L' to 'EC-EVA';
            allocate 'FN-M-202 L' to 'EC-CRT';
            allocate 'FN-M-202 L' to 'EC-HAB';
            allocate 'FN-M-203 L' to 'EC-CRT';
            allocate 'FN-M-203 L' to 'EC-HAB';
            allocate 'FN-M-302 L' to 'EC-CM';
            allocate 'FN-M-304 L' to 'EC-CM';
            allocate 'FN-M-401 L' to 'EC-CT';
            allocate 'FN-M-401 L' to 'EC-CRT';
            allocate 'FN-M-403 L' to 'EC-CT';
            allocate 'FN-M-501 L' to 'EC-CM';
            allocate 'FN-M-501 L' to 'EC-UM';
            allocate 'FN-M-503 L' to 'EC-UM';
            allocate 'FN-M-504 L' to 'EC-CM';
            allocate 'FN-M-506 L' to 'EC-CM';
            allocate 'FN-M-508 L' to 'EC-CM';
            allocate 'FN-M-601 L' to 'EC-CM';
            allocate 'FN-M-701 L' to 'EC-CM';
            allocate 'FN-M-701 L' to 'EC-UM';
            allocate 'FN-C-101 L' to 'EC-CPNT';
            allocate 'FN-C-101 L' to 'EC-HAB';
            allocate 'FN-C-103 L' to 'EC-CM';
            allocate 'FN-C-103 L' to 'EC-HAB';
            allocate 'FN-C-105 L' to 'EC-CPNT';
            allocate 'FN-C-105 L' to 'EC-HAB';
            allocate 'FN-C-106 L' to 'EC-CPNT';
            allocate 'FN-C-107 L' to 'EC-HAB';
            allocate 'FN-C-108 L' to 'EC-HAB';
            allocate 'FN-C-201 L' to 'EC-CPNT';
            allocate 'FN-C-204 L' to 'EC-CPNT';
            allocate 'FN-D-101 L' to 'EC-CRT';
            allocate 'FN-D-101 L' to 'EC-CM';
            allocate 'FN-D-101 L' to 'EC-HAB';
            allocate 'FN-D-105 L' to 'EC-CRT';
            allocate 'FN-D-105 L' to 'EC-HAB';
            allocate 'FN-D-201 L' to 'EC-HAB';
            allocate 'FN-A-103 L' to 'EC-CM';
            allocate 'FN-A-103 L' to 'EC-UM';
            allocate 'FN-A-104 L' to 'EC-CM';
            allocate 'FN-A-104 L' to 'EC-UM';
            allocate 'FN-A-105 L' to 'EC-UM';
            allocate 'FN-A-201 L' to 'EC-CPNT';
            allocate 'FN-A-202 L' to 'EC-CPNT';
            allocate 'FN-A-302 L' to 'EC-CM';
            allocate 'FN-A-302 L' to 'EC-UM';
            allocate 'FN-A-401 L' to 'EC-CPNT';
            allocate 'FN-A-402 L' to 'EC-CPNT';
            allocate 'FN-A-403 L' to 'EC-CM';
            allocate 'FN-A-403 L' to 'EC-HAB';
            allocate 'FN-I-104 L' to 'EC-UTL';
            allocate 'FN-I-201 L' to 'EC-UTL';
            allocate 'FN-I-202 L' to 'EC-UTL';
            allocate 'FN-I-205 L' to 'EC-UTL';
            allocate 'FN-U-102 L' to 'EC-CRT';
            allocate 'FN-U-102 L' to 'EC-CM';
            allocate 'FN-U-102 L' to 'EC-EVA';
            allocate 'FN-U-102 L' to 'EC-UM';
            allocate 'FN-U-103 L' to 'EC-UTL';
            allocate 'FN-U-203 L' to 'EC-HAB';
            allocate 'FN-U-204 L' to 'EC-HAB';
            allocate 'FN-U-206 L' to 'EC-CRT';
            allocate 'FN-U-301 L' to 'EC-EVA';
            allocate 'FN-U-302 L' to 'EC-EVA';
            allocate 'FN-U-303 L' to 'EC-EVA';
            allocate 'FN-U-303 L' to 'EC-UTL';
            allocate 'FN-U-304 L' to 'EC-EVA';
            allocate 'FN-U-304 L' to 'EC-UTL';
            allocate 'FN-U-401 L' to 'EC-CM';
            allocate 'FN-U-401 L' to 'EC-HAB';
            allocate 'FN-U-402 L' to 'EC-UTL';
            allocate 'FN-U-403 L' to 'EC-UTL';
            allocate 'FN-U-405 L' to 'EC-CRT';
            allocate 'FN-U-405 L' to 'EC-UTL';
            allocate 'FN-U-406 L' to 'EC-UTL';
            allocate 'FN-U-408 L' to 'EC-UTL';
            allocate 'FN-U-409 L' to 'EC-UTL';
            allocate 'FN-U-411 L' to 'EC-CM';
            allocate 'FN-U-412 L' to 'EC-CM';
            allocate 'FN-U-414 L' to 'EC-CRT';
            allocate 'FN-U-414 L' to 'EC-HAB';
            allocate 'FN-U-415 L' to 'EC-CRT';
            allocate 'FN-U-415 L' to 'EC-HAB';
            allocate 'FN-T-101 L' to 'SLS';
            allocate 'FN-T-101 L' to 'ORION';
            allocate 'FN-T-102 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-103 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-104 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-105 L' to 'ORION';
            allocate 'FN-T-106 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-106 L' to 'ORION';
            allocate 'FN-T-107 L' to 'ORION';
            allocate 'FN-T-108 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-109 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-110 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-111 L' to 'ORION';
            allocate 'FN-T-112 L' to 'SLS';
            allocate 'FN-T-112 L' to 'ORION';
            allocate 'FN-T-113 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-201 L' to 'CLPS';
            allocate 'FN-T-201 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-203 L' to 'CLPS';
            allocate 'FN-T-203 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-205 L' to 'CLPS';
            allocate 'FN-T-206 L' to 'HDL';
            allocate 'FN-T-209 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-210 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-211 L' to 'ORION';
            allocate 'FN-T-304 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-305 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-307 L' to 'ORION';
            allocate 'FN-T-308 L' to 'ORION';
            allocate 'FN-T-401 L' to 'HLS-SUSTAINED';
            allocate 'FN-T-402 L' to 'CLPS';
            allocate 'FN-T-402 L' to 'HDL';
            allocate 'FN-T-403 L' to 'CLPS';
            allocate 'FN-T-403 L' to 'HDL';
            allocate 'FN-T-403 L' to 'HLS-SUSTAINED';
            allocate 'FN-G-101 L' to 'EGS';
            allocate 'FN-G-102 L' to 'SLS';
            allocate 'FN-G-102 L' to 'EGS';
            allocate 'FN-G-103 L' to 'EGS';
            allocate 'FN-G-104 L' to 'SLS';
            allocate 'FN-G-104 L' to 'EGS';
            allocate 'FN-G-105 L' to 'SLS';
            allocate 'FN-G-105 L' to 'EGS';
            allocate 'FN-G-106 L' to 'EGS';
            allocate 'FN-G-107 L' to 'EGS';
            allocate 'FN-G-201 L' to 'EGS';
            allocate 'FN-G-202 L' to 'EGS';
            allocate 'FN-G-203 L' to 'EGS';
            allocate 'FN-H-101 L' to 'PR';
            allocate 'FN-H-101 L' to 'ISH';
            allocate 'FN-H-103 L' to 'HLS-SUSTAINED';
            allocate 'FN-H-103 L' to 'ORION';
            allocate 'FN-H-201 L' to 'PR';
            allocate 'FN-H-201 L' to 'ISH';
            allocate 'FN-X-101 L' to 'PR';
            allocate 'FN-X-101 L' to 'ISH';
            allocate 'FN-L-101 L' to 'PR';
            allocate 'FN-L-101 L' to 'ISH';
            allocate 'FN-L-201 L' to 'PR';
            allocate 'FN-L-201 L' to 'ISH';
            allocate 'FN-L-202 L' to 'HLS-SUSTAINED';
            allocate 'FN-L-202 L' to 'ORION';
            allocate 'FN-P-101 L' to 'LR1';
            allocate 'FN-P-301 L' to 'LR1';
            allocate 'FN-P-305 L' to 'HDL';
            allocate 'FN-P-305 L' to 'HLS-SUSTAINED';
            allocate 'FN-P-305 L' to 'LTV';
            allocate 'FN-P-305 L' to 'PR';
            allocate 'FN-P-305 L' to 'ISH';
            allocate 'FN-P-401 L' to 'PR';
            allocate 'FN-P-401 L' to 'ISH';
            allocate 'FN-P-401 L' to 'LR1';
            allocate 'FN-P-402 L' to 'PR';
            allocate 'FN-P-402 L' to 'ISH';
            allocate 'FN-M-101 L' to 'XEVAS';
            allocate 'FN-M-102 L' to 'XEVAS';
            allocate 'FN-M-201 L' to 'XEVAS';
            allocate 'FN-M-202 L' to 'HLS-SUSTAINED';
            allocate 'FN-M-202 L' to 'PR';
            allocate 'FN-M-202 L' to 'ISH';
            allocate 'FN-M-203 L' to 'HLS-SUSTAINED';
            allocate 'FN-M-203 L' to 'PR';
            allocate 'FN-M-203 L' to 'ISH';
            allocate 'FN-M-302 L' to 'LTV';
            allocate 'FN-M-304 L' to 'LTV';
            allocate 'FN-M-401 L' to 'CLPS';
            allocate 'FN-M-401 L' to 'HLS-SUSTAINED';
            allocate 'FN-M-403 L' to 'HDL';
            allocate 'FN-M-501 L' to 'LTV';
            allocate 'FN-M-501 L' to 'LUR';
            allocate 'FN-M-503 L' to 'LUR';
            allocate 'FN-M-504 L' to 'LTV';
            allocate 'FN-M-506 L' to 'LTV';
            allocate 'FN-M-508 L' to 'LTV';
            allocate 'FN-M-601 L' to 'LTV';
            allocate 'FN-M-701 L' to 'LTV';
            allocate 'FN-M-701 L' to 'LUR';
            allocate 'FN-C-101 L' to 'SCAN';
            allocate 'FN-C-101 L' to 'LCRNS';
            allocate 'FN-C-101 L' to 'PR';
            allocate 'FN-C-101 L' to 'ISH';
            allocate 'FN-C-103 L' to 'LTV';
            allocate 'FN-C-103 L' to 'PR';
            allocate 'FN-C-103 L' to 'ISH';
            allocate 'FN-C-105 L' to 'SCAN';
            allocate 'FN-C-105 L' to 'LCRNS';
            allocate 'FN-C-105 L' to 'PR';
            allocate 'FN-C-105 L' to 'ISH';
            allocate 'FN-C-106 L' to 'LCRNS';
            allocate 'FN-C-107 L' to 'PR';
            allocate 'FN-C-107 L' to 'ISH';
            allocate 'FN-C-108 L' to 'ISH';
            allocate 'FN-C-201 L' to 'SCAN';
            allocate 'FN-C-201 L' to 'LCRNS';
            allocate 'FN-C-204 L' to 'SCAN';
            allocate 'FN-C-204 L' to 'LCRNS';
            allocate 'FN-D-101 L' to 'HLS-SUSTAINED';
            allocate 'FN-D-101 L' to 'LTV';
            allocate 'FN-D-101 L' to 'PR';
            allocate 'FN-D-101 L' to 'ISH';
            allocate 'FN-D-105 L' to 'HLS-SUSTAINED';
            allocate 'FN-D-105 L' to 'PR';
            allocate 'FN-D-105 L' to 'ISH';
            allocate 'FN-D-201 L' to 'PR';
            allocate 'FN-D-201 L' to 'ISH';
            allocate 'FN-A-103 L' to 'LTV';
            allocate 'FN-A-103 L' to 'MOONFALL';
            allocate 'FN-A-104 L' to 'LTV';
            allocate 'FN-A-104 L' to 'LUR';
            allocate 'FN-A-105 L' to 'LUR';
            allocate 'FN-A-201 L' to 'SCAN';
            allocate 'FN-A-202 L' to 'SCAN';
            allocate 'FN-A-302 L' to 'LTV';
            allocate 'FN-A-302 L' to 'LUR';
            allocate 'FN-A-401 L' to 'SCAN';
            allocate 'FN-A-402 L' to 'SCAN';
            allocate 'FN-A-403 L' to 'LTV';
            allocate 'FN-A-403 L' to 'PR';
            allocate 'FN-A-403 L' to 'ISH';
            allocate 'FN-I-104 L' to 'PROSPECT';
            allocate 'FN-I-201 L' to 'PROSPECT';
            allocate 'FN-I-202 L' to 'PROSPECT';
            allocate 'FN-I-205 L' to 'PROSPECT';
            allocate 'FN-U-102 L' to 'HLS-SUSTAINED';
            allocate 'FN-U-102 L' to 'LTV';
            allocate 'FN-U-102 L' to 'XEVAS';
            allocate 'FN-U-102 L' to 'MOONFALL';
            allocate 'FN-U-103 L' to 'VIPER';
            allocate 'FN-U-203 L' to 'PR';
            allocate 'FN-U-203 L' to 'ISH';
            allocate 'FN-U-204 L' to 'PR';
            allocate 'FN-U-204 L' to 'ISH';
            allocate 'FN-U-206 L' to 'ORION';
            allocate 'FN-U-301 L' to 'XEVAS';
            allocate 'FN-U-302 L' to 'XEVAS';
            allocate 'FN-U-303 L' to 'XEVAS';
            allocate 'FN-U-303 L' to 'UPE';
            allocate 'FN-U-304 L' to 'XEVAS';
            allocate 'FN-U-304 L' to 'UPE';
            allocate 'FN-U-401 L' to 'LTV';
            allocate 'FN-U-401 L' to 'PR';
            allocate 'FN-U-401 L' to 'ISH';
            allocate 'FN-U-402 L' to 'UPE';
            allocate 'FN-U-403 L' to 'UPE';
            allocate 'FN-U-405 L' to 'HLS-SUSTAINED';
            allocate 'FN-U-405 L' to 'UPE';
            allocate 'FN-U-406 L' to 'UPE';
            allocate 'FN-U-408 L' to 'UPE';
            allocate 'FN-U-409 L' to 'UPE';
            allocate 'FN-U-411 L' to 'LTV';
            allocate 'FN-U-412 L' to 'LTV';
            allocate 'FN-U-414 L' to 'HLS-SUSTAINED';
            allocate 'FN-U-414 L' to 'PR';
            allocate 'FN-U-414 L' to 'ISH';
            allocate 'FN-U-415 L' to 'HLS-SUSTAINED';
            allocate 'FN-U-415 L' to 'PR';
            allocate 'FN-U-415 L' to 'ISH';
        }
        first 'PH-1' then 'PH-2';
        first 'PH-2' then 'PH-3';
        first 'PH-3' then 'PH-B';
    }

    view <'OD-1'> 'Surface Access and Cargo Delivery' : OperationalDomain {
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Domains"; }
        attribute :>> order = 1;
        viewpoint :>> vp {
            frame concern <'DC-SA-1'> 'Dissimilar redundancy of cargo launch and landers' : DomainConsideration {
                doc /* A robust ecosystem of cargo launch and lander capabilities is needed for architectural resilience; Moon Base operations must be sustainable through disruptions in vendor operations from economic or technical concerns, a lesson learned from ISS operations. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Surface Access and Cargo Delivery"; quote = "a robust ecosystem of cargo launch, and lander capabilities is needed to achieve architectural resilience"; }
                attribute order = 1;
            }
            frame concern <'DC-SA-2'> 'Robust and resilient manifesting' : DomainConsideration {
                doc /* The ability to defer specific payload manifesting as late as possible and/or change manifest assignments in response to delivery issues while maintaining lander cadence is essential; common interface standards are an enabling feature. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Surface Access and Cargo Delivery"; quote = "the ability to defer specific payload manifesting as late in the flow as possible"; }
                attribute order = 2;
            }
            frame concern <'DC-SA-3'> 'Landing site designation' : DomainConsideration {
                doc /* Cargo delivery will need to be directed to available landing locations as late in the process as feasible, given coordination of simultaneous human and robotic operations, deconfliction with existing infrastructure and seasonal lighting; necessary for robust manifesting. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Surface Access and Cargo Delivery"; quote = "Moon Base cargo delivery will need to be directed to available landing locations as late in the process as feasible"; }
                attribute order = 3;
            }
            frame concern <'DC-SA-4'> 'Risk tolerance by cargo value' : DomainConsideration {
                doc /* Cargo value and criticality vary; high value items such as a habitat may require higher NASA insight/integration than lower value items like a less costly power system not in the critical path. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Surface Access and Cargo Delivery"; quote = "Cargo value and criticality will vary significantly across Moon Base needs."; }
                attribute order = 4;
            }
            frame concern <'DC-SA-5'> 'Offloading and robotic interfaces' : DomainConsideration {
                doc /* Most delivered cargo must either be offloaded to the surface by the lander or provide safe clearance and access points for surface-based offloading; to be considered early as mid-scale and large landing capabilities are developed. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Surface Access and Cargo Delivery"; quote = "Most cargo, once delivered, will need to either be offloaded to the surface by the lander or provide safe clearance"; }
                attribute order = 5;
            }
            frame concern <'DC-SA-P1'> 'Phase 1 cargo mass under 1 to 2 tons' : DomainConsideration {
                doc /* Phase 1 payloads require lander-integrated deployment systems or small robotic mobility for offloading; with cargo mass generally under 1-2 tons, early landers (CLPS missions) support scouting, surface characterization, small rover deployment and early power and logistics demonstrations. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Surface Access and Cargo Delivery > Phase 1: Early Access and Demonstration Deliveries"; quote = "With cargo mass generally under 1–2 tons, early landers support initial scouting"; }
                attribute cargoMassMin = 1 [SI::tonne];
                attribute cargoMassMax = 2 [SI::tonne];
                ref part : 'CLPS';
                attribute order = 6;
            }
            frame concern <'DC-SA-P2'> 'Phase 2 routine 2 to 5 ton deliveries' : DomainConsideration {
                doc /* Phase 2 transitions to multi-ton cargo landers routinely delivering 2-5 tons of surface systems per mission (power nodes, communications, mobility, logistics pallets), with multiple dissimilar vendors, improving precision and reliability, and distributed emplacement across multiple South Pole locations. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Surface Access and Cargo Delivery > Phase 2: Mid-Size Cargo Delivery"; quote = "multi-ton cargo landers capable of routinely delivering 2–5 tons of surface systems per mission"; }
                attribute cargoMassPerMissionMin = 2 [SI::tonne];
                attribute cargoMassPerMissionMax = 5 [SI::tonne];
                attribute order = 7;
            }
            frame concern <'DC-SA-P2-OFF'> 'Phase 2 offloading by lander or surface mobility' : DomainConsideration {
                doc /* Robotic cargo mobility assets retrieve pallets from landers and move them to designated sites; offloading may be performed by the lander or surface-based mobility systems, with robotic manipulation and autonomous cargo handling crucial. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Surface Access and Cargo Delivery > Phase 2: Mid-Size Cargo Delivery"; quote = "robotic manipulation and autonomous cargo handling are crucial capabilities"; }
                attribute order = 8;
            }
            frame concern <'DC-SA-P3'> 'Phase 3 high-capacity logistics backbone' : DomainConsideration {
                doc /* By Phase 3 cargo landers are a high-capacity reliable logistics backbone delivering large elements; mature operations depend on robust landing cadence, routine multi-ton offloading and flexible site access to central habitation and remote exploration regions. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Surface Access and Cargo Delivery > Phase 3: Large Cargo Delivery for Sustained Surface Operations"; quote = "Mature surface operations depend on a robust landing cadence, routine multi"; }
                attribute order = 9;
            }
        }
    }
    view <'OD-2'> 'Communications and PNT' : OperationalDomain {
        doc /* Communications & Positioning, Navigation, and Timing. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Domains"; }
        attribute :>> order = 2;
        viewpoint :>> vp {
            frame concern <'DC-CP-1'> 'Direct-with-Earth links primary in Phase 1' : DomainConsideration {
                doc /* During Phase 1 lunar missions rely on Direct-with-Earth (DWE) links as the primary pathway until lunar relay capabilities are operational; expanded terrestrial ground stations are required for surface users, relay downlink, large science orbiters and redundant paths for critical assets. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Communications & Positioning, Navigation, and Timing > Communications Needs"; quote = "lunar missions will initially rely on Direct-with-Earth (DWE) links as the primary communications pathway"; }
                attribute order = 1;
            }
            frame concern <'DC-CP-2'> 'Centralized surface communications stations' : DomainConsideration {
                doc /* In Phases 2 and 3 centralized surface communications station(s) provide surface proximity communications (Wi-Fi, 5G) and alternative return link pathways, enabling more missions and higher throughput with fewer concurrent DWE or relay links. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Communications & Positioning, Navigation, and Timing > Communications Needs"; quote = "centralized surface communications station(s) will be erected to provide surface proximity communications (Wi-Fi, 5G) services"; }
                attribute order = 2;
            }
            frame concern <'DC-CP-3'> 'Proliferation of HD and UHD cameras' : DomainConsideration {
                doc /* Throughout all three phases NASA intends to proliferate HD/UHD cameras to observe EVAs and infrastructure construction, growing concurrent users and return data throughput. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Communications & Positioning, Navigation, and Timing > Communications Needs"; quote = "NASA intends to proliferate HD/UHD cameras across the lunar surface"; }
                attribute order = 3;
            }
            frame concern <'DC-CP-4'> 'RF links early and optical later' : DomainConsideration {
                doc /* Early missions rely on RF links (S-, X-, Ka-Band); Phases 2 and 3 may add technologies such as optical communications terminals for higher throughput. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Communications & Positioning, Navigation, and Timing > Communications Needs"; quote = "early missions will rely on Radio Frequency (RF) communications links (S-, X-, Ka-Band)"; }
                attribute bands = "S X Ka";
                attribute order = 4;
            }
            frame concern <'DC-CP-5'> 'Terrestrial PNT and onboard sensors in early Phase 1' : DomainConsideration {
                doc /* During the initial portion of Phase 1 users rely largely on terrestrial PNT sources and onboard sensors. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Communications & Positioning, Navigation, and Timing > Positioning, Navigation, and Timing Needs"; quote = "users will be largely reliant on terrestrial PNT sources and onboard sensors"; }
                attribute order = 5;
            }
            frame concern <'DC-CP-6'> 'Lunar Augmented Navigation Service baseline' : DomainConsideration {
                doc /* Once relays are operational the baseline navigation and timing approach is LANS: Augmented Forward Signals (AFS) transmitted continuously by multiple relay nodes; comparable to GNSS, four or more signals observed simultaneously form a full position, velocity and time solution. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Communications & Positioning, Navigation, and Timing > Positioning, Navigation, and Timing Needs"; quote = "four or more signals observed simultaneously by a user can be processed to form a complete position, velocity, and time (PVT) solution"; }
                attribute signalsForPVT = 4 { doc /* at least */ }
                attribute order = 6;
            }
            frame concern <'DC-CP-7'> 'LANS tied to Coordinated Lunar Time' : DomainConsideration {
                doc /* LANS must be tied to an established reference clock system representing the Coordinated Lunar Time (LTC) time scale. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Communications & Positioning, Navigation, and Timing > Positioning, Navigation, and Timing Needs"; quote = "LANS must be tied to an established reference clock system representing the Coordinated Lunar Time (LTC) time scale"; }
                attribute order = 7;
            }
            frame concern <'DC-CP-8'> 'Surface positioning within 10 m' : DomainConsideration {
                doc /* LANS signals combined with an onboard IMU should enable lunar surface positioning to within 10 m. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Communications & Positioning, Navigation, and Timing > Positioning, Navigation, and Timing Needs"; quote = "should be sufficient to enable lunar surface positioning to within 10 m"; }
                attribute positionAccuracy = 10 [SI::m] { doc /* at most */ }
                attribute order = 8;
            }
            frame concern <'DC-CP-9'> 'Augmented sensing for sub-10 m needs' : DomainConsideration {
                doc /* Hazard avoidance or proximity operations needing position knowledge better than 10 m require augmenting LANS radiometric observables with sensors such as LiDAR and cameras. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Communications & Positioning, Navigation, and Timing > Positioning, Navigation, and Timing Needs"; quote = "position knowledge requirements of less than 10 m will require users to augment LANS radiometric observables"; }
                attribute positionKnowledge = 10 [SI::m] { doc /* less than */ }
                attribute order = 9;
            }
            frame concern <'DC-CP-10'> 'PNT evolves by more relays and clocks' : DomainConsideration {
                doc /* PNT capabilities evolve primarily by expanding relay assets and reliable reference clock sources for increased availability and navigation accuracy. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Communications & Positioning, Navigation, and Timing > Positioning, Navigation, and Timing Needs"; quote = "expanding the number of relay assets and reliable reference clock sources"; }
                attribute order = 10;
            }
            frame concern <'DC-CP-P1'> 'Phase 1 self-contained communication nodes' : DomainConsideration {
                doc /* Phase 1 relies on DWE and initial local relay demonstrations; assets operate as self-contained nodes emphasizing connectivity over coverage, and generate knowledge on terrain, shadowing, thermal environments and local RF behavior for future placement. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Communications & Positioning, Navigation, and Timing > Phase 1: Initial Direct‑with‑Earth and Local Communications"; quote = "Initial architectures emphasize connectivity over widespread coverage"; }
                attribute order = 11;
            }
            frame concern <'DC-CP-P2'> 'Phase 2 regional coverage and shared wireless' : DomainConsideration {
                doc /* Surface-deployed assets introduce regional coverage and improved bandwidth; distributed nodes route traffic across early power microgrids; local 5G/Wi-Fi reduces landed mass by letting assets rely on shared infrastructure rather than independent high-power communications systems. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Communications & Positioning, Navigation, and Timing > Phase 2: Regional Surface Communications Infrastructure"; quote = "Local wireless capabilities (5G/Wi‑Fi) begin reducing landed mass requirements"; }
                attribute order = 12;
            }
            frame concern <'DC-CP-P3'> 'Phase 3 integrated surface and orbital network' : DomainConsideration {
                doc /* Communications mature into a fully integrated surface-and-orbital network: continuous high-bandwidth local connectivity, UHD video, high-accuracy PNT, persistent coverage and redundant pathways for critical data. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Communications & Positioning, Navigation, and Timing > Phase 3: Integrated Communications Network for Sustained Human Presence"; quote = "communications capabilities mature into a fully integrated surface"; }
                attribute order = 13;
            }
        }
    }
    view <'OD-3'> 'Power' : OperationalDomain {
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Domains"; }
        attribute :>> order = 3;
        viewpoint :>> vp {
            frame concern <'DC-PW-0'> 'Crewed stays in illumination and uncrewed night survival' : DomainConsideration {
                doc /* Crewed surface stays occur during extended illumination and night-time survival is performed by uncrewed assets, driving sizing of energy storage and autonomy across the grid. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power"; quote = "Crewed surface stays occur during extended illumination, and night"; }
                attribute order = 0;
            }
            frame concern <'DC-PW-A1'> 'Access to nonideal or previously unreachable sites' : DomainConsideration {
                doc /* Power infrastructure planning must account for: Access to nonideal or previously unreachable sites */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power"; quote = "Access to nonideal or previously unreachable sites"; }
                attribute order = 1;
            }
            frame concern <'DC-PW-A2'> 'Reduced onboard storage mass' : DomainConsideration {
                doc /* Power infrastructure planning must account for: Reduced onboard storage mass */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power"; quote = "Reduced onboard storage mass"; }
                attribute order = 2;
            }
            frame concern <'DC-PW-A3'> 'Operations in seasonal and terrain-driven darkness' : DomainConsideration {
                doc /* Power infrastructure planning must account for: Operations in seasonal and terrain-driven darkness */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power"; quote = "Operations in seasonal and terrain-driven darkness"; }
                attribute order = 3;
            }
            frame concern <'DC-PW-A4'> 'Robotic activities and infrastructure buildup' : DomainConsideration {
                doc /* Power infrastructure planning must account for: Robotic activities and infrastructure buildup */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power"; quote = "Robotic activities and infrastructure buildup"; }
                attribute order = 4;
            }
            frame concern <'DC-PW-A5'> 'Scalable architecture enabling base growth' : DomainConsideration {
                doc /* Power infrastructure planning must account for: Scalable architecture enabling base growth */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power"; quote = "Scalable architecture enabling base growth"; }
                attribute order = 5;
            }
            frame concern <'DC-PW-A6'> 'Distinct surface site types' : DomainConsideration {
                doc /* Power infrastructure planning must account for: Distinct surface site types, including distributed remote exploration regions and the central habitation region, each with different power loads, interfaces and distribution needs. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power"; quote = "Distinct surface site types, including distributed remote exploration regions and the central habitation region"; }
                attribute order = 6;
            }
            frame concern <'DC-PW-F1'> 'Dissimilar redundancy of power sources' : DomainConsideration {
                doc /* Use multiple power sources or technologies to adapt to different locations, advance the state of the art and enable human rating or other safety considerations. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power"; quote = "The system should use multiple power sources or technologies to adapt to different locations"; }
                attribute order = 7;
            }
            frame concern <'DC-PW-F2'> 'Power distribution across locations' : DomainConsideration {
                doc /* Distribute power across multiple locations by direct connections (e.g., cabling) or other means (e.g., power beaming). */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power"; quote = "The system needs to distribute power across multiple locations"; }
                attribute order = 8;
            }
            frame concern <'DC-PW-F3'> 'Mass efficiency of energy storage' : DomainConsideration {
                doc /* Energy storage (batteries and RFCs) is one of the largest mass drivers; integrated onboard storage may be 25-50% of a self-sufficient single element's landed mass; robustness to mix technologies by risk tolerance, readiness and mass efficiency is essential. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power"; quote = "may represent 25–50% of a self-sufficient single element"; }
                attribute storageMassFractionMin = 25 { doc /* in percent */ }
                attribute storageMassFractionMax = 50 { doc /* in percent */ }
                attribute order = 9;
            }
            frame concern <'DC-PW-F4'> 'User interface and standards' : DomainConsideration {
                doc /* Central interfaces enable multiple systems to connect to external power; interoperability and standards at interface definition are critical. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power"; quote = "The system should include central interfaces that enable multiple systems to connect to external power."; }
                attribute order = 10;
            }
            frame concern <'DC-PW-F5'> 'Power interface standards' : DomainConsideration {
                doc /* Must include 3 kV high-voltage grid connections, 120 VDC direct-to-user interfaces up to 6 kW, <500 W wireless inductive charging for small mobile assets, and standardized dust-tolerant LSPEC connectors. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power"; quote = "Power interface standards: Must include 3 kV high"; }
                abstract interface def <'IS-GRID'> 'High-voltage grid connection' :> InterfaceStandard {
                    doc /* 3 kV high-voltage grid connections. */
                    @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power"; quote = "3 kV high"; }
                    attribute voltage = 3 { doc /* in kV */ }
                    attribute order = 1;
                }
                abstract interface def <'IS-DTU'> 'Direct-to-user interface' :> InterfaceStandard {
                    doc /* 120 VDC direct-to-user interfaces up to 6 kW. */
                    @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power"; quote = "120 VDC direct"; }
                    attribute voltage = 120 [SI::V];
                    attribute current = "DC";
                    attribute power = 6 [SI::kW] { doc /* at most */ }
                    attribute order = 2;
                }
                abstract interface def <'IS-WIRELESS'> 'Wireless inductive charging' :> InterfaceStandard {
                    doc /* <500 W wireless inductive charging for small mobile assets. */
                    @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power"; quote = "<500 W wireless inductive charging for small mobile assets"; }
                    attribute power = 500 [SI::W] { doc /* less than */ }
                    attribute order = 3;
                }
                abstract interface def <'IS-LSPEC'> 'LSPEC connector' :> InterfaceStandard {
                    doc /* Standardized dust-tolerant LSPEC connectors provide the common interface for habitats, mobility systems, logistics carriers and science payloads. */
                    @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power"; quote = "Standardized dust"; }
                    attribute dustTolerant = true;
                    attribute order = 4;
                }
                attribute order = 11;
            }
            frame concern <'DC-PW-F6'> 'Autonomous manipulation and connectivity' : DomainConsideration {
                doc /* External power must be in place before crew arrive and support robotic operations between sorties, requiring autonomous systems that manipulate, deploy and connect power systems without humans. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power"; quote = "External power will need to be in place before crew arrive"; }
                attribute order = 12;
            }
            frame concern <'DC-PW-P1'> 'Phase 1 self-sufficient power' : DomainConsideration {
                doc /* Phase 1 elements generate and store their own energy (solar arrays, batteries, fuel cells) sized to survive darkness; demonstrations evaluate distribution to small numbers of users; early operations may use landers as interim survive-the-night power before utility nodes. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power > Phase 1: Self-Contained Power and Early Demonstrations"; quote = "Elements in Phase 1 are self-sufficient from a power perspective."; }
                attribute order = 13;
            }
            frame concern <'DC-PW-P2-SOLAR'> 'Phase 2 elevated solar power assets' : DomainConsideration {
                doc /* Solar-based assets at key sites use elevated arrays to capture low-angle sunlight with storage sized for long shadows; low-voltage interfaces serve mobility charging, hibernation and cargo; high-voltage interfaces serve early grid concepts; power units can augment communications via embedded wired data pathways. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power > Phase 2: Distributed Power Nodes and Regional Power Support"; quote = "Solar-based assets use elevated solar arrays to capture low-angle sunlight"; }
                attribute order = 14;
            }
            frame concern <'DC-PW-P2-NUC'> 'Phase 2 initial nuclear surface power' : DomainConsideration {
                doc /* Phase 2 introduces initial nuclear surface power, supplying at least one central site with a system that can scale beyond ten kilowatts through fission or aggregation of other technologies. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power > Phase 2: Distributed Power Nodes and Regional Power Support"; quote = "supplying at least one central site with a system that can scale beyond ten kilowatts"; }
                attribute power = 10 [SI::kW] { doc /* more than */ }
                attribute centralSites = 1 { doc /* at least */ }
                attribute order = 15;
            }
            frame concern <'DC-PW-P2-LAYOUT'> 'Phase 2 central multi-user and remote auxiliary power' : DomainConsideration {
                doc /* Phase 2 could emplace a larger multi-user power system at the central habitation region and smaller auxiliary systems at remote exploration regions for utilization and mobility survive-the-night. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power > Phase 2: Distributed Power Nodes and Regional Power Support"; quote = "emplace a larger multi-user power system at the central habitation region"; }
                attribute order = 16;
            }
            frame concern <'DC-PW-P3-BIDIR'> 'Phase 3 bidirectional power exchange' : DomainConsideration {
                doc /* Surface power stations support bidirectional exchange, letting assets draw from and feed excess power back into the grid; not all systems need bidirectional interfaces. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power > Phase 3: Integrated Surface Power Networks"; quote = "surface power stations will support bidirectional power exchange"; }
                attribute order = 17;
            }
            frame concern <'DC-PW-P3-ISRU'> 'Large-scale ISRU needs hundreds of kilowatts' : DomainConsideration {
                doc /* Large-scale in-situ resource utilization requires hundreds of kilowatts; a scalable grid can grow to accommodate it. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power > Phase 3: Integrated Surface Power Networks"; quote = "large-scale in-situ resource utilization require hundreds of kilowatts"; }
                attribute power = 100 [SI::kW] { doc /* at least */ }
                attribute order = 18;
            }
        }
    }
    view <'OD-4'> 'Mobility' : OperationalDomain {
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Domains"; }
        attribute :>> order = 4;
        viewpoint :>> vp {
            frame concern <'DC-MO-0'> 'Compatibility with landers power and cargo' : DomainConsideration {
                doc /* Mobility and robotics systems must be compatible with other infrastructures including landers, power and cargo in a symbiotic development. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility"; quote = "The systems will need to be compatible with other infrastructures including landers, power, and cargo"; }
                attribute order = 0;
            }
            frame concern <'DC-MO-D1'> 'Crew mobility demand' : DomainConsideration {
                doc /* Transport of 2 crew in EVA suits with tooling; total masses ~1000 kg; 10-20 km per EVA use; aggregate 100s of km per surface mission lunar month; higher demand for speed and safety; traverses of up to 20 deg slope. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Surface Transportation Demand"; quote = "Transport of 2 crew members in EVA spacesuits and associated tooling and equipment."; }
                attribute crew = 2;
                attribute mass = 1000 [SI::kg];
                attribute rangePerUseMin = 10 [SI::km];
                attribute rangePerUseMax = 20 [SI::km];
                attribute aggregateRangePerMonth = 100 [SI::km] { doc /* at least */ }
                attribute slope = 20 [SI::'°'] { doc /* at most */ }
                attribute order = 1;
            }
            frame concern <'DC-MO-D2'> 'Cargo mobility demand' : DomainConsideration {
                doc /* Cargo from 10s of kg science payloads to tons of crew commodities and logistics, plus maneuvering infrastructure; loaded operations 5-10 km per use; heavy cargo up to 15 deg within a region or 20 deg between regions. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Surface Transportation Demand"; quote = "These activities may need to support loaded operations in the 5 to 10km range per use"; }
                attribute payloadMass = 10 [SI::kg] { doc /* at least */ }
                attribute rangePerUseMin = 5 [SI::km];
                attribute rangePerUseMax = 10 [SI::km];
                attribute slopeWithinRegion = 15 [SI::'°'] { doc /* at most */ }
                attribute slopeBetweenRegions = 20 [SI::'°'] { doc /* at most */ }
                attribute order = 2;
            }
            frame concern <'DC-MO-D3'> 'Robotic cargo manipulation demand' : DomainConsideration {
                doc /* Lower scale: payloads from single to tens of kilograms with fine alignment for installation, deployment, connection or removal; higher scale: load or offload multi-ton cargo from landers or mobility with coarser alignment. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Surface Transportation Demand"; quote = "Support to interact with payloads ranging from single to tens of kilograms with fine alignment"; }
                attribute order = 3;
            }
            frame concern <'DC-MO-D4'> 'Surface preparation and regolith manipulation demand' : DomainConsideration {
                doc /* Addressing hazards, dust mitigation and terrain manipulation; mobility supporting robotics to manipulate or transform local features may need multi-ton cargo capability, high power and equipment positioning; construction or regolith transformation may drive specific capabilities. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Surface Transportation Demand"; quote = "Mobility systems supporting robotics to manipulate, transport or otherwise transform local features"; }
                attribute order = 4;
            }
            frame concern <'DC-MO-D5'> 'Element scale transport demand' : DomainConsideration {
                doc /* Human scale systems (habitation modules, power systems including nuclear) need purpose-built large-scale transport; drivers are interoperability for modules over 10 tons over 5-10 km with coarse and fine alignment for surface mating. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Surface Transportation Demand"; quote = "interoperability for modules more than 10 tons over 5 to 10 km"; }
                attribute moduleMass = 10 [SI::tonne] { doc /* more than */ }
                attribute rangeMin = 5 [SI::km];
                attribute rangeMax = 10 [SI::km];
                attribute order = 5;
            }
            frame concern <'DC-MO-E1'> 'Lighting influence on mobility' : DomainConsideration {
                doc /* Operate or sustain systems through temperature extremes and manage onboard power through sustained shadows; external power interface as mitigation; extreme lighting for sensors. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Environmental Influences"; quote = "Ability to operate or sustain systems through resulting extremes of temperature"; }
                attribute order = 6;
            }
            frame concern <'DC-MO-E2'> 'Terrain influence on mobility' : DomainConsideration {
                doc /* Operate across a wide range of slopes, conditions and hazards; detect, manage or avoid boulders, rocks, slope and traction issues within vehicle tolerances. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Environmental Influences"; quote = "Ability to detect, manage, or avoid boulders, rocks or conditions"; }
                attribute order = 7;
            }
            frame concern <'DC-MO-E3'> 'Regolith interaction influence on mobility' : DomainConsideration {
                doc /* Operate for necessary lifetimes despite geotechnical and electrostatic regolith properties, known and unknown, and abrasion. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Environmental Influences"; quote = "in the presence of geotechnical and electrostatic properties of lunar regolith"; }
                attribute order = 8;
            }
            frame concern <'DC-MO-PAL'> 'Palletization for mobility' : DomainConsideration {
                doc /* The logistics palletization strategy also enables mobility and external power for utilization payloads integrated into a pallet, avoiding purpose-built rovers or heavy internal power; a flexible standard is an ISS lesson learned. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Palletization for Mobility"; quote = "Technology demonstrations or other utilization payloads integrated into a pallet can also take advantage of the same ease of transportation"; }
                attribute order = 9;
            }
            frame concern <'DC-MO-P1'> 'Phase 1 self-sufficient reconnaissance mobility' : DomainConsideration {
                doc /* Phase 1 mobility is uncrewed reconnaissance, demonstrations and initial utilization; initial crew-capable mobility expands range beyond the landing area; all systems are fully self-sufficient for power. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Phase 1: Initial Surface Mobility"; quote = "mobility systems in this phase operate as fully self-sufficient assets"; }
                attribute order = 10;
            }
            frame concern <'DC-MO-P2-CREW'> 'Phase 2 crew EVA range up to 10 km' : DomainConsideration {
                doc /* More capable crewed mobility extends crew EVA operations up to 10 kilometers from landing or habitation sites and supports uncrewed operations between missions. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Phase 2: Expanded Crew Mobility & Robotic Operations"; quote = "extend crew EVA operations to distances of up to 10 kilometers from landing or habitation sites"; }
                attribute evaRange = 10 [SI::km] { doc /* at most */ }
                attribute order = 11;
            }
            frame concern <'DC-MO-P2-PR'> 'Pressurized Rover range about 20 km' : DomainConsideration {
                doc /* The Pressurized Rover combines transportation with a habitable environment, enabling multiday activities at ~20 km from fixed landing or habitation assets. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Phase 2: Expanded Crew Mobility & Robotic Operations"; quote = "~20 km from fixed landing or habitation assets"; }
                attribute range = 20 [SI::km];
                ref part : 'PR';
                attribute order = 12;
            }
            frame concern <'DC-MO-P2-LUR'> 'Lunar utility rovers relocate up to 2 tons' : DomainConsideration {
                doc /* Lunar utility rovers retrieve and transport cargo between landing areas and points of use and may assist site preparation; in Phase 2 they relocate up to 2 tons; shared power enables recharging and reduces onboard storage mass. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Phase 2: Expanded Crew Mobility & Robotic Operations"; quote = "In Phase 2, these rovers will be capable of relocating up to 2 tons of cargo."; }
                attribute cargoMass = 2 [SI::tonne] { doc /* at most */ }
                ref part : 'LUR';
                attribute order = 13;
            }
            frame concern <'DC-MO-P3'> 'Phase 3 servicing utility rovers and infrastructure recharging' : DomainConsideration {
                doc /* Utility rovers add manipulation for inspection, maintenance, repair and connecting electrical or fluid interfaces, heavier-lift transport of pallets, mated carriers and possibly habitation elements; compatible assets recharge from infrastructure, reducing power independence needs. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Mobility > Phase 3: Integrated Surface Mobility, Transport, and Servicing"; quote = "Utility rovers incorporate advanced manipulation capabilities for inspection, maintenance, repair"; }
                attribute order = 14;
            }
        }
    }
    view <'OD-5'> 'Logistics' : OperationalDomain {
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Domains"; }
        attribute :>> order = 5;
        viewpoint :>> vp {
            frame concern <'DC-LG-1'> 'Partial gravity terrain and dust change logistics' : DomainConsideration {
                doc /* Lunar surface logistics occur in partial gravity with challenging terrain and abrasive dust, resembling an Earth industrial worksite more than on-orbit stowage; NASA must support moving and handling multi-ton systems. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics"; quote = "conditions that resemble an Earth‑based industrial worksite far more than on‑orbit stowage and transfer"; }
                attribute order = 1;
            }
            frame concern <'DC-LG-2'> 'Hybrid logistics approach' : DomainConsideration {
                doc /* A hybrid approach combines small crew-handled carriers, palletized cargo and gas tanks, and large pressurized logistics modules mated to habitats, driven by crew carry mass limits, airlock and cabin volume limits, pressurized container overhead and, most importantly, crew time. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics"; quote = "Achieving this will require a hybrid approach that combines small, crew"; }
                attribute order = 2;
            }
            frame concern <'DC-LG-3'> 'About 8 tons per month for four crew' : DomainConsideration {
                doc /* Fully burdened, a single month of lunar base operations for four crew requires a total delivered cargo mass of approximately 8 tons. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics"; quote = "a single month of lunar base operations for four crew require a total delivered cargo mass of approximately 8 tons"; }
                attribute crew = 4;
                attribute mass = 8 [SI::tonne];
                attribute duration = "1 month";
                attribute order = 3;
            }
            frame concern <'DC-LG-4'> 'Logistics needs aggregated from crew duration and rates' : DomainConsideration {
                doc /* Logistics needs are aggregated from number of crew, length of stays and known use rates (consumables, spares, maintenance) informed by ISS; habitation element characteristics and delivery method also drive requirements. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics"; quote = "Logistics needs are aggregated based on number of crew, length of surface stays, and known rates of use."; }
                attribute order = 4;
            }
            frame concern <'DC-LG-5'> 'Logistics needs are front-loaded' : DomainConsideration {
                doc /* Needs do not scale linearly with duration: the first delivery covers outfitting, contingency and emergency equipment; later deliveries go increasingly to consumables, duration and capability. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics"; quote = "Logistics needs are front-loaded and do not scale linearly with mission duration."; }
                attribute order = 5;
            }
            frame concern <'DC-LG-PR-DUR'> 'Pallet count versus Pressurized Rover mission duration' : DomainConsideration {
                doc /* A single pallet can support an initial mission of about seven days; a second pallet can potentially approach a full-duration mission of about 28 days for two crew. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Pressurized Rover Logistics"; quote = "a single pallet can support an initial mission of approximately seven days"; }
                attribute crew = 2;
                attribute durationOnePallet = 7 [SI::day];
                attribute durationTwoPallets = 28 [SI::day] { doc /* at most */ }
                ref part : 'PR';
                attribute order = 6;
            }
            frame concern <'DC-LG-PR-AIRLOCK'> 'Pressurized Rover lacks an independent airlock' : DomainConsideration {
                doc /* Because the Pressurized Rover has no independent airlock its cabin may be exposed to vacuum during egress/ingress; cargo must stay contained, crew retrieve packaged cargo from the external pallet, repressurize then access it, adding packaging mass. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Pressurized Rover Logistics"; quote = "Because the Pressurized Rover does not provide an independent airlock"; }
                attribute order = 7;
            }
            frame concern <'DC-LG-OVERHEAD'> 'Logistics overhead reduction yields useful cargo' : DomainConsideration {
                doc /* A significant portion of delivered logistics mass enables delivery and protection rather than cargo; reducing pallet, packaging or overhead mass directly adds useful cargo within a fixed landed-mass allocation; logistics efficiency is a lever for duration, resilience and capability. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Pressurized Rover Logistics"; quote = "a significant portion of delivered logistics mass is associated with enabling the delivery and protection of cargo"; }
                attribute order = 8;
            }
            frame concern <'DC-LG-ISH'> 'Initial surface habitat airlock and docking interface' : DomainConsideration {
                doc /* The initial surface habitat has separate internal volumes including an airlock, keeping the primary volume pressurized during egress/ingress, and is expected to provide a docking interface enabling a different cargo transfer approach. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Initial Surface Habitat Logistics"; quote = "the initial habitat provides separate internal volumes, including an airlock"; }
                attribute order = 9;
            }
            frame concern <'DC-LG-ISH-MC'> 'Mated carrier for a 28-day two-crew habitat mission' : DomainConsideration {
                doc /* For a two-crew ~28-day mission logistics come in a pressurized mated carrier of ~4-5 t loaded (carrier plus cargo), enabling intravehicular transfer once mated; the trade shifts to the mass, capacity, reusability and utility of the integrated pressurized logistics system. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Initial Surface Habitat Logistics"; quote = "a pressurized mated carrier with an approximate loaded mass of 4–5 metric tons"; }
                attribute crew = 2;
                attribute durationDays = 28 [SI::day];
                attribute massMin = 4 [SI::tonne];
                attribute massMax = 5 [SI::tonne];
                ref part : 'ISH';
                attribute order = 10;
            }
            frame concern <'DC-LG-P3-TBD'> 'Phase 3 logistics quantities premature' : DomainConsideration {
                doc /* Future habitation elements are expected to favor pressurized IVA transfer; Phase 3 cargo quantities and duration estimates are premature and will be refined. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Initial Surface Habitat Logistics"; quote = "specific cargo quantities and mission duration estimates for these later architectural phases are premature"; }
                attribute order = 11;
            }
            frame concern <'DC-LG-STRATEGY'> 'Surface logistics strategy chain' : DomainConsideration {
                doc /* The strategy encompasses landing multi-ton cargo landers, offloading via davits or cranes, transport over multiple kilometers, staging or mating with robotic power/data connection, transfer into habitats and waste disposal in designated areas. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics"; quote = "offloading via davits or cranes; transportation from point of delivery to point of use over multiple kilometers"; }
                attribute order = 12;
            }
            frame concern <'DC-LG-DEP1'> 'Utility-scale mobility dependency' : DomainConsideration {
                doc /* Mobility assets capable of transporting, aligning and staging multi-ton mated carriers are integral; mobility dictates form factor, mass limits and interfaces; mated carriers may rely on its coarse and fine alignment for mating. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics"; quote = "Mobility assets capable of transporting, aligning, and staging multi-ton mated carriers are integral to logistics operations."; }
                attribute order = 13;
            }
            frame concern <'DC-LG-DEP2'> 'Cargo delivery and offloading dependency' : DomainConsideration {
                doc /* Offloading differs by concept: PR-era palletized cargo emphasizes unpressurized pallet manipulation and EVA retrieval; habitat-era pressurized carriers emphasize mobility-assisted alignment, mating and IVA transfer. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics"; quote = "Cargo offloading requirements differ by logistics concept"; }
                attribute order = 14;
            }
            frame concern <'DC-LG-DEP3'> 'External power assets dependency' : DomainConsideration {
                doc /* Power infrastructure provides conditioning and maintenance of logistics systems and minimizes disposable carrier overhead; most systems and food must stay pressurized and thermally stable before, during and after crew missions. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics"; quote = "Supporting power infrastructure will be utilized to provide conditioning and maintenance logistics systems"; }
                attribute order = 15;
            }
            frame concern <'DC-LG-DEP4'> 'Robotics and manipulation dependency' : DomainConsideration {
                doc /* Robotic systems (e.g., arms for power/data connections) on mobility assets to disaggregate pallets and install or manage logistics are necessary, maximizing crew time. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics"; quote = "Robotic systems (e.g., robotic arms to perform power/data connections) on existing mobility assets"; }
                attribute order = 16;
            }
            frame concern <'DC-LG-P1'> 'Phase 1 Artemis-delivered logistics' : DomainConsideration {
                doc /* Early short-duration crewed missions are supplied solely by logistics arriving with the crew aboard their lander, without separate delivery and retrieval. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Phase 1: Artemis Mission Logistics"; quote = "supplied solely through logistics arriving with the crew aboard their lander"; }
                attribute order = 17;
            }
            frame concern <'DC-LG-P2'> 'Phase 2 pre-deployed pallets retrieved by EVA' : DomainConsideration {
                doc /* Dedicated mid- to large cargo landers pre-deploy logistics pallets; where elements cannot mate, crew retrieve by EVA; mobility may bring a CPC pallet to the Pressurized Rover during a traverse; CPCs may also remove waste; late-load items still come with crew aboard HLS. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Phase 2: Independently Delivered and Retrieved Logistics"; quote = "Dedicated mid- to large-sized cargo landers pre-deploy logistics on pallets for retrieval after crew arrival."; }
                ref part : 'PR';
                ref part : 'HLS';
                attribute order = 18;
            }
            frame concern <'DC-LG-P3'> 'Phase 3 mated carriers for shirt-sleeve transfer' : DomainConsideration {
                doc /* Mated carriers of ~4-5 t loaded are transported and mated to compatible habitation elements for IVA transfer in a shirt-sleeve environment, reducing crew time and EVA; CPCs and pallets remain; elements without mating interfaces including the Pressurized Rover rely on external cargo and EVA; late-load items come with crew aboard HLS. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Logistics > Phase 3: Mated Cargo Delivery and Transfer"; quote = "each with an approximate loaded mass of 4-5 metric tons"; }
                attribute carrierLoadedMassMin = 4 [SI::tonne];
                attribute carrierLoadedMassMax = 5 [SI::tonne];
                ref part : 'PR';
                ref part : 'HLS';
                attribute order = 19;
            }
        }
    }
    view <'OD-6'> 'Habitation' : OperationalDomain {
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Domains"; }
        attribute :>> order = 6;
        viewpoint :>> vp {
            frame concern <'DC-HB-1'> 'Surface mating as a foundational capability' : DomainConsideration {
                doc /* Surface mating connects habitation elements into a pressurized complex and mates logistics carriers for IVA transfer, forming the backbone for pressurized transfer, shared environmental control and integrated crew operations. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Habitation"; quote = "surface mating becomes a foundational capability"; }
                attribute order = 1;
            }
            frame concern <'DC-HB-2'> 'Habitation depends on shared surface infrastructure' : DomainConsideration {
                doc /* Growing habitation depends on parallel buildup of distributed power generation and storage, high-availability communications and localized C&PNT feeding an integrated grid, reducing self-sufficiency needs per element. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Habitation"; quote = "Growing habitation capabilities also depend on the parallel buildup of surface infrastructure"; }
                attribute order = 2;
            }
            frame concern <'DC-HB-P1'> 'Phase 1 HLS as primary habitable volume' : DomainConsideration {
                doc /* During initial Artemis short-duration missions the HLS is the crew's primary habitable volume; HLS (surface) and Orion (orbit) are the only lunar habitation. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Habitation > Phase 1: Lander-based Habitation"; quote = "HLS (surface) and Orion (orbit) provide the only lunar habitation capabilities"; }
                ref part : 'HLS';
                ref part : 'ORION';
                attribute order = 3;
            }
            frame concern <'DC-HB-P2'> 'Phase 2 self-sufficient initial habitation' : DomainConsideration {
                doc /* Initial habitation elements including the Pressurized Rover provide habitation independent of HLS; additional fixed pressurized volumes could add accommodations and early IVA science; elements are largely self-sufficient in power, storage, communications and crew support. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Habitation > Phase 2: Initial Surface Habitation"; quote = "habitation elements are largely self-sufficient"; }
                ref part : 'PR';
                attribute order = 4;
            }
            frame concern <'DC-HB-P3'> 'Phase 3 central habitation for four crew' : DomainConsideration {
                doc /* Connected habitation elements form a central habitation area supporting four crew for longer missions with sleep stations, hygiene, exercise and IVA science; elements mate with each other and with mated carriers for water, gases, waste and cargo; functions are distributed and rely on shared services. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Habitation > Phase 3: Integrated Surface Habitation"; quote = "a central habitation area capable of supporting four crew members for longer-duration missions"; }
                attribute crew = 4;
                attribute order = 5;
            }
        }
    }

}
