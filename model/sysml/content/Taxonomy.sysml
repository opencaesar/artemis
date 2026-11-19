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
    private import FunctionAllocations::*;

    // SubArchitecture (12)
    view 'SA-A' : SubArchitecture {
        doc /* The Autonomous Systems and Robotics sub-architecture integrates the unique and complementary capabilities of humans and robotic systems to maximize crew efficiency, provide needed capabilities during uncrewed mission phases, and expand exploration, science, and utilization opportunities across the architecture. Robots are not only well suited to tedious, highly repetitive, or hazardous tasks, but can also augment the abilities of human explorers through tailored suites of instruments or capabilities. This assistance enables crew to focus on higher-priority activities and improves safety without sacrificing operational effectiveness or mission reach. Mobile robotics can also improve access to areas of scientific interest; asset handling, repositioning, and utilization; logistics management; and infrastructure assembly, outfitting, and maintenance. They also enable robotic reconnaissance (e.g., scouting, surveying, mapping, collecting samples) in advance of crewed missions. */
        attribute :>> title = "Autonomous Systems and Robotics";
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "A";
    }
    view 'SA-C' : SubArchitecture {
        doc /* The Communications and Positioning, Navigation, and Timing (C&PNT) sub-architecture enables transmission and reception of end-to-end data flows and exploitable signals across all exploration assets. It provides services to accurately and precisely determine current location and orientation; determine path to desired position; and acquire and maintain accurate and precise time from a coordinated lunar time standard traceable to Earth's Coordinated Universal Time. C&PNT sub-architecture considerations include service regions, delivery mechanisms, and user burden, as well as how they evolve through the segments. Additionally, minimizing manual network management and maximizing interoperability of C&PNT services are key considerations in establishing an architecture that supports many different providers and users (e.g., government, commercial, scientific, international). The C&PNT sub-architecture and concept of operations will mature in response to user needs. Services may improve (e.g., with high-throughput optical and radio frequency links, autonomous network management, higher accuracy, increased capacity and availability, additional cislunar and lunar surface infrastructure), and service regions may expand beyond the lunar South Pole. Positioning, navigation, and timing (PNT) services may grow to realize Global Navigation Satellite System (GNSS)–like capabilities, providing extended regional or global services. More accurate PNT information will empower precision navigation, tracking, surveying, geolocation services, and temporal and spatial science. */
        attribute :>> title = "Communications and Positioning, Navigation, and Timing Systems";
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "C";
    }
    view 'SA-D' : SubArchitecture {
        doc /* The Data Systems and Management sub-architecture includes capabilities that work together to manage, compute, store, secure, and protect data within acceptable latency constraints for use throughout the architecture. This sub-architecture is tightly coupled with the C&PNT, Human Systems, and Autonomous Systems and Robotics sub-architectures and considers data interoperability and availability across the architecture. This sub-architecture encompasses the comprehensive framework that governs how the architecture manages, uses, and stores data as well as the subset of tools, models, processes, representations, and technologies designed to capture, store, process, and retrieve data efficiently and securely. From small-scale payloads to large, complex mission sequences, effective data management across the architecture ensures that NASA can derive valuable insights can be derived from raw data. The sub-architecture defines avionics and software systems; logical and conceptual data models using element-level data specifications; and relationships between elements. It addresses environment-tolerant avionics hardware; related software and databases; and systems that organize and maintain data. Sub-architecture responsibilities include analyzing data handling across communications and computational systems to ensure effective use of bandwidth and interoperability between current and future technologies. */
        attribute :>> title = "Data Systems and Management";
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "D";
    }
    view 'SA-H' : SubArchitecture {
        doc /* The Habitation Systems sub-architecture comprises controlled environments that ensure crew health and performance over the course of missions. The sub-architecture encompasses many exploration assets and capabilities throughout the architecture, each tailored to suit specific locations and the environments (e.g., deep space, lunar surface, Martian surface). Habitation functions include environmental control, life support, thermal control, EVA support, crew habitability (e.g., hygiene, nutrition, waste management, sleep, exercise), crew health, and crew survival. Habitation structures can vary drastically and can include modular, connected, pressurized volumes of various materials (e.g., inflatable soft goods, metallic structures, in-situ constructed components). Habitats scale in size and complexity based on crew size, mission duration, operational environment, and their ability to share functionality through interfaces with other exploration systems (e.g., consumables and power transfer). Other factors like gravity environment, crew tasks, and required crew motions also factor into overall volume. */
        attribute :>> title = "Habitation Systems";
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "H";
    }
    view 'SA-X' : SubArchitecture {
        doc /* The Human Systems sub-architecture comprises the capabilities of flight crew, ground/mission teams, and systems required to develop and execute safe and successful crewed and uncrewed missions. The sub-architecture focuses on providing an integrated, multidisciplinary, human-centered approach to design, development, operation, and performance of systems. While Human Systems is tightly coupled with all the other sub-architectures, it is also unique from hardware-based sub-architectures and includes the domains of human factors, habitability and environment, operations, training, maintainability and supportability, and safety. Thus, the Human Systems sub-architecture addresses human health and well-being, safety, risks, concept of operations, human/hardware/software interfaces and interactions in various environments, functional architecture, design integration, requirements development, verification and validation, and flight certification considerations. */
        attribute :>> title = "Human Systems";
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "X";
    }
    view 'SA-G' : SubArchitecture {
        doc /* The Infrastructure Support sub-architecture comprises systems supporting crewed and robotic operations across the Earth (ground), in space, and in extraterrestrial surface domains. It includes the facilities, systems, equipment, and services required to support other sub-architectures. Many exploration activities require additional equipment and support functions. For example, ground processing and landing and recovery of spaceflight elements and logistics items support the Transportation sub-architecture. On the lunar surface, equipment for handling, accessing, and transferring dry goods and fluid commodities; common and portable lighting support equipment; and prepared regolith structures are all likely to be shared across sub-architectures. */
        attribute :>> title = "Infrastructure Support";
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "G";
    }
    view 'SA-I' : SubArchitecture {
        doc /* The  In-situ Resource Utilization Systems (ISRU) sub-architecture comprises systems designed to generate products or consumables from local resources on exploration missions. ISRU involves locating, mapping, and estimating extraterrestrial resource reserves and then extracting and processing them to generate products instead. The practice of ISRU reduces mission dependance on delivering products and consumables from Earth. As humans stay longer and go farther into space, ISRU practices empower Earth independence and more sustainable commercial operations. ISRU starts with resource identification, characterization, and mapping. This can include natural resources (e.g., regolith, water, atmosphere, etc.) and mission waste (e.g., crew trash, discarded hardware, etc.) ISRU production opportunities that can reduce mission cost or enable new operations include water, oxygen, and metals; human consumables and food production; feedstock for construction, manufacturing, and energy; and commodities for transportation vehicles, mobility systems, and propellant depots. */
        attribute :>> title = "In-situ Resource Utilization Systems";
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "I";
    }
    view 'SA-L' : SubArchitecture {
        doc /* The Logistics Systems sub-architecture includes systems and capabilities needed for packaging, handling, staging, and transferring logistics items. These items include equipment, materials, supplies, and consumables needed to meet functional needs. The sub-architecture also includes approaches and capabilities for addressing trash and waste management (including meeting planetary protection requirements). Initially, logistics items and consumables are limited to those that arrive with crew. As time advances, the architecture introduces additional capabilities that fulfill broadening logistics needs, including supporting longer durations (e.g., for Mars missions). As the sub-architecture matures, it takes advantage of increased automation and/or in-situ sourcing of logistics resources. The amount and types of logistics items needed, along with their interfaces with surface elements, drive the type and quantity of the logistics carriers needed. Carrier types could include those suitable for EVA transfer (e.g., carriable through a hatch or an airlock). */
        attribute :>> title = "Logistics Systems";
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "L";
    }
    view 'SA-M' : SubArchitecture {
        doc /* The Mobility Systems sub-architecture comprises capabilities that convey crew and/or cargo on and around a destination, including EVA systems. It spans robotic and crewed systems with both pressurized and unpressurized capabilities that extend exploration and utilization ranges. For the Human Lunar Return segment, spacesuits provide local lunar surface mobility. As the sub-architecture progresses to later segments, NASA adds mobility systems that provide unpressurized and pressurized local surface mobility for crewed and uncrewed periods. These systems provide faster and farther traverses as well as significantly increased carrying capacity. Autonomous and/or tele-operations enable key activities during uncrewed periods such as logistics resupply, outfitting, laying and connecting cables, and additional science and utilization opportunities. Additional capabilities provided by this sub-architecture may include the aggregation of infrastructure, including for larger elements like habitation and power systems. Associated mobility elements would transport these systems (up to 15 tons) from landing sites to points of use, which can be kilometers away in mountainous terrain. */
        attribute :>> title = "Mobility Systems";
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "M";
    }
    view 'SA-P' : SubArchitecture {
        doc /* The Power Systems sub-architecture comprises capabilities that supply electrical energy to elements and exploration assets. These capabilities include components and hardware for power generation (e.g., solar arrays, fission surface power), power distribution (e.g., electrical cables, induction, power management, control and distribution electronics), and energy storage (e.g., batteries, regenerative fuel cells). Interoperability is a key aspect of the Power Systems sub-architecture. This includes standardization of power interfaces (i.e., either hard or inductive connections) and the development of compatible power quality standards. The power sub-architecture includes coordination of missions where elements provide their own power as well as developing electrical energy infrastructure to support future needs and an over-all robust, resilient, and reliable architecture. Initially, the architecture presumes that each element and exploration asset can provide the power and energy storage needed to perform their intended missions. As the architecture progresses, the sub-architecture expands to include options such as internal augmentation, external augmentation, and/or a lunar power grid (utilizing standard bi-directional power interfaces). The potential use of multiple power units enables a broader deployment strategy with an increase in operational locations and enhanced capabilities for users. */
        attribute :>> title = "Power Systems";
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "P";
    }
    view 'SA-T' : SubArchitecture {
        doc /* The Transportation Systems sub-architecture comprises capabilities that provide transportation functions for all phases of Moon and Mars exploration for both crew and cargo. This includes launch; transportation through space; entry, descent, and landing; ascent; and Earth re-entry. Transportation systems interface with a variety of systems and payloads in a variety of space and surface environments. These include habitation and other human support systems, ground and in-space communications systems, as well as refueling or recharging systems. Initial lunar segments will include transportation capabilities for the transit of crew and cargo to cislunar space, the landing of crew and cargo on the lunar surface, ascent of crew and limited cargo to cislunar space, and the safe return of crew and cargo to Earth. As missions expand to Mars, the transportation sub-architecture will evolve to include Mars transit; entry, descent, and landing; and ascent systems for cargo and crew. */
        attribute :>> title = "Transportation Systems";
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "T";
    }
    view 'SA-U' : SubArchitecture {
        doc /* Utilization encompasses a range of activities that occur as part of the exploration campaign. These include science, research, test and evaluation, public outreach, education, and industrialization. The Utilization Systems sub-architecture comprises capabilities whose primary function is accomplishing these science, technology, and other activities, including sample and utilization cargo return to Earth. All sub-architectures ultimately support utilization; and utilization systems levy functions and use cases across all other sub-architectures. For instance, the return of a frozen lunar surface sample would not only necessitate the use of dedicated utilization payloads and equipment for collection, stowage, and conditioning, but also leverage systems such as mobility and C&PNT to reach the sample, power for long-term surface stowage, and transportation and ground systems to return the sample to a facility on Earth. Similarly, some items may serve multiple functions (e.g., engineering cameras designed for operations but can provide valuable data to science). However, the Utilization Systems sub-architecture includes systems that focus primarily on utilization. */
        attribute :>> title = "Utilization Systems";
        attribute :>> source = "Vol 00 Sub-Architectures";
        attribute :>> letter = "U";
    }

    // FunctionalArea (44)
    view 'FA-T-100' : FunctionalArea {
        attribute :>> title = "Crew Transportation";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-T-200' : FunctionalArea {
        attribute :>> title = "Cargo Transportation";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-T-300' : FunctionalArea {
        attribute :>> title = "Cargo Conditioning";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-T-400' : FunctionalArea {
        attribute :>> title = "Landing";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-T-500' : FunctionalArea {
        attribute :>> title = "Contingency";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-G-100' : FunctionalArea {
        attribute :>> title = "Launch Services";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-G-200' : FunctionalArea {
        attribute :>> title = "Recovery";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-G-300' : FunctionalArea {
        attribute :>> title = "Astronaut Ground Training";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-H-100' : FunctionalArea {
        attribute :>> title = "Crewed";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-H-200' : FunctionalArea {
        attribute :>> title = "Uncrewed";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-X-100' : FunctionalArea {
        attribute :>> title = "Medical";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-X-200' : FunctionalArea {
        attribute :>> title = "Training";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-L-100' : FunctionalArea {
        attribute :>> title = "Mating";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-L-200' : FunctionalArea {
        attribute :>> title = "Logisitcs Transfer";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-L-300' : FunctionalArea {
        attribute :>> title = "Waste";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-P-100' : FunctionalArea {
        attribute :>> title = "Generation";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-P-200' : FunctionalArea {
        attribute :>> title = "Storage";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-P-300' : FunctionalArea {
        attribute :>> title = "Distribution";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-P-400' : FunctionalArea {
        attribute :>> title = "Utilization Power";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-P-500' : FunctionalArea {
        attribute :>> title = "Contingency";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-M-100' : FunctionalArea {
        attribute :>> title = "EVA";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-M-200' : FunctionalArea {
        attribute :>> title = "Ingress/Egress";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-M-300' : FunctionalArea {
        attribute :>> title = "Crew Mobility";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-M-400' : FunctionalArea {
        attribute :>> title = "Cargo Unloading";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-M-500' : FunctionalArea {
        attribute :>> title = "Cargo Repositioining";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-M-600' : FunctionalArea {
        attribute :>> title = "Asset Relocation";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-C-100' : FunctionalArea {
        attribute :>> title = "Communication";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-C-200' : FunctionalArea {
        attribute :>> title = "PNT";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-D-100' : FunctionalArea {
        attribute :>> title = "Data Storage";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-D-200' : FunctionalArea {
        attribute :>> title = "Data Processing";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-A-100' : FunctionalArea {
        attribute :>> title = "Robotic Assistance";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-A-200' : FunctionalArea {
        attribute :>> title = "Control of Robotics";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-A-300' : FunctionalArea {
        attribute :>> title = "Robotic Safeguards";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-A-400' : FunctionalArea {
        attribute :>> title = "Element Autonomy";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-I-100' : FunctionalArea {
        attribute :>> title = "Resource Production";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-I-200' : FunctionalArea {
        attribute :>> title = "Construction";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-U-100' : FunctionalArea {
        attribute :>> title = "Observation";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-U-200' : FunctionalArea {
        attribute :>> title = "Resource Provision";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-U-300' : FunctionalArea {
        attribute :>> title = "Recover Samples";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-U-400' : FunctionalArea {
        attribute :>> title = "Store Samples";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-U-500' : FunctionalArea {
        attribute :>> title = "Propellant Demonstration";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-U-600' : FunctionalArea {
        attribute :>> title = "ECLSS Demonstration";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-U-700' : FunctionalArea {
        attribute :>> title = "Science";
        attribute :>> source = "Decomposition workbook Key";
    }
    view 'FA-U-800' : FunctionalArea {
        attribute :>> title = "Other";
        attribute :>> source = "Decomposition workbook Key";
    }

    // Segment (4)
    occurrence 'SEG-1' : Segment {
        doc /* The Human Lunar Return segment includes the initial capabilities, systems, and operations necessary to re-establish human presence and initial utilization (science, etc.) on and around the Moon for the first time in over 50 years. This segment primarily focuses on establishing supporting infrastructure to perform crewed missions to the Moon. Segment systems and capabilities span Earth, cislunar orbiting platforms, and foothold capabilities on the lunar surface. Initial utilization focuses on human-conducted science, sample collection, human research, and more. This segment includes initial Moon Base technology demonstrations. */
        attribute :>> title = "Human Lunar Return";
        attribute :>> source = "Vol 00 Segments";
        attribute :>> order = 1;
    }
    occurrence 'SEG-2' : Segment {
        doc /* The Foundational Exploration segment includes increasingly complex missions and excursions to a variety of sites of interest on the lunar surface for science and utilization. This segment also helps evaluate the systems, operations, human adaptations, and technologies required for Mars. The segment will enable surface missions of increasing duration and mobility that address identified research, testing, and demonstration objectives to enable Mars missions. These precursor missions will inform element design, testing, and operation for Mars missions. Foundational Exploration also begins the development of a sustainable human presence with the deployment of demonstrations and capabilities that will enable long-term infrastructure and sustained surface operations. This segment includes the majority of Moon Base development activities. */
        attribute :>> title = "Foundational Exploration";
        attribute :>> source = "Vol 00 Segments";
        attribute :>> order = 2;
    }
    occurrence 'SEG-3' : Segment {
        doc /* The Sustained Lunar Evolution segment is the broad future state that builds on the Human Lunar Return and Foundational Exploration segments and enables capabilities, systems, and operations to support regional and global utilization (science, etc.), expanded economic opportunity, and a steady cadence of human presence on and around the Moon. Here, we can envision various uses of the lunar surface and cislunar space to enable science, commerce, and further deep space exploration initiatives. This segment uses Moon Base infrastructure to enable an enduring human presence. */
        attribute :>> title = "Sustained Lunar Evolution";
        attribute :>> source = "Vol 00 Segments";
        attribute :>> order = 3;
    }
    occurrence 'SEG-4' : Segment {
        doc /* The Humans to Mars segment captures the capabilities, systems, and operations necessary to enable the initial human exploration of the Red Planet. These systems will represent transportation, logistics, utilization, and more. This segment is an enabling capability of continued deep space exploration, with additional efforts to be identified as the architecture matures. The Moon Base serves as a testing ground for the operational capabilities and operational competencies needed for successful human Mars missions. */
        attribute :>> title = "Humans to Mars";
        attribute :>> source = "Vol 00 Segments";
        attribute :>> order = 4;
    }

    // MoonBasePhase (4)
    occurrence 'PH-1' : MoonBasePhase {
        attribute :>> title = "Phase 1: Access and Awareness";
        attribute :>> source = "Vol 02 Moon Base Phases";
        attribute :>> order = 1;
    }
    occurrence 'PH-2' : MoonBasePhase {
        attribute :>> title = "Phase 2: Enabling Infrastructure";
        attribute :>> source = "Vol 02 Moon Base Phases";
        attribute :>> order = 2;
    }
    occurrence 'PH-3' : MoonBasePhase {
        attribute :>> title = "Phase 3: Living and Working";
        attribute :>> source = "Vol 02 Moon Base Phases";
        attribute :>> order = 3;
    }
    occurrence 'PH-B' : MoonBasePhase {
        attribute :>> title = "Beyond Phase 3";
        attribute :>> source = "Vol 02 Moon Base Phases";
        attribute :>> order = 4;
    }

    // OperationalDomain (6)
    view 'OD-1' : OperationalDomain {
        attribute :>> title = "Surface Access and Cargo Delivery";
        attribute :>> source = "Vol 02 Operational Domains";
        attribute :>> order = 1;
    }
    view 'OD-2' : OperationalDomain {
        attribute :>> title = "Communications & Positioning, Navigation, and Timing";
        attribute :>> source = "Vol 02 Operational Domains";
        attribute :>> order = 2;
    }
    view 'OD-3' : OperationalDomain {
        attribute :>> title = "Power";
        attribute :>> source = "Vol 02 Operational Domains";
        attribute :>> order = 3;
    }
    view 'OD-4' : OperationalDomain {
        attribute :>> title = "Mobility";
        attribute :>> source = "Vol 02 Operational Domains";
        attribute :>> order = 4;
    }
    view 'OD-5' : OperationalDomain {
        attribute :>> title = "Logistics";
        attribute :>> source = "Vol 02 Operational Domains";
        attribute :>> order = 5;
    }
    view 'OD-6' : OperationalDomain {
        attribute :>> title = "Habitation";
        attribute :>> source = "Vol 02 Operational Domains";
        attribute :>> order = 6;
    }

}
