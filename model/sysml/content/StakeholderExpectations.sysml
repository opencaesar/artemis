package StakeholderExpectations {
    private import SEMethod::*;
    private import ADDTailoring::*;
    private import Taxonomy::*;
    private import ConOps::*;
    private import Functions::*;
    private import Elements::*;
    private import Gaps::*;
    private import Decisions::*;
    private import Discrepancies::*;
    private import Traces::*;
    private import FunctionAllocations::*;

    // ExplorationNeed (1)
    requirement 'NEED' : ExplorationNeed {
        doc /* NASA's human exploration architecture is the agency's roadmap for achieving national space policy and comprises crewed exploration of and enabling development efforts for deep space destinations like the Moon, Mars, and beyond. */
        attribute :>> title = "Human exploration of the Moon, Mars, and beyond";
        attribute :>> source = "Vol 00 Introduction";
    }

    // ValuePillar (3)
    concern 'PILLAR-SCI' : ValuePillar {
        doc /* Value of human exploration rooted in science. */
        attribute :>> title = "Science";
        attribute :>> source = "Vol 00 Three Pillars of Exploration";
    }
    concern 'PILLAR-ECON' : ValuePillar {
        doc /* Value of human exploration rooted in economic potential. */
        attribute :>> title = "Economic Potential";
        attribute :>> source = "Vol 00 Three Pillars of Exploration";
    }
    concern 'PILLAR-INSP' : ValuePillar {
        doc /* Value of human exploration rooted in inspiration. */
        attribute :>> title = "Inspiration";
        attribute :>> source = "Vol 00 Three Pillars of Exploration";
    }

    // ArchStakeholder (8)
    part 'SH-HSMD' : ArchStakeholder {
        doc /* Develops the human exploration architecture. */
        attribute :>> title = "Human Spaceflight Mission Directorate";
        attribute :>> source = "Vol 00 Scope";
    }
    part 'SH-NASA' : ArchStakeholder {
        doc /* Contribute inputs to the architecture. */
        attribute :>> title = "NASA mission directorates, centers, and technical authorities";
        attribute :>> source = "Vol 00 Purpose";
    }
    part 'SH-PROG' : ArchStakeholder {
        doc /* NASA programs/projects implementing elements. */
        attribute :>> title = "Implementing programs and projects";
        attribute :>> source = "Vol 00 Executive Summary";
    }
    part 'SH-IND' : ArchStakeholder {
        doc /* Commercial partners and providers. */
        attribute :>> title = "Commercial industry";
        attribute :>> source = "Vol 00 Executive Summary";
    }
    part 'SH-INTL' : ArchStakeholder {
        doc /* International space agencies and partners. */
        attribute :>> title = "International partners";
        attribute :>> source = "Vol 00 Executive Summary";
    }
    part 'SH-USG' : ArchStakeholder {
        doc /* Interagency stakeholders. */
        attribute :>> title = "Other U.S. government organizations";
        attribute :>> source = "Vol 00 Executive Summary";
    }
    part 'SH-ACAD' : ArchStakeholder {
        doc /* Academic contributors and investigators. */
        attribute :>> title = "Academia";
        attribute :>> source = "Vol 00 Purpose";
    }
    part 'SH-CREW' : ArchStakeholder {
        doc /* Astronauts executing missions. */
        attribute :>> title = "Crew";
        attribute :>> source = "Vol 00 Recurring Tenets (RT-3, RT-4)";
    }

    // RecurringTenet (9)
    concern 'RT-1' : RecurringTenet {
        doc /* Partner with international community to achieve common goals and objectives. */
        attribute :>> title = "International Collaboration";
        attribute :>> source = "Vol 00 Recurring Tenets";
    }
    concern 'RT-2' : RecurringTenet {
        doc /* Partner with U.S. industry to achieve common goals and objectives. */
        attribute :>> title = "Industry Collaboration";
        attribute :>> source = "Vol 00 Recurring Tenets";
    }
    concern 'RT-3' : RecurringTenet {
        doc /* Return crews safely to Earth while mitigating adverse impacts to crew health. */
        attribute :>> title = "Crew Return";
        attribute :>> source = "Vol 00 Recurring Tenets";
    }
    concern 'RT-4' : RecurringTenet {
        doc /* Maximize crew time available for science and engineering activities within planned mission durations. */
        attribute :>> title = "Crew Time";
        attribute :>> source = "Vol 00 Recurring Tenets";
    }
    concern 'RT-5' : RecurringTenet {
        doc /* When practical, design systems for maintainability, reuse, and/or recycling to support the long-term sustainability of operations and increase Earth independence. */
        attribute :>> title = "Maintainability";
        attribute :>> source = "Vol 00 Recurring Tenets";
    }
    concern 'RT-6' : RecurringTenet {
        doc /* Conduct all activities for the exploration and use of outer space for peaceful purposes consistent with international obligations, and principles for responsible behavior in space. */
        attribute :>> title = "Responsible Use";
        attribute :>> source = "Vol 00 Recurring Tenets";
    }
    concern 'RT-7' : RecurringTenet {
        doc /* Enable interoperability and commonality (technical, operations and process standards) among systems, elements, and crews throughout the campaign. */
        attribute :>> title = "Interoperability";
        attribute :>> source = "Vol 00 Recurring Tenets";
    }
    concern 'RT-8' : RecurringTenet {
        doc /* Leverage infrastructure in low-Earth orbit to support deep space human exploration activities. */
        attribute :>> title = "Leverage Low-Earth Orbit";
        attribute :>> source = "Vol 00 Recurring Tenets";
    }
    concern 'RT-9' : RecurringTenet {
        doc /* Foster the expansion of the economic sphere beyond Earth orbit to
support U.S. industry and innovation. */
        attribute :>> title = "Commerce and Space Development";
        attribute :>> source = "Vol 00 Recurring Tenets";
    }

    // ObjectiveGoal (10)
    requirement 'LPS' : ObjectiveGoal {
        doc /* Address high priority planetary science questions that are best accomplished by on-site human explorers on and around the Moon and Mars, aided by surface and orbiting robotic systems. */
        attribute :>> title = "Lunar and Planetary Science";
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> category = "Science";
    }
    requirement 'HS' : ObjectiveGoal {
        doc /* Address high priority heliophysics science and space weather questions that are best accomplished using a combination of human explorers and robotic systems at the Moon, at Mars, and in deep space. */
        attribute :>> title = "Heliophysics Science";
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> category = "Science";
    }
    requirement 'HBS' : ObjectiveGoal {
        doc /* Advance understanding of how biology responds to the environments of the Moon, Mars, and deep space to advance fundamental knowledge, support safe, productive human space missions and reduce risks for future exploration */
        attribute :>> title = "Human and Biological Science";
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> category = "Science";
    }
    requirement 'PPS' : ObjectiveGoal {
        doc /* Address high priority physics and physical science questions that are best accomplished by using unique attributes of the lunar environment. */
        attribute :>> title = "Physics and Physical Science";
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> category = "Science";
    }
    requirement 'SE' : ObjectiveGoal {
        doc /* Develop integrated human and robotic methods and advanced techniques that enable high-priority scientific questions to be addressed around and on the Moon and Mars. */
        attribute :>> title = "Science-Enabling";
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> category = "Science";
    }
    requirement 'AS' : ObjectiveGoal {
        doc /* Conduct science on the Moon, in cislunar space, and around and on Mars using integrated human and robotic methods and advanced techniques, to inform design and development of exploration systems and enable safe operations. */
        attribute :>> title = "Applied Science";
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> category = "Science";
    }
    requirement 'LI' : ObjectiveGoal {
        doc /* Create an interoperable global lunar utilization infrastructure where U.S. industry and international partners can maintain continuous robotic and human presence on the lunar surface for a robust lunar economy without NASA as the sole user, while accomplishing science objectives and testing for Mars. */
        attribute :>> title = "Lunar Infrastructure";
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> category = "Infrastructure";
    }
    requirement 'MI' : ObjectiveGoal {
        doc /* Create essential infrastructure to support initial human Mars exploration campaign. */
        attribute :>> title = "Mars Infrastructure";
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> category = "Infrastructure";
    }
    requirement 'TH' : ObjectiveGoal {
        doc /* Develop and demonstrate an integrated system of systems to conduct a campaign of human exploration missions to the Moon and Mars, while living and working on the lunar and Martian surface, with safe return to Earth. */
        attribute :>> title = "Transportation and Habitation";
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> category = "Transportation";
    }
    requirement 'OP' : ObjectiveGoal {
        doc /* Conduct human missions on the surface and around the Moon followed by missions to Mars. Using a gradual build-up approach, these missions will demonstrate technologies and operations to live and work on a planetary surface other than Earth, with a safe return to Earth at the completion of the missions. */
        attribute :>> title = "Operations";
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> category = "Operations";
    }

    // ExplorationObjective (63)
    requirement 'LPS-01 LM' : ExplorationObjective {
        doc /* Uncover the record of solar system origin and early history, by determining how and when planetary bodies formed and differentiated, characterizing the impact chronology of the inner solar system as recorded on the Moon and Mars, and characterize how impact rates in the inner solar system have changed over time as recorded on the Moon and Mars. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'LPS-02 LM' : ExplorationObjective {
        doc /* Advance understanding of the geologic processes that affect planetary bodies by determining the interior structures, characterizing the magmatic histories, characterizing ancient, modern, and evolution of atmospheres/exospheres, and investigating how active processes modify the surfaces of the Moon and Mars. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'LPS-03 LM' : ExplorationObjective {
        doc /* Reveal inner solar system volatile origin and delivery processes by determining the age, origin, distribution, abundance, composition, transport, and sequestration of lunar and Martian volatiles. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'LPS-04 LM' : ExplorationObjective {
        doc /* Advance understanding of the origin of life in the solar system by identifying where and when potentially habitable environments exist(ed), what processes led to their formation, how planetary environments and habitable conditions have co-evolved over time, and whether there is evidence of past or present life in the solar system beyond Earth */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'HS-01 LM' : ExplorationObjective {
        doc /* Improve understanding of space weather phenomena to enable enhanced observation and prediction of the dynamic environment from space to the surface at the Moon and Mars. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'HS-02 LM' : ExplorationObjective {
        doc /* Determine the history of the Sun and solar system as recorded in the lunar and Martian regolith. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'HS-03 LM' : ExplorationObjective {
        doc /* Investigate and characterize fundamental plasma processes, including dust-plasma interactions, using the cislunar, near-Mars, and surface environments as laboratories. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'HS-04 LM' : ExplorationObjective {
        doc /* Improve understanding of magnetotail and pristine solar wind dynamics in the vicinity of the Moon and around Mars. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'HBS-01 LM' : ExplorationObjective {
        doc /* Understand the effects of short- and long-duration exposure to the environments of the Moon, Mars, and deep space on biological systems and health, using humans, model organisms, systems of human physiology, and plants. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'HBS-02 LM' : ExplorationObjective {
        doc /* Evaluate and validate progressively Earth-independent crew health & performance systems and operations with mission durations representative of Mars-class missions. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'HBS-03 LM' : ExplorationObjective {
        doc /* Characterize and evaluate how the interaction of exploration systems and the deep space environment affect human health, performance, and space human factors to inform future exploration-class missions. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'PPS-01 L' : ExplorationObjective {
        doc /* Conduct astrophysics and fundamental physics investigations of space and time from the radio quiet environment of the lunar far side. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
    }
    requirement 'PPS-02 LM' : ExplorationObjective {
        doc /* Advance understanding of physical systems and fundamental physics by utilizing the unique environments of the Moon, Mars, and deep space. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'SE-01 LM' : ExplorationObjective {
        doc /* Provide in-depth, mission-specific science training for astronauts to enable crew to perform high-priority or transformational science on the surface of the Moon, and Mars, and in deep space. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'SE-02 LM' : ExplorationObjective {
        doc /* Enable Earth-based scientists to remotely support astronaut surface and deep space activities using advanced techniques and tools. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'SE-03 LM' : ExplorationObjective {
        doc /* Develop the capability to retrieve core samples of frozen volatiles from permanently shadowed regions on the Moon and volatile-bearing sites on Mars and to deliver them in pristine states to modern curation facilities on
Earth. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'SE-04 LM' : ExplorationObjective {
        doc /* Return representative samples from multiple locations across the surface of the Moon and Mars, with sample mass commensurate with mission-specific science priorities. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'SE-05 LM' : ExplorationObjective {
        doc /* Use robotic techniques to survey sites, conduct in-situ measurements, and identify/stockpile samples in advance of and concurrent with astronaut arrival, to optimize astronaut time on the lunar and Martian surface and maximize science return. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'SE-06 LM' : ExplorationObjective {
        doc /* Enable long-term, planet-wide research by delivering science instruments to multiple science-relevant orbits and surface locations at the Moon and Mars. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'SE-07 LM' : ExplorationObjective {
        doc /* Preserve and protect representative features of special interest, including lunar permanently shadowed regions and the radio quiet far side as well as Martian recurring slope lineae, to enable future high-priority science investigations. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'AS-01 LM' : ExplorationObjective {
        doc /* Characterize and monitor the contemporary environments of the lunar and Martian surfaces and orbits, including investigations of micrometeorite flux, atmospheric weather, space weather, space weathering, and dust, to plan, support, and monitor safety of crewed operations in these locations. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'AS-02 LM' : ExplorationObjective {
        doc /* Coordinate on-going and future science measurements from orbital and surface platforms to optimize human-led science campaigns on the Moon and Mars. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'AS-03 LM' : ExplorationObjective {
        doc /* Characterize accessible lunar and Martian resources, gather scientific research data, and analyze potential reserves to satisfy science and technology objectives and enable In-Situ Resource Utilization (ISRU) on successive missions. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'AS-04 LM' : ExplorationObjective {
        doc /* Conduct applied scientific investigations essential for the development of bioregenerative-based, ecological life support systems. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'AS-05 LM' : ExplorationObjective {
        doc /* Define crop plant species, including methods for their productive growth, capable of providing sustainable and nutritious food sources for lunar, Deep Space transit, and Mars habitation. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'AS-06 LM' : ExplorationObjective {
        doc /* Advance understanding of how physical systems and fundamental physical phenomena are affected by partial gravity, microgravity, and general environment of the Moon, Mars, and deep space transit. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'LI-01 L' : ExplorationObjective {
        doc /* Develop an incremental lunar power generation and distribution system that is evolvable to support continuous robotic/human operation and is capable of scaling to global power utilization and industrial power levels. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
    }
    requirement 'LI-02 L' : ExplorationObjective {
        doc /* Develop a lunar surface, orbital, and Moon-to-Earth communications architecture capable of scaling to support long term science, exploration, and industrial needs. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
    }
    requirement 'LI-03 L' : ExplorationObjective {
        doc /* Develop a lunar position, navigation and timing architecture capable of scaling to support long term science, exploration, and industrial needs. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
    }
    requirement 'LI-04 L' : ExplorationObjective {
        doc /* Demonstrate advanced manufacturing and autonomous construction capabilities in support of continuous human lunar presence and a robust lunar economy. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
    }
    requirement 'LI-05 L' : ExplorationObjective {
        doc /* Demonstrate precision landing capabilities in support of continuous human lunar presence and a robust lunar economy. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
    }
    requirement 'LI-06 L' : ExplorationObjective {
        doc /* Demonstrate local, regional, and global surface transportation and mobility capabilities in support of continuous human lunar presence and a robust lunar economy. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
    }
    requirement 'LI-07 L' : ExplorationObjective {
        doc /* Demonstrate industrial scale ISRU capabilities in support of continuous human lunar presence and a robust lunar economy. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
    }
    requirement 'LI-08 L' : ExplorationObjective {
        doc /* Demonstrate technologies supporting cislunar orbital/surface depots, construction and manufacturing maximizing the use of in-situ resources, and support systems needed for continuous human/robotic presence. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
    }
    requirement 'LI-09 L' : ExplorationObjective {
        doc /* Develop environmental monitoring, situational awareness, and early warning capabilities to support a resilient, continuous human/robotic lunar presence. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
    }
    requirement 'MI-01 M' : ExplorationObjective {
        doc /* Develop Mars surface power sufficient for an initial human Mars exploration campaign. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Mars");
    }
    requirement 'MI-02 M' : ExplorationObjective {
        doc /* Develop Mars surface, orbital, and Mars-to-Earth communications to support an initial human Mars exploration campaign. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Mars");
    }
    requirement 'MI-03 M' : ExplorationObjective {
        doc /* Develop Mars position, navigation and timing capabilities to support an initial human Mars exploration campaign. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Mars");
    }
    requirement 'MI-04 M' : ExplorationObjective {
        doc /* Demonstrate Mars ISRU capabilities to support an initial human Mars exploration campaign. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Mars");
    }
    requirement 'TH-01 L' : ExplorationObjective {
        doc /* Develop cislunar systems that crew can routinely operate to and from lunar orbit and the lunar surface for extended durations. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
    }
    requirement 'TH-02 L' : ExplorationObjective {
        doc /* Develop system(s) that can routinely deliver a range of elements to the lunar surface. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
    }
    requirement 'TH-03 L' : ExplorationObjective {
        doc /* Develop system(s) to allow crew to explore, operate, and live on the lunar surface and in lunar orbit with scalability to continuous presence; conducting scientific and industrial utilization as well as Mars analog activities. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
    }
    requirement 'TH-04 LM' : ExplorationObjective {
        doc /* Develop in-space and surface habitation system(s) for crew to live in deep space for extended durations, enabling future missions to Mars. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'TH-05 M' : ExplorationObjective {
        doc /* Develop transportation systems that crew can routinely operate between the Earth-Moon vicinity and Mars vicinity, including the Martian surface. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Mars");
    }
    requirement 'TH-06 M' : ExplorationObjective {
        doc /* Develop transportation systems that can deliver a range of elements to the Martian surface. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Mars");
    }
    requirement 'TH-07 M' : ExplorationObjective {
        doc /* Develop systems for crew to explore, operate, and live on the Martian surface to address key questions with respect to science and resources. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Mars");
    }
    requirement 'TH-08 LM' : ExplorationObjective {
        doc /* Develop systems that monitor and maintain crew health and performance throughout all mission phases, including during communication delays to Earth, and in an environment that does not allow emergency evacuation or terrestrial medical assistance. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'TH-09 L' : ExplorationObjective {
        doc /* Develop integrated human and robotic systems with inter-relationships that enable maximum science and exploration during lunar missions. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
    }
    requirement 'TH-10 M' : ExplorationObjective {
        doc /* Develop integrated human and robotic systems with inter-relationships that enable maximum science and exploration during Martian missions. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Mars");
    }
    requirement 'TH-11 L' : ExplorationObjective {
        doc /* Develop systems capable of returning a range of cargo mass from the lunar surface to Earth, including the capabilities necessary to meet scientific and utilization objectives. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
    }
    requirement 'TH-12 M' : ExplorationObjective {
        doc /* Develop systems capable of returning a range of cargo mass from the Martian surface to Earth, including the capabilities necessary to meet scientific and utilization objectives. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Mars");
    }
    requirement 'OP-01 L' : ExplorationObjective {
        doc /* Conduct human research and technology demonstrations on the surface of Earth, low-Earth orbit platforms, cislunar platforms, and on the surface of the moon, to evaluate the effects of extended mission durations on the performance of crew and systems, reduce risk, and shorten the timeframe for system testing and readiness prior to the initial human Mars exploration campaign. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
    }
    requirement 'OP-02 LM' : ExplorationObjective {
        doc /* Optimize operations, training and interaction between the team on Earth, crew members on orbit, and a Martian surface team considering communication delays, autonomy level, and time required for an early return to the Earth. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'OP-03 LM' : ExplorationObjective {
        doc /* Characterize accessible resources, gather scientific research data, and analyze potential reserves to satisfy science and technology objectives and enable use of resources on successive missions. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'OP-04 LM' : ExplorationObjective {
        doc /* Establish command and control processes, common interfaces, and ground systems that will support expanding human missions at the Moon and Mars. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'OP-05 LM' : ExplorationObjective {
        doc /* Operate surface mobility systems, e.g., extra-vehicular activity (EVA) suits, tools and vehicles. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'OP-06 L' : ExplorationObjective {
        doc /* Evaluate, understand, and mitigate the impacts on crew health and performance of a long deep space orbital mission, followed by partial gravity surface operations on the Moon. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
    }
    requirement 'OP-07 LM' : ExplorationObjective {
        doc /* Validate readiness of systems and operations to support crew health and performance for the initial human Mars exploration campaign. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'OP-08 LM' : ExplorationObjective {
        doc /* Demonstrate the capability to find, service, upgrade, or utilize instruments and equipment from robotic landers or previous human missions on the surface of the Moon and Mars. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'OP-09 LM' : ExplorationObjective {
        doc /* Demonstrate the capability of integrated robotic systems to support and maximize the useful work performed by crewmembers on the surface, and in orbit. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'OP-10 LM' : ExplorationObjective {
        doc /* Demonstrate the capability to operate robotic systems that are used to support crew members on the lunar or Martian surface, autonomously or remotely from the Earth or from orbiting platforms. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'OP-11 LM' : ExplorationObjective {
        doc /* Demonstrate the capability to use commodities produced from planetary surface or in-space resources to reduce the mass required to be transported from Earth. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement 'OP-12 LM' : ExplorationObjective {
        doc /* Establish procedures and systems that will minimize the disturbance to the local environment, maximize the resources available to future explorers, and allow for reuse/recycling of material transported from Earth (and from the lunar surface in the case of Mars) to be used during exploration. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }

    // PhaseObjective (8)
    requirement 'MBO-1A' : PhaseObjective {
        attribute :>> title = "Establish Reliable Access to the Moon";
        attribute :>> source = "Vol 02 Phase Objectives";
        attribute :>> label = "Objective 1-A";
    }
    requirement 'MBO-1B' : PhaseObjective {
        attribute :>> title = "Acquire Ground Truth Data";
        attribute :>> source = "Vol 02 Phase Objectives";
        attribute :>> label = "Objective 1-B";
    }
    requirement 'MBO-1C' : PhaseObjective {
        attribute :>> title = "Demonstrate Moon Base–Enabling Technologies";
        attribute :>> source = "Vol 02 Phase Objectives";
        attribute :>> label = "Objective 1-C";
    }
    requirement 'MBO-1D' : PhaseObjective {
        attribute :>> title = "Establish Initial Command and Control";
        attribute :>> source = "Vol 02 Phase Objectives";
        attribute :>> label = "Objective 1-D";
    }
    requirement 'MBO-2A' : PhaseObjective {
        attribute :>> title = "Establish Robust Access to the Moon";
        attribute :>> source = "Vol 02 Phase Objectives";
        attribute :>> label = "Objective 2-A";
    }
    requirement 'MBO-2B' : PhaseObjective {
        attribute :>> title = "Establish Initial Infrastructure";
        attribute :>> source = "Vol 02 Phase Objectives";
        attribute :>> label = "Objective 2-B";
    }
    requirement 'MBO-2C' : PhaseObjective {
        attribute :>> title = "Establish Initial Crewed Systems (Habitation & Logistics)";
        attribute :>> source = "Vol 02 Phase Objectives";
        attribute :>> label = "Objective 2-C";
    }
    requirement 'MBO-2D' : PhaseObjective {
        attribute :>> title = "Establish Integrated Command and Control";
        attribute :>> source = "Vol 02 Phase Objectives";
        attribute :>> label = "Objective 2-D";
    }

    // SuccessCriterion (8)
    requirement 'MBO-1A-SC' : SuccessCriterion {
        doc /* The Moon Base Program will demonstrate the ability of at least three dissimilar vendors to launch and land payloads on the lunar surface, with each vendor landing at least twice.Crewed missions will validate lander performance, EVA safety, and initial human interaction with surface systems, providing high‑fidelity confirmation of reliable access and operational readiness. */
        attribute :>> title = "Success criteria for Objective 1-A";
        attribute :>> source = "Vol 02 Phase Objectives";
    }
    requirement 'MBO-1B-SC' : SuccessCriterion {
        doc /* The Moon Base Program will collect data to address priority data gaps about the lunar thermal environment, lighting environment, and regolith and geotechnical properties, and conduct reconnaissance at sites of interest.
Crewed missions will collect and return geological samples. */
        attribute :>> title = "Success criteria for Objective 1-B";
        attribute :>> source = "Vol 02 Phase Objectives";
    }
    requirement 'MBO-1C-SC' : SuccessCriterion {
        doc /* The Moon Base Program will deploy and operate at least two mid-scale mobility systems, including human-in-the-loop operation during crewed missions.
The Moon Base Program will deploy and operate at least two power systems of more than 1 kW generation, supporting survive-the-night power for utilization/system hibernation of longer than 120 hours. */
        attribute :>> title = "Success criteria for Objective 1-C";
        attribute :>> source = "Vol 02 Phase Objectives";
    }
    requirement 'MBO-1D-SC' : SuccessCriterion {
        doc /* The Moon Base Program will establish operational command and control processes, systems, and facilities for individual and localized surface systems, including crew-compatible interfaces and procedures. */
        attribute :>> title = "Success criteria for Objective 1-D";
        attribute :>> source = "Vol 02 Phase Objectives";
    }
    requirement 'MBO-2A-SC' : SuccessCriterion {
        doc /* The Moon Base Program will demonstrate the ability of at least three dissimilar vendors to provide multi-ton cargo deliveries, including offloading, on a regular basis.
The Moon Base Program will demonstrate the ability to conduct longer-duration human missions (i.e., for weeks at a time). */
        attribute :>> title = "Success criteria for Objective 2-A";
        attribute :>> source = "Vol 02 Phase Objectives";
    }
    requirement 'MBO-2B-SC' : SuccessCriterion {
        doc /* The Moon Base Program will enable the operation and management of power microgrids and interconnectivity. This includes establishing power generation, storage, and distribution nodes in at least three sites, offering a minimum of 3–5 kW of sustained power, including shadow periods of 120 to 354 hours.
The Moon Base Program will enable routine relay/end-to-end communications that support flight‑critical crew operations in non–direct-with-Earth regions. */
        attribute :>> title = "Success criteria for Objective 2-B";
        attribute :>> source = "Vol 02 Phase Objectives";
    }
    requirement 'MBO-2C-SC' : SuccessCriterion {
        doc /* The Moon Base Program will deploy and operate sufficient pressurized volume and system capabilities to support 4 crew on the lunar surface.
The Moon Base Program will deploy systems to enable crewed mobility supporting ranges of greater than 10 km per stored energy charge.
The Moon Base Program will deliver and sustain 2-ton palletized logistics and at least two cargo mobility systems in support of crewed missions. */
        attribute :>> title = "Success criteria for Objective 2-C";
        attribute :>> source = "Vol 02 Phase Objectives";
    }
    requirement 'MBO-2D-SC' : SuccessCriterion {
        doc /* Demonstrate sustainable, interdependent command and control of human-robotic and robotic-robotic activities to sustain Moon Base operations during both crewed and uncrewed periods. */
        attribute :>> title = "Success criteria for Objective 2-D";
        attribute :>> source = "Vol 02 Phase Objectives";
    }

    // DomainKPP (14)
    requirement 'KPP-01' : DomainKPP {
        doc /* Key Performance Parameter: Reliable access to the lunar surface with 1-ton+ class landers */
        attribute :>> title = "Reliable access to the lunar surface with 1-ton+ class landers";
        attribute :>> source = "Vol 02 Operational Vision";
    }
    requirement 'KPP-02' : DomainKPP {
        doc /* Key Performance Parameter: Routine deliveries of more than 5 tons */
        attribute :>> title = "Routine deliveries of more than 5 tons";
        attribute :>> source = "Vol 02 Operational Vision";
    }
    requirement 'KPP-03' : DomainKPP {
        doc /* Key Performance Parameter: Up to 150 Mbps off-surface capacity, demonstrate 1 surface terminal serving 3 users */
        attribute :>> title = "Up to 150 Mbps off-surface capacity, demonstrate 1 surface terminal serving 3 users";
        attribute :>> source = "Vol 02 Operational Vision";
    }
    requirement 'KPP-04' : DomainKPP {
        doc /* Key Performance Parameter: Up to 550 Mbps off-surface capacity, with 3 surface terminals serving 5+ users each */
        attribute :>> title = "Up to 550 Mbps off-surface capacity, with 3 surface terminals serving 5+ users each";
        attribute :>> source = "Vol 02 Operational Vision";
    }
    requirement 'KPP-05' : DomainKPP {
        doc /* Key Performance Parameters: Deploy and operate at least two power systems of more than 1 kW generation, supporting survive-the-night power for utilization/system hibernation of longer than 120 hours */
        attribute :>> title = "Deploy and operate at least two power systems of more than 1 kW generation, supporting survive-the-night power for utilization/system hibernation of longer than 120 hours";
        attribute :>> source = "Vol 02 Operational Vision";
    }
    requirement 'KPP-06' : DomainKPP {
        doc /* Key Performance Parameter: Power generation, storage, and distribution providing at least 3–5 kW across at least 3 locations, and at least 10 kW available at central region */
        attribute :>> title = "Power generation, storage, and distribution providing at least 3–5 kW across at least 3 locations, and at least 10 kW available at central region";
        attribute :>> source = "Vol 02 Operational Vision";
    }
    requirement 'KPP-07' : DomainKPP {
        doc /* Key Performance Parameter: Initial crewed mobility */
        attribute :>> title = "Initial crewed mobility";
        attribute :>> source = "Vol 02 Operational Vision";
    }
    requirement 'KPP-08' : DomainKPP {
        doc /* Key Performance Parameter: Self load, unload, and relocate 2 tons of cargo; make a single 10+ km trip; manage slope of 10–15 degrees */
        attribute :>> title = "Self load, unload, and relocate 2 tons of cargo; make a single 10+ km trip; manage slope of 10–15 degrees";
        attribute :>> source = "Vol 02 Operational Vision";
    }
    requirement 'KPP-09' : DomainKPP {
        doc /* Key Performance Parameter: Self load, unload, and relocate 5 tons of cargo; make multiple 10+ km trips; manage slope of 15–20 degrees */
        attribute :>> title = "Self load, unload, and relocate 5 tons of cargo; make multiple 10+ km trips; manage slope of 15–20 degrees";
        attribute :>> source = "Vol 02 Operational Vision";
    }
    requirement 'KPP-10' : DomainKPP {
        doc /* Key Performance Parameter: Artemis-delivered logistics */
        attribute :>> title = "Artemis-delivered logistics";
        attribute :>> source = "Vol 02 Operational Vision";
    }
    requirement 'KPP-11' : DomainKPP {
        doc /* Key Performance Parameter: 2-ton logistics pallets */
        attribute :>> title = "2-ton logistics pallets";
        attribute :>> source = "Vol 02 Operational Vision";
    }
    requirement 'KPP-12' : DomainKPP {
        doc /* Key Performance Parameter: 4–5-ton mated carriers */
        attribute :>> title = "4–5-ton mated carriers";
        attribute :>> source = "Vol 02 Operational Vision";
    }
    requirement 'KPP-13' : DomainKPP {
        doc /* Key Performance Parameter: Habitation aboard Artemis elements */
        attribute :>> title = "Habitation aboard Artemis elements";
        attribute :>> source = "Vol 02 Operational Vision";
    }
    requirement 'KPP-14' : DomainKPP {
        doc /* Key Performance Parameter: Habitable volume for 4 crew members [specific volume TBR] */
        attribute :>> title = "Habitable volume for 4 crew members [specific volume TBR]";
        attribute :>> source = "Vol 02 Operational Vision";
    }

}
