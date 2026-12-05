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
    private import Traces::*;

    // SubArchitecture (12)
    view <'SA-A'> 'Autonomous Systems and Robotics' : SubArchitecture {
        doc /* The Autonomous Systems and Robotics sub-architecture integrates the unique and complementary capabilities of humans and robotic systems to maximize crew efficiency, provide needed capabilities during uncrewed mission phases, and expand exploration, science, and utilization opportunities across the architecture. Robots are not only well suited to tedious, highly repetitive, or hazardous tasks, but can also augment the abilities of human explorers through tailored suites of instruments or capabilities. This assistance enables crew to focus on higher-priority activities and improves safety without sacrificing operational effectiveness or mission reach. Mobile robotics can also improve access to areas of scientific interest; asset handling, repositioning, and utilization; logistics management; and infrastructure assembly, outfitting, and maintenance. They also enable robotic reconnaissance (e.g., scouting, surveying, mapping, collecting samples) in advance of crewed missions. */
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "A";
        viewpoint :>> vp {
            frame Gaps::'TG-1001' { @Inferred; }
            frame Gaps::'TG-1003' { @Inferred; }
            frame Gaps::'TG-1004' { @Inferred; }
            frame Gaps::'TG-1002' { @Inferred; }
            frame Gaps::'TG-1005' { @Inferred; }
        }
        view <'FA-A-100'> 'Robotic Assistance' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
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
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-A-201 L';
            expose 'FN-A-202 L';
            expose 'UC-A-201 L';
        }
        view <'FA-A-300'> 'Robotic Safeguards' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-A-301 L';
            expose 'FN-A-302 L';
            expose 'UC-A-301 L';
        }
        view <'FA-A-400'> 'Element Autonomy' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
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
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "C";
        viewpoint :>> vp {
            frame Gaps::'TG-0103' { @Inferred; }
            frame Gaps::'TG-0101' { @Inferred; }
            frame Gaps::'TG-0104' { @Inferred; }
            frame Gaps::'TG-0102' { @Inferred; }
        }
        view <'FA-C-100'> 'Communication' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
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
            attribute :>> source = "Decomposition workbook Key";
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
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "D";
        viewpoint :>> vp {
            frame Gaps::'TG-0201' { @Inferred; }
            frame Gaps::'TG-0202' { @Inferred; }
        }
        view <'FA-D-100'> 'Data Storage' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-D-101 L';
            expose 'FN-D-103 L';
            expose 'FN-D-105 L';
            expose 'UC-D-101 L';
        }
        view <'FA-D-200'> 'Data Processing' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-D-201 L';
            expose 'FN-D-203 L';
            expose 'UC-D-201 L';
        }
    }
    view <'SA-H'> 'Habitation Systems' : SubArchitecture {
        doc /* The Habitation Systems sub-architecture comprises controlled environments that ensure crew health and performance over the course of missions. The sub-architecture encompasses many exploration assets and capabilities throughout the architecture, each tailored to suit specific locations and the environments (e.g., deep space, lunar surface, Martian surface). Habitation functions include environmental control, life support, thermal control, EVA support, crew habitability (e.g., hygiene, nutrition, waste management, sleep, exercise), crew health, and crew survival. Habitation structures can vary drastically and can include modular, connected, pressurized volumes of various materials (e.g., inflatable soft goods, metallic structures, in-situ constructed components). Habitats scale in size and complexity based on crew size, mission duration, operational environment, and their ability to share functionality through interfaces with other exploration systems (e.g., consumables and power transfer). Other factors like gravity environment, crew tasks, and required crew motions also factor into overall volume. */
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "H";
        viewpoint :>> vp {
            frame Gaps::'TG-0301' { @Inferred; }
            frame Gaps::'TG-0303' { @Inferred; }
            frame Gaps::'TG-0304' { @Inferred; }
            frame Gaps::'TG-0305' { @Inferred; }
            frame Gaps::'TG-0302' { @Inferred; }
            frame Gaps::'TG-0307' { @Inferred; }
            frame Gaps::'TG-0306' { @Inferred; }
            frame Gaps::'TG-0308' { @Inferred; }
        }
        view <'FA-H-100'> 'Crewed' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-H-101 L';
            expose 'FN-H-102 L';
            expose 'FN-H-103 L';
            expose 'UC-H-101 L';
            expose 'UC-H-102 L';
            expose 'UC-H-105 L';
        }
        view <'FA-H-200'> 'Uncrewed' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-H-201 L';
            expose 'UC-H-201 L';
        }
    }
    view <'SA-X'> 'Human Systems' : SubArchitecture {
        doc /* The Human Systems sub-architecture comprises the capabilities of flight crew, ground/mission teams, and systems required to develop and execute safe and successful crewed and uncrewed missions. The sub-architecture focuses on providing an integrated, multidisciplinary, human-centered approach to design, development, operation, and performance of systems. While Human Systems is tightly coupled with all the other sub-architectures, it is also unique from hardware-based sub-architectures and includes the domains of human factors, habitability and environment, operations, training, maintainability and supportability, and safety. Thus, the Human Systems sub-architecture addresses human health and well-being, safety, risks, concept of operations, human/hardware/software interfaces and interactions in various environments, functional architecture, design integration, requirements development, verification and validation, and flight certification considerations. */
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "X";
        viewpoint :>> vp {
            frame Gaps::'TG-0406' { @Inferred; }
            frame Gaps::'TG-0405' { @Inferred; }
            frame Gaps::'TG-0403' { @Inferred; }
            frame Gaps::'TG-0404' { @Inferred; }
            frame Gaps::'TG-0401' { @Inferred; }
            frame Gaps::'TG-0402' { @Inferred; }
        }
        view <'FA-X-100'> 'Medical' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-X-101 L';
            expose 'FN-X-103 L';
            expose 'UC-X-101 L';
            expose 'UC-X-103 L';
        }
        view <'FA-X-200'> 'Training' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-X-201 L';
            expose 'UC-X-201 L';
            expose 'UC-X-203 L';
        }
    }
    view <'SA-G'> 'Infrastructure Support' : SubArchitecture {
        doc /* The Infrastructure Support sub-architecture comprises systems supporting crewed and robotic operations across the Earth (ground), in space, and in extraterrestrial surface domains. It includes the facilities, systems, equipment, and services required to support other sub-architectures. Many exploration activities require additional equipment and support functions. For example, ground processing and landing and recovery of spaceflight elements and logistics items support the Transportation sub-architecture. On the lunar surface, equipment for handling, accessing, and transferring dry goods and fluid commodities; common and portable lighting support equipment; and prepared regolith structures are all likely to be shared across sub-architectures. */
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "G";
        viewpoint :>> vp {
            frame Gaps::'TG-0501' { @Inferred; }
            frame Gaps::'TG-0505' { @Inferred; }
            frame Gaps::'TG-0504' { @Inferred; }
            frame Gaps::'TG-0503' { @Inferred; }
            frame Gaps::'TG-0502' { @Inferred; }
        }
        view <'FA-G-100'> 'Launch Services' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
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
            attribute :>> source = "Decomposition workbook Key";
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
            attribute :>> source = "Decomposition workbook Key";
            expose 'UC-G-301 L';
        }
    }
    view <'SA-I'> 'In-situ Resource Utilization Systems' : SubArchitecture {
        doc /* The  In-situ Resource Utilization Systems (ISRU) sub-architecture comprises systems designed to generate products or consumables from local resources on exploration missions. ISRU involves locating, mapping, and estimating extraterrestrial resource reserves and then extracting and processing them to generate products instead. The practice of ISRU reduces mission dependance on delivering products and consumables from Earth. As humans stay longer and go farther into space, ISRU practices empower Earth independence and more sustainable commercial operations. ISRU starts with resource identification, characterization, and mapping. This can include natural resources (e.g., regolith, water, atmosphere, etc.) and mission waste (e.g., crew trash, discarded hardware, etc.) ISRU production opportunities that can reduce mission cost or enable new operations include water, oxygen, and metals; human consumables and food production; feedstock for construction, manufacturing, and energy; and commodities for transportation vehicles, mobility systems, and propellant depots. */
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "I";
        viewpoint :>> vp {
            frame Gaps::'TG-0605' { @Inferred; }
            frame Gaps::'TG-0603' { @Inferred; }
            frame Gaps::'TG-0601' { @Inferred; }
            frame Gaps::'TG-0604' { @Inferred; }
            frame Gaps::'TG-0606' { @Inferred; }
        }
        view <'FA-I-100'> 'Resource Production' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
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
            attribute :>> source = "Decomposition workbook Key";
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
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "L";
        viewpoint :>> vp {
            frame Gaps::'TG-0701' { @Inferred; }
            frame Gaps::'TG-0702' { @Inferred; }
        }
        expose 'FN-L-401 L';
        expose 'FN-L-402 L';
        expose 'FN-L-403 L';
        view <'FA-L-100'> 'Mating' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-L-101 L';
        }
        view <'FA-L-200'> 'Logisitcs Transfer' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-L-201 L';
            expose 'FN-L-202 L';
            expose 'FN-L-203 L';
            expose 'FN-L-205 L';
            expose 'UC-L-201 L';
            expose 'UC-L-202 L';
        }
        view <'FA-L-300'> 'Waste' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-L-301 L';
        }
    }
    view <'SA-M'> 'Mobility Systems' : SubArchitecture {
        doc /* The Mobility Systems sub-architecture comprises capabilities that convey crew and/or cargo on and around a destination, including EVA systems. It spans robotic and crewed systems with both pressurized and unpressurized capabilities that extend exploration and utilization ranges. For the Human Lunar Return segment, spacesuits provide local lunar surface mobility. As the sub-architecture progresses to later segments, NASA adds mobility systems that provide unpressurized and pressurized local surface mobility for crewed and uncrewed periods. These systems provide faster and farther traverses as well as significantly increased carrying capacity. Autonomous and/or tele-operations enable key activities during uncrewed periods such as logistics resupply, outfitting, laying and connecting cables, and additional science and utilization opportunities. Additional capabilities provided by this sub-architecture may include the aggregation of infrastructure, including for larger elements like habitation and power systems. Associated mobility elements would transport these systems (up to 15 tons) from landing sites to points of use, which can be kilometers away in mountainous terrain. */
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "M";
        viewpoint :>> vp {
            frame Gaps::'TG-0805' { @Inferred; }
            frame Gaps::'TG-0806' { @Inferred; }
            frame Gaps::'TG-0801' { @Inferred; }
            frame Gaps::'TG-0807' { @Inferred; }
            frame Gaps::'TG-0808' { @Inferred; }
            frame Gaps::'TG-0804' { @Inferred; }
            frame Gaps::'TG-0802' { @Inferred; }
            frame Gaps::'TG-0803' { @Inferred; }
        }
        expose 'FN-M-701 L';
        view <'FA-M-100'> 'EVA' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-M-101 L';
            expose 'FN-M-102 L';
            expose 'FN-M-103 L';
            expose 'UC-M-101 L';
            expose 'UC-M-103 L';
        }
        view <'FA-M-200'> 'Ingress/Egress' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-M-201 L';
            expose 'FN-M-202 L';
            expose 'FN-M-203 L';
        }
        view <'FA-M-300'> 'Crew Mobility' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-M-302 L';
            expose 'FN-M-303 L';
            expose 'FN-M-304 L';
            expose 'FN-M-305 L';
            expose 'UC-M-301 L';
            expose 'UC-M-302 L';
            expose 'UC-M-303 L';
        }
        view <'FA-M-400'> 'Cargo Unloading' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-M-401 L';
            expose 'FN-M-402 L';
            expose 'FN-M-403 L';
            expose 'UC-M-401 L';
            expose 'UC-M-402 L';
        }
        view <'FA-M-500'> 'Cargo Repositioining' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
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
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-M-601 L';
            expose 'FN-M-602 L';
            expose 'UC-M-601 L';
            expose 'UC-M-602 L';
        }
    }
    view <'SA-P'> 'Power Systems' : SubArchitecture {
        doc /* The Power Systems sub-architecture comprises capabilities that supply electrical energy to elements and exploration assets. These capabilities include components and hardware for power generation (e.g., solar arrays, fission surface power), power distribution (e.g., electrical cables, induction, power management, control and distribution electronics), and energy storage (e.g., batteries, regenerative fuel cells). Interoperability is a key aspect of the Power Systems sub-architecture. This includes standardization of power interfaces (i.e., either hard or inductive connections) and the development of compatible power quality standards. The power sub-architecture includes coordination of missions where elements provide their own power as well as developing electrical energy infrastructure to support future needs and an over-all robust, resilient, and reliable architecture. Initially, the architecture presumes that each element and exploration asset can provide the power and energy storage needed to perform their intended missions. As the architecture progresses, the sub-architecture expands to include options such as internal augmentation, external augmentation, and/or a lunar power grid (utilizing standard bi-directional power interfaces). The potential use of multiple power units enables a broader deployment strategy with an increase in operational locations and enhanced capabilities for users. */
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "P";
        viewpoint :>> vp {
            frame Gaps::'TG-0903' { @Inferred; }
            frame Gaps::'TG-0901' { @Inferred; }
            frame Gaps::'TG-0902' { @Inferred; }
        }
        view <'FA-P-100'> 'Generation' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-P-101 L';
            expose 'FN-P-102 L';
            expose 'UC-P-101 L';
            expose 'UC-P-102 L';
        }
        view <'FA-P-200'> 'Storage' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-P-201 L';
            expose 'FN-P-202 L';
        }
        view <'FA-P-300'> 'Distribution' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-P-301 L';
            expose 'FN-P-302 L';
            expose 'FN-P-305 L';
            expose 'UC-P-301 L';
            expose 'UC-P-302 L';
        }
        view <'FA-P-400'> 'Utilization Power' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-P-401 L';
            expose 'FN-P-402 L';
        }
        view <'FA-P-500'> 'Contingency' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
            expose 'UC-P-501 L';
            expose 'UC-P-502 L';
        }
    }
    view <'SA-T'> 'Transportation Systems' : SubArchitecture {
        doc /* The Transportation Systems sub-architecture comprises capabilities that provide transportation functions for all phases of Moon and Mars exploration for both crew and cargo. This includes launch; transportation through space; entry, descent, and landing; ascent; and Earth re-entry. Transportation systems interface with a variety of systems and payloads in a variety of space and surface environments. These include habitation and other human support systems, ground and in-space communications systems, as well as refueling or recharging systems. Initial lunar segments will include transportation capabilities for the transit of crew and cargo to cislunar space, the landing of crew and cargo on the lunar surface, ascent of crew and limited cargo to cislunar space, and the safe return of crew and cargo to Earth. As missions expand to Mars, the transportation sub-architecture will evolve to include Mars transit; entry, descent, and landing; and ascent systems for cargo and crew. */
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "T";
        viewpoint :>> vp {
            frame Gaps::'TG-1103' { @Inferred; }
            frame Gaps::'TG-1104' { @Inferred; }
            frame Gaps::'TG-1101' { @Inferred; }
            frame Gaps::'TG-1105' { @Inferred; }
            frame Gaps::'TG-1107' { @Inferred; }
            frame Gaps::'TG-1106' { @Inferred; }
            frame Gaps::'TG-1102' { @Inferred; }
        }
        view <'FA-T-100'> 'Crew Transportation' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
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
            attribute :>> source = "Decomposition workbook Key";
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
            attribute :>> source = "Decomposition workbook Key";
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
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-T-401 L';
            expose 'FN-T-402 L';
            expose 'FN-T-403 L';
            expose 'UC-T-401 L';
            expose 'UC-T-402 L';
        }
        view <'FA-T-500'> 'Contingency' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
            expose 'UC-T-501 L';
        }
    }
    view <'SA-U'> 'Utilization Systems' : SubArchitecture {
        doc /* Utilization encompasses a range of activities that occur as part of the exploration campaign. These include science, research, test and evaluation, public outreach, education, and industrialization. The Utilization Systems sub-architecture comprises capabilities whose primary function is accomplishing these science, technology, and other activities, including sample and utilization cargo return to Earth. All sub-architectures ultimately support utilization; and utilization systems levy functions and use cases across all other sub-architectures. For instance, the return of a frozen lunar surface sample would not only necessitate the use of dedicated utilization payloads and equipment for collection, stowage, and conditioning, but also leverage systems such as mobility and C&PNT to reach the sample, power for long-term surface stowage, and transportation and ground systems to return the sample to a facility on Earth. Similarly, some items may serve multiple functions (e.g., engineering cameras designed for operations but can provide valuable data to science). However, the Utilization Systems sub-architecture includes systems that focus primarily on utilization. */
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "U";
        viewpoint :>> vp {
            frame Gaps::'TG-1201' { @Inferred; }
            frame Gaps::'TG-1202' { @Inferred; }
        }
        expose 'UC-U-723';
        view <'FA-U-100'> 'Observation' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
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
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-U-203 L';
            expose 'FN-U-204 L';
            expose 'FN-U-206 L';
            expose 'UC-U-201 L';
            expose 'UC-U-204 L';
        }
        view <'FA-U-300'> 'Recover Samples' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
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
            attribute :>> source = "Decomposition workbook Key";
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
            attribute :>> source = "Decomposition workbook Key";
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
            attribute :>> source = "Decomposition workbook Key";
            expose 'FN-U-601 L';
            expose 'FN-U-602 L';
            expose 'UC-U-602 L';
            expose 'UC-U-603 L';
        }
        view <'FA-U-700'> 'Science' : FunctionalArea {
            attribute :>> source = "Decomposition workbook Key";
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
            attribute :>> source = "Decomposition workbook Key";
            expose 'UC-U-801 L';
            expose 'UC-U-802 L';
            expose 'UC-U-803 L';
            expose 'UC-U-804 L';
            expose 'UC-U-805 L';
            expose 'UC-U-806 L';
            expose 'UC-U-807 L';
        }
    }

    // Segment (4)
    occurrence <'SEG-1'> 'Human Lunar Return' : Segment {
        doc /* The Human Lunar Return segment includes the initial capabilities, systems, and operations necessary to re-establish human presence and initial utilization (science, etc.) on and around the Moon for the first time in over 50 years. This segment primarily focuses on establishing supporting infrastructure to perform crewed missions to the Moon. Segment systems and capabilities span Earth, cislunar orbiting platforms, and foothold capabilities on the lunar surface. Initial utilization focuses on human-conducted science, sample collection, human research, and more. This segment includes initial Moon Base technology demonstrations. */
        attribute :>> source = "Vol 00 Segments";
        attribute :>> order = 1;
    }
    occurrence <'SEG-2'> 'Foundational Exploration' : Segment {
        doc /* The Foundational Exploration segment includes increasingly complex missions and excursions to a variety of sites of interest on the lunar surface for science and utilization. This segment also helps evaluate the systems, operations, human adaptations, and technologies required for Mars. The segment will enable surface missions of increasing duration and mobility that address identified research, testing, and demonstration objectives to enable Mars missions. These precursor missions will inform element design, testing, and operation for Mars missions. Foundational Exploration also begins the development of a sustainable human presence with the deployment of demonstrations and capabilities that will enable long-term infrastructure and sustained surface operations. This segment includes the majority of Moon Base development activities. */
        attribute :>> source = "Vol 00 Segments";
        attribute :>> order = 2;
    }
    occurrence <'SEG-3'> 'Sustained Lunar Evolution' : Segment {
        doc /* The Sustained Lunar Evolution segment is the broad future state that builds on the Human Lunar Return and Foundational Exploration segments and enables capabilities, systems, and operations to support regional and global utilization (science, etc.), expanded economic opportunity, and a steady cadence of human presence on and around the Moon. Here, we can envision various uses of the lunar surface and cislunar space to enable science, commerce, and further deep space exploration initiatives. This segment uses Moon Base infrastructure to enable an enduring human presence. */
        attribute :>> source = "Vol 00 Segments";
        attribute :>> order = 3;
    }
    occurrence <'SEG-4'> 'Humans to Mars' : Segment {
        doc /* The Humans to Mars segment captures the capabilities, systems, and operations necessary to enable the initial human exploration of the Red Planet. These systems will represent transportation, logistics, utilization, and more. This segment is an enabling capability of continued deep space exploration, with additional efforts to be identified as the architecture matures. The Moon Base serves as a testing ground for the operational capabilities and operational competencies needed for successful human Mars missions. */
        attribute :>> source = "Vol 00 Segments";
        attribute :>> order = 4;
    }

    // MoonBasePhase (4)
    individual part def 'Moon Base' {
        doc /* The Moon Base: the one base its phases build up. Source: Vol 02 Moon Base Phases. */
    }
    individual part moonBase : 'Moon Base' {
        doc /* The Moon Base over its phases. Source: Vol 02 Moon Base Phases. */
        timeslice part <'PH-1'> 'Phase 1: Access and Awareness' : MoonBasePhase {
            attribute :>> source = "Vol 02 Moon Base Phases";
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
            attribute :>> source = "Vol 02 Moon Base Phases";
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
            attribute :>> source = "Vol 02 Moon Base Phases";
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
            attribute :>> source = "Vol 02 Moon Base Phases";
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

    // OperationalDomain (6)
    view <'OD-1'> 'Surface Access and Cargo Delivery' : OperationalDomain {
        attribute :>> source = "Vol 02 Operational Domains";
        attribute :>> order = 1;
    }
    view <'OD-2'> 'Communications and PNT' : OperationalDomain {
        doc /* Communications & Positioning, Navigation, and Timing. */
        attribute :>> source = "Vol 02 Operational Domains";
        attribute :>> order = 2;
    }
    view <'OD-3'> 'Power' : OperationalDomain {
        attribute :>> source = "Vol 02 Operational Domains";
        attribute :>> order = 3;
    }
    view <'OD-4'> 'Mobility' : OperationalDomain {
        attribute :>> source = "Vol 02 Operational Domains";
        attribute :>> order = 4;
    }
    view <'OD-5'> 'Logistics' : OperationalDomain {
        attribute :>> source = "Vol 02 Operational Domains";
        attribute :>> order = 5;
    }
    view <'OD-6'> 'Habitation' : OperationalDomain {
        attribute :>> source = "Vol 02 Operational Domains";
        attribute :>> order = 6;
    }

}
