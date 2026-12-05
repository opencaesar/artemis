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

    // ExplorationNeed (1)
    requirement <'NEED'> 'Human exploration from the Moon to Mars and beyond' : ExplorationNeed {
        doc /* Human exploration of the Moon, Mars, and beyond.

NASA's human exploration architecture is the agency's roadmap for achieving national space policy and comprises crewed exploration of and enabling development efforts for deep space destinations like the Moon, Mars, and beyond. */
        attribute :>> source = "Vol 00 Introduction";
        frame StakeholderExpectations::'PILLAR-SCI';
        frame StakeholderExpectations::'PILLAR-ECON';
        frame StakeholderExpectations::'PILLAR-INSP';
    }

    // ValuePillar (3)
    concern <'PILLAR-SCI'> 'Science' : ValuePillar {
        doc /* Value of human exploration rooted in science. */
        attribute :>> source = "Vol 00 Three Pillars of Exploration";
    }
    concern <'PILLAR-ECON'> 'Economic Potential' : ValuePillar {
        doc /* Value of human exploration rooted in economic potential. */
        attribute :>> source = "Vol 00 Three Pillars of Exploration";
    }
    concern <'PILLAR-INSP'> 'Inspiration' : ValuePillar {
        doc /* Value of human exploration rooted in inspiration. */
        attribute :>> source = "Vol 00 Three Pillars of Exploration";
    }

    // ArchStakeholder (8)
    part <'SH-HSMD'> 'Human Spaceflight Mission Directorate' : ArchStakeholder {
        doc /* Develops the human exploration architecture. */
        attribute :>> source = "Vol 00 Scope";
    }
    part <'SH-NASA'> 'NASA organizations and technical authorities' : ArchStakeholder {
        doc /* NASA mission directorates, centers, and technical authorities.

Contribute inputs to the architecture. */
        attribute :>> source = "Vol 00 Purpose";
    }
    part <'SH-PROG'> 'Implementing programs and projects' : ArchStakeholder {
        doc /* NASA programs/projects implementing elements. */
        attribute :>> source = "Vol 00 Executive Summary";
    }
    part <'SH-IND'> 'Commercial industry' : ArchStakeholder {
        doc /* Commercial partners and providers. */
        attribute :>> source = "Vol 00 Executive Summary";
    }
    part <'SH-INTL'> 'International partners' : ArchStakeholder {
        doc /* International space agencies and partners. */
        attribute :>> source = "Vol 00 Executive Summary";
    }
    part <'SH-USG'> 'Other U.S. government organizations' : ArchStakeholder {
        doc /* Interagency stakeholders. */
        attribute :>> source = "Vol 00 Executive Summary";
    }
    part <'SH-ACAD'> 'Academia' : ArchStakeholder {
        doc /* Academic contributors and investigators. */
        attribute :>> source = "Vol 00 Purpose";
    }
    part <'SH-CREW'> 'Crew' : ArchStakeholder {
        doc /* Astronauts executing missions. */
        attribute :>> source = "Vol 00 Recurring Tenets (RT-3, RT-4)";
    }

    // RecurringTenet (9)
    concern <'RT-1'> 'International Collaboration' : RecurringTenet {
        doc /* Partner with international community to achieve common goals and objectives. */
        attribute :>> source = "Vol 00 Recurring Tenets";
        stakeholder <'SH-INTL'> 'International partners' : ArchStakeholder :> StakeholderExpectations::'SH-INTL' { @ModelerAsserted; }
    }
    concern <'RT-2'> 'Industry Collaboration' : RecurringTenet {
        doc /* Partner with U.S. industry to achieve common goals and objectives. */
        attribute :>> source = "Vol 00 Recurring Tenets";
        stakeholder <'SH-IND'> 'Commercial industry' : ArchStakeholder :> StakeholderExpectations::'SH-IND' { @ModelerAsserted; }
    }
    concern <'RT-3'> 'Crew Return' : RecurringTenet {
        doc /* Return crews safely to Earth while mitigating adverse impacts to crew health. */
        attribute :>> source = "Vol 00 Recurring Tenets";
        stakeholder <'SH-CREW'> 'Crew' : ArchStakeholder :> StakeholderExpectations::'SH-CREW' { @ModelerAsserted; }
    }
    concern <'RT-4'> 'Crew Time' : RecurringTenet {
        doc /* Maximize crew time available for science and engineering activities within planned mission durations. */
        attribute :>> source = "Vol 00 Recurring Tenets";
        stakeholder <'SH-CREW'> 'Crew' : ArchStakeholder :> StakeholderExpectations::'SH-CREW' { @ModelerAsserted; }
        stakeholder <'SH-ACAD'> 'Academia' : ArchStakeholder :> StakeholderExpectations::'SH-ACAD' { @ModelerAsserted; }
    }
    concern <'RT-5'> 'Maintainability' : RecurringTenet {
        doc /* When practical, design systems for maintainability, reuse, and/or recycling to support the long-term sustainability of operations and increase Earth independence. */
        attribute :>> source = "Vol 00 Recurring Tenets";
        stakeholder <'SH-PROG'> 'Implementing programs and projects' : ArchStakeholder :> StakeholderExpectations::'SH-PROG' { @ModelerAsserted; }
    }
    concern <'RT-6'> 'Responsible Use' : RecurringTenet {
        doc /* Conduct all activities for the exploration and use of outer space for peaceful purposes consistent with international obligations, and principles for responsible behavior in space. */
        attribute :>> source = "Vol 00 Recurring Tenets";
        stakeholder <'SH-USG'> 'Other U.S. government organizations' : ArchStakeholder :> StakeholderExpectations::'SH-USG' { @ModelerAsserted; }
        stakeholder <'SH-INTL'> 'International partners' : ArchStakeholder :> StakeholderExpectations::'SH-INTL' { @ModelerAsserted; }
    }
    concern <'RT-7'> 'Interoperability' : RecurringTenet {
        doc /* Enable interoperability and commonality (technical, operations and process standards) among systems, elements, and crews throughout the campaign. */
        attribute :>> source = "Vol 00 Recurring Tenets";
        stakeholder <'SH-PROG'> 'Implementing programs and projects' : ArchStakeholder :> StakeholderExpectations::'SH-PROG' { @ModelerAsserted; }
        stakeholder <'SH-INTL'> 'International partners' : ArchStakeholder :> StakeholderExpectations::'SH-INTL' { @ModelerAsserted; }
        stakeholder <'SH-IND'> 'Commercial industry' : ArchStakeholder :> StakeholderExpectations::'SH-IND' { @ModelerAsserted; }
    }
    concern <'RT-8'> 'Leverage Low-Earth Orbit' : RecurringTenet {
        doc /* Leverage infrastructure in low-Earth orbit to support deep space human exploration activities. */
        attribute :>> source = "Vol 00 Recurring Tenets";
        stakeholder <'SH-PROG'> 'Implementing programs and projects' : ArchStakeholder :> StakeholderExpectations::'SH-PROG' { @ModelerAsserted; }
    }
    concern <'RT-9'> 'Commerce and Space Development' : RecurringTenet {
        doc /* Foster the expansion of the economic sphere beyond Earth orbit to
support U.S. industry and innovation. */
        attribute :>> source = "Vol 00 Recurring Tenets";
        stakeholder <'SH-IND'> 'Commercial industry' : ArchStakeholder :> StakeholderExpectations::'SH-IND' { @ModelerAsserted; }
        stakeholder <'SH-USG'> 'Other U.S. government organizations' : ArchStakeholder :> StakeholderExpectations::'SH-USG' { @ModelerAsserted; }
    }

    // ObjectiveGoal (10)
    requirement <'LPS'> 'Lunar and Planetary Science' : ObjectiveGoal {
        doc /* Address high priority planetary science questions that are best accomplished by on-site human explorers on and around the Moon and Mars, aided by surface and orbiting robotic systems. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> category = "Science";
    }
    requirement <'HS'> 'Heliophysics Science' : ObjectiveGoal {
        doc /* Address high priority heliophysics science and space weather questions that are best accomplished using a combination of human explorers and robotic systems at the Moon, at Mars, and in deep space. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> category = "Science";
    }
    requirement <'HBS'> 'Human and Biological Science' : ObjectiveGoal {
        doc /* Advance understanding of how biology responds to the environments of the Moon, Mars, and deep space to advance fundamental knowledge, support safe, productive human space missions and reduce risks for future exploration */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> category = "Science";
    }
    requirement <'PPS'> 'Physics and Physical Science' : ObjectiveGoal {
        doc /* Address high priority physics and physical science questions that are best accomplished by using unique attributes of the lunar environment. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> category = "Science";
    }
    requirement <'SE'> 'Science-Enabling' : ObjectiveGoal {
        doc /* Develop integrated human and robotic methods and advanced techniques that enable high-priority scientific questions to be addressed around and on the Moon and Mars. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> category = "Science";
    }
    requirement <'AS'> 'Applied Science' : ObjectiveGoal {
        doc /* Conduct science on the Moon, in cislunar space, and around and on Mars using integrated human and robotic methods and advanced techniques, to inform design and development of exploration systems and enable safe operations. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> category = "Science";
    }
    requirement <'LI'> 'Lunar Infrastructure' : ObjectiveGoal {
        doc /* Create an interoperable global lunar utilization infrastructure where U.S. industry and international partners can maintain continuous robotic and human presence on the lunar surface for a robust lunar economy without NASA as the sole user, while accomplishing science objectives and testing for Mars. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> category = "Infrastructure";
    }
    requirement <'MI'> 'Mars Infrastructure' : ObjectiveGoal {
        doc /* Create essential infrastructure to support initial human Mars exploration campaign. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> category = "Infrastructure";
    }
    requirement <'TH'> 'Transportation and Habitation' : ObjectiveGoal {
        doc /* Develop and demonstrate an integrated system of systems to conduct a campaign of human exploration missions to the Moon and Mars, while living and working on the lunar and Martian surface, with safe return to Earth. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> category = "Transportation";
    }
    requirement <'OP'> 'Operations' : ObjectiveGoal {
        doc /* Conduct human missions on the surface and around the Moon followed by missions to Mars. Using a gradual build-up approach, these missions will demonstrate technologies and operations to live and work on a planetary surface other than Earth, with a safe return to Earth at the completion of the missions. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> category = "Operations";
    }

    // ExplorationObjective (63)
    requirement <'LPS-01 LM'> 'LPS-01 LM' : ExplorationObjective {
        doc /* Uncover the record of solar system origin and early history, by determining how and when planetary bodies formed and differentiated, characterizing the impact chronology of the inner solar system as recorded on the Moon and Mars, and characterize how impact rates in the inner solar system have changed over time as recorded on the Moon and Mars. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-001 L' { @Supports; }
    }
    requirement <'LPS-02 LM'> 'LPS-02 LM' : ExplorationObjective {
        doc /* Advance understanding of the geologic processes that affect planetary bodies by determining the interior structures, characterizing the magmatic histories, characterizing ancient, modern, and evolution of atmospheres/exospheres, and investigating how active processes modify the surfaces of the Moon and Mars. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement <'LPS-03 LM'> 'LPS-03 LM' : ExplorationObjective {
        doc /* Reveal inner solar system volatile origin and delivery processes by determining the age, origin, distribution, abundance, composition, transport, and sequestration of lunar and Martian volatiles. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-013 L' { @Supports; }
    }
    requirement <'LPS-04 LM'> 'LPS-04 LM' : ExplorationObjective {
        doc /* Advance understanding of the origin of life in the solar system by identifying where and when potentially habitable environments exist(ed), what processes led to their formation, how planetary environments and habitable conditions have co-evolved over time, and whether there is evidence of past or present life in the solar system beyond Earth */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-059 M' { @Enables; }
        frame Gaps::'DN-060 M' { @Enables; }
    }
    requirement <'HS-01 LM'> 'HS-01 LM' : ExplorationObjective {
        doc /* Improve understanding of space weather phenomena to enable enhanced observation and prediction of the dynamic environment from space to the surface at the Moon and Mars. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-012 L' { @Supports; }
    }
    requirement <'HS-02 LM'> 'HS-02 LM' : ExplorationObjective {
        doc /* Determine the history of the Sun and solar system as recorded in the lunar and Martian regolith. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement <'HS-03 LM'> 'HS-03 LM' : ExplorationObjective {
        doc /* Investigate and characterize fundamental plasma processes, including dust-plasma interactions, using the cislunar, near-Mars, and surface environments as laboratories. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-011 L' { @Supports; }
    }
    requirement <'HS-04 LM'> 'HS-04 LM' : ExplorationObjective {
        doc /* Improve understanding of magnetotail and pristine solar wind dynamics in the vicinity of the Moon and around Mars. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement <'HBS-01 LM'> 'HBS-01 LM' : ExplorationObjective {
        doc /* Understand the effects of short- and long-duration exposure to the environments of the Moon, Mars, and deep space on biological systems and health, using humans, model organisms, systems of human physiology, and plants. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-038 LM' { @Enables; }
        frame Gaps::'DN-055 M' { @Enables; }
        frame Gaps::'DN-056 M' { @Enables; }
        frame Gaps::'DN-057 M' { @Enables; }
    }
    requirement <'HBS-02 LM'> 'HBS-02 LM' : ExplorationObjective {
        doc /* Evaluate and validate progressively Earth-independent crew health & performance systems and operations with mission durations representative of Mars-class missions. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-038 LM' { @Enables; }
        frame Gaps::'DN-055 M' { @Enables; }
        frame Gaps::'DN-057 M' { @Enables; }
    }
    requirement <'HBS-03 LM'> 'HBS-03 LM' : ExplorationObjective {
        doc /* Characterize and evaluate how the interaction of exploration systems and the deep space environment affect human health, performance, and space human factors to inform future exploration-class missions. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-038 LM' { @Enables; }
        frame Gaps::'DN-057 M' { @Enables; }
    }
    requirement <'PPS-01 L'> 'PPS-01 L' : ExplorationObjective {
        doc /* Conduct astrophysics and fundamental physics investigations of space and time from the radio quiet environment of the lunar far side. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
    }
    requirement <'PPS-02 LM'> 'PPS-02 LM' : ExplorationObjective {
        doc /* Advance understanding of physical systems and fundamental physics by utilizing the unique environments of the Moon, Mars, and deep space. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement <'SE-01 LM'> 'SE-01 LM' : ExplorationObjective {
        doc /* Provide in-depth, mission-specific science training for astronauts to enable crew to perform high-priority or transformational science on the surface of the Moon, and Mars, and in deep space. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-057 M' { @Supports; }
    }
    requirement <'SE-02 LM'> 'SE-02 LM' : ExplorationObjective {
        doc /* Enable Earth-based scientists to remotely support astronaut surface and deep space activities using advanced techniques and tools. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-057 M' { @Supports; }
    }
    requirement <'SE-03 LM'> 'SE-03 LM' : ExplorationObjective {
        doc /* Develop the capability to retrieve core samples of frozen volatiles from permanently shadowed regions on the Moon and volatile-bearing sites on Mars and to deliver them in pristine states to modern curation facilities on
Earth. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement <'SE-04 LM'> 'SE-04 LM' : ExplorationObjective {
        doc /* Return representative samples from multiple locations across the surface of the Moon and Mars, with sample mass commensurate with mission-specific science priorities. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement <'SE-05 LM'> 'SE-05 LM' : ExplorationObjective {
        doc /* Use robotic techniques to survey sites, conduct in-situ measurements, and identify/stockpile samples in advance of and concurrent with astronaut arrival, to optimize astronaut time on the lunar and Martian surface and maximize science return. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-001 L' { @Enables; }
        frame Gaps::'DN-002 L' { @Enables; }
        frame Gaps::'DN-003 L' { @Enables; }
        frame Gaps::'DN-004 L' { @Enables; }
        frame Gaps::'DN-005 L' { @Enables; }
        frame Gaps::'DN-014 L' { @Enables; }
        frame Gaps::'DN-031 L' { @Enables; }
        frame Gaps::'DN-040 L' { @Supports; }
    }
    requirement <'SE-06 LM'> 'SE-06 LM' : ExplorationObjective {
        doc /* Enable long-term, planet-wide research by delivering science instruments to multiple science-relevant orbits and surface locations at the Moon and Mars. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-055 M' { @Supports; }
        frame Gaps::'DN-057 M' { @Supports; }
    }
    requirement <'SE-07 LM'> 'SE-07 LM' : ExplorationObjective {
        doc /* Preserve and protect representative features of special interest, including lunar permanently shadowed regions and the radio quiet far side as well as Martian recurring slope lineae, to enable future high-priority science investigations. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-017 L' { @Supports; }
        frame Gaps::'DN-018 L' { @Supports; }
        frame Gaps::'DN-024 M' { @Supports; }
        frame Gaps::'DN-025 M' { @Supports; }
        frame Gaps::'DN-059 M' { @Enables; }
        frame Gaps::'DN-060 M' { @Enables; }
    }
    requirement <'AS-01 LM'> 'AS-01 LM' : ExplorationObjective {
        doc /* Characterize and monitor the contemporary environments of the lunar and Martian surfaces and orbits, including investigations of micrometeorite flux, atmospheric weather, space weather, space weathering, and dust, to plan, support, and monitor safety of crewed operations in these locations. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-003 L' { @Supports; }
        frame Gaps::'DN-008 L' { @Enables; }
        frame Gaps::'DN-009 L' { @Enables; }
        frame Gaps::'DN-010 L' { @Enables; }
        frame Gaps::'DN-011 L' { @Enables; }
        frame Gaps::'DN-012 L' { @Enables; }
        frame Gaps::'DN-013 L' { @Enables; }
        frame Gaps::'DN-015 L' { @Enables; }
        frame Gaps::'DN-016 L' { @Enables; }
        frame Gaps::'DN-019 L' { @Enables; }
        frame Gaps::'DN-026 L' { @Enables; }
        frame Gaps::'DN-027 L' { @Supports; }
        frame Gaps::'DN-028 L' { @Supports; }
        frame Gaps::'DN-029 L' { @Enables; }
        frame Gaps::'DN-030 L' { @Enables; }
        frame Gaps::'DN-032 L' { @Enables; }
        frame Gaps::'DN-034 L' { @Enables; }
        frame Gaps::'DN-035 L' { @Enables; }
        frame Gaps::'DN-044 M' { @Enables; }
        frame Gaps::'DN-045 M' { @Enables; }
        frame Gaps::'DN-046 M' { @Enables; }
        frame Gaps::'DN-047 M' { @Enables; }
        frame Gaps::'DN-048 M' { @Enables; }
        frame Gaps::'DN-049 M' { @Enables; }
        frame Gaps::'DN-058 M' { @Enables; }
    }
    requirement <'AS-02 LM'> 'AS-02 LM' : ExplorationObjective {
        doc /* Coordinate on-going and future science measurements from orbital and surface platforms to optimize human-led science campaigns on the Moon and Mars. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-057 M' { @Supports; }
    }
    requirement <'AS-03 LM'> 'AS-03 LM' : ExplorationObjective {
        doc /* Characterize accessible lunar and Martian resources, gather scientific research data, and analyze potential reserves to satisfy science and technology objectives and enable In-Situ Resource Utilization (ISRU) on successive missions. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-006 L' { @Enables; }
        frame Gaps::'DN-007 L' { @Enables; }
        frame Gaps::'DN-021 M' { @Supports; }
        frame Gaps::'DN-055 M' { @Supports; }
    }
    requirement <'AS-04 LM'> 'AS-04 LM' : ExplorationObjective {
        doc /* Conduct applied scientific investigations essential for the development of bioregenerative-based, ecological life support systems. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-055 M' { @Supports; }
        frame Gaps::'DN-056 M' { @Supports; }
    }
    requirement <'AS-05 LM'> 'AS-05 LM' : ExplorationObjective {
        doc /* Define crop plant species, including methods for their productive growth, capable of providing sustainable and nutritious food sources for lunar, Deep Space transit, and Mars habitation. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-055 M' { @Supports; }
        frame Gaps::'DN-056 M' { @Enables; }
    }
    requirement <'AS-06 LM'> 'AS-06 LM' : ExplorationObjective {
        doc /* Advance understanding of how physical systems and fundamental physical phenomena are affected by partial gravity, microgravity, and general environment of the Moon, Mars, and deep space transit. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement <'LI-01 L'> 'LI-01 L' : ExplorationObjective {
        doc /* Develop an incremental lunar power generation and distribution system that is evolvable to support continuous robotic/human operation and is capable of scaling to global power utilization and industrial power levels. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
        frame Gaps::'DN-029 L' { @Supports; }
        frame Gaps::'DN-031 L' { @Supports; }
        frame Gaps::'DN-040 L' { @Supports; }
    }
    requirement <'LI-02 L'> 'LI-02 L' : ExplorationObjective {
        doc /* Develop a lunar surface, orbital, and Moon-to-Earth communications architecture capable of scaling to support long term science, exploration, and industrial needs. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
        frame Gaps::'DN-034 L' { @Enables; }
        frame Gaps::'DN-040 L' { @Supports; }
        frame Gaps::'DN-042 L' { @Supports; }
    }
    requirement <'LI-03 L'> 'LI-03 L' : ExplorationObjective {
        doc /* Develop a lunar position, navigation and timing architecture capable of scaling to support long term science, exploration, and industrial needs. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
        frame Gaps::'DN-001 L' { @Supports; }
        frame Gaps::'DN-002 L' { @Supports; }
        frame Gaps::'DN-040 L' { @Supports; }
        frame Gaps::'DN-042 L' { @Enables; }
    }
    requirement <'LI-04 L'> 'LI-04 L' : ExplorationObjective {
        doc /* Demonstrate advanced manufacturing and autonomous construction capabilities in support of continuous human lunar presence and a robust lunar economy. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
        frame Gaps::'DN-039 L' { @Supports; }
        frame Gaps::'DN-040 L' { @Supports; }
    }
    requirement <'LI-05 L'> 'LI-05 L' : ExplorationObjective {
        doc /* Demonstrate precision landing capabilities in support of continuous human lunar presence and a robust lunar economy. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
        frame Gaps::'DN-017 L' { @Supports; }
        frame Gaps::'DN-018 L' { @Supports; }
        frame Gaps::'DN-040 L' { @Supports; }
    }
    requirement <'LI-06 L'> 'LI-06 L' : ExplorationObjective {
        doc /* Demonstrate local, regional, and global surface transportation and mobility capabilities in support of continuous human lunar presence and a robust lunar economy. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
        frame Gaps::'DN-014 L' { @Supports; }
        frame Gaps::'DN-039 L' { @Supports; }
    }
    requirement <'LI-07 L'> 'LI-07 L' : ExplorationObjective {
        doc /* Demonstrate industrial scale ISRU capabilities in support of continuous human lunar presence and a robust lunar economy. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
        frame Gaps::'DN-006 L' { @Supports; }
        frame Gaps::'DN-007 L' { @Supports; }
        frame Gaps::'DN-008 L' { @Supports; }
        frame Gaps::'DN-009 L' { @Supports; }
        frame Gaps::'DN-010 L' { @Supports; }
        frame Gaps::'DN-032 L' { @Supports; }
        frame Gaps::'DN-039 L' { @Supports; }
    }
    requirement <'LI-08 L'> 'LI-08 L' : ExplorationObjective {
        doc /* Demonstrate technologies supporting cislunar orbital/surface depots, construction and manufacturing maximizing the use of in-situ resources, and support systems needed for continuous human/robotic presence. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
        frame Gaps::'DN-008 L' { @Supports; }
        frame Gaps::'DN-009 L' { @Supports; }
        frame Gaps::'DN-010 L' { @Supports; }
        frame Gaps::'DN-032 L' { @Supports; }
        frame Gaps::'DN-039 L' { @Supports; }
    }
    requirement <'LI-09 L'> 'LI-09 L' : ExplorationObjective {
        doc /* Develop environmental monitoring, situational awareness, and early warning capabilities to support a resilient, continuous human/robotic lunar presence. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
        frame Gaps::'DN-012 L' { @Enables; }
        frame Gaps::'DN-015 L' { @Supports; }
        frame Gaps::'DN-016 L' { @Enables; }
    }
    requirement <'MI-01 M'> 'MI-01 M' : ExplorationObjective {
        doc /* Develop Mars surface power sufficient for an initial human Mars exploration campaign. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Mars");
        frame Gaps::'DN-050 M' { @Enables; }
        frame Gaps::'DN-052 M' { @Enables; }
    }
    requirement <'MI-02 M'> 'MI-02 M' : ExplorationObjective {
        doc /* Develop Mars surface, orbital, and Mars-to-Earth communications to support an initial human Mars exploration campaign. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Mars");
        frame Gaps::'DN-054 M' { @Enables; }
    }
    requirement <'MI-03 M'> 'MI-03 M' : ExplorationObjective {
        doc /* Develop Mars position, navigation and timing capabilities to support an initial human Mars exploration campaign. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Mars");
        frame Gaps::'DN-053 M' { @Enables; }
    }
    requirement <'MI-04 M'> 'MI-04 M' : ExplorationObjective {
        doc /* Demonstrate Mars ISRU capabilities to support an initial human Mars exploration campaign. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Mars");
        frame Gaps::'DN-020 M' { @Supports; }
        frame Gaps::'DN-021 M' { @Supports; }
        frame Gaps::'DN-051 M' { @Enables; }
    }
    requirement <'TH-01 L'> 'TH-01 L' : ExplorationObjective {
        doc /* Develop cislunar systems that crew can routinely operate to and from lunar orbit and the lunar surface for extended durations. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
        frame Gaps::'DN-030 L' { @Supports; }
        frame Gaps::'DN-041 L' { @Enables; }
        frame Gaps::'DN-042 L' { @Enables; }
    }
    requirement <'TH-02 L'> 'TH-02 L' : ExplorationObjective {
        doc /* Develop system(s) that can routinely deliver a range of elements to the lunar surface. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
        frame Gaps::'DN-042 L' { @Supports; }
    }
    requirement <'TH-03 L'> 'TH-03 L' : ExplorationObjective {
        doc /* Develop system(s) to allow crew to explore, operate, and live on the lunar surface and in lunar orbit with scalability to continuous presence; conducting scientific and industrial utilization as well as Mars analog activities. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
        frame Gaps::'DN-002 L' { @Supports; }
        frame Gaps::'DN-003 L' { @Supports; }
        frame Gaps::'DN-004 L' { @Supports; }
        frame Gaps::'DN-008 L' { @Enables; }
        frame Gaps::'DN-009 L' { @Enables; }
        frame Gaps::'DN-010 L' { @Enables; }
        frame Gaps::'DN-011 L' { @Enables; }
        frame Gaps::'DN-012 L' { @Enables; }
        frame Gaps::'DN-013 L' { @Enables; }
        frame Gaps::'DN-014 L' { @Enables; }
        frame Gaps::'DN-015 L' { @Supports; }
        frame Gaps::'DN-016 L' { @Supports; }
        frame Gaps::'DN-017 L' { @Enables; }
        frame Gaps::'DN-018 L' { @Enables; }
        frame Gaps::'DN-019 L' { @Supports; }
        frame Gaps::'DN-026 L' { @Supports; }
        frame Gaps::'DN-032 L' { @Enables; }
        frame Gaps::'DN-039 L' { @Supports; }
        frame Gaps::'DN-041 L' { @Enables; }
    }
    requirement <'TH-04 LM'> 'TH-04 LM' : ExplorationObjective {
        doc /* Develop in-space and surface habitation system(s) for crew to live in deep space for extended durations, enabling future missions to Mars. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-056 M' { @Supports; }
    }
    requirement <'TH-05 M'> 'TH-05 M' : ExplorationObjective {
        doc /* Develop transportation systems that crew can routinely operate between the Earth-Moon vicinity and Mars vicinity, including the Martian surface. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Mars");
    }
    requirement <'TH-06 M'> 'TH-06 M' : ExplorationObjective {
        doc /* Develop transportation systems that can deliver a range of elements to the Martian surface. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Mars");
        frame Gaps::'DN-020 M' { @Enables; }
        frame Gaps::'DN-021 M' { @Enables; }
        frame Gaps::'DN-022 M' { @Enables; }
        frame Gaps::'DN-023 M' { @Enables; }
        frame Gaps::'DN-024 M' { @Enables; }
        frame Gaps::'DN-025 M' { @Enables; }
        frame Gaps::'DN-043 M' { @Enables; }
    }
    requirement <'TH-07 M'> 'TH-07 M' : ExplorationObjective {
        doc /* Develop systems for crew to explore, operate, and live on the Martian surface to address key questions with respect to science and resources. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Mars");
        frame Gaps::'DN-020 M' { @Enables; }
        frame Gaps::'DN-021 M' { @Enables; }
        frame Gaps::'DN-022 M' { @Enables; }
        frame Gaps::'DN-023 M' { @Enables; }
        frame Gaps::'DN-024 M' { @Enables; }
        frame Gaps::'DN-025 M' { @Enables; }
        frame Gaps::'DN-043 M' { @Enables; }
    }
    requirement <'TH-08 LM'> 'TH-08 LM' : ExplorationObjective {
        doc /* Develop systems that monitor and maintain crew health and performance throughout all mission phases, including during communication delays to Earth, and in an environment that does not allow emergency evacuation or terrestrial medical assistance. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-038 LM' { @Supports; }
    }
    requirement <'TH-09 L'> 'TH-09 L' : ExplorationObjective {
        doc /* Develop integrated human and robotic systems with inter-relationships that enable maximum science and exploration during lunar missions. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
    }
    requirement <'TH-10 M'> 'TH-10 M' : ExplorationObjective {
        doc /* Develop integrated human and robotic systems with inter-relationships that enable maximum science and exploration during Martian missions. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Mars");
    }
    requirement <'TH-11 L'> 'TH-11 L' : ExplorationObjective {
        doc /* Develop systems capable of returning a range of cargo mass from the lunar surface to Earth, including the capabilities necessary to meet scientific and utilization objectives. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
    }
    requirement <'TH-12 M'> 'TH-12 M' : ExplorationObjective {
        doc /* Develop systems capable of returning a range of cargo mass from the Martian surface to Earth, including the capabilities necessary to meet scientific and utilization objectives. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Mars");
    }
    requirement <'OP-01 L'> 'OP-01 L' : ExplorationObjective {
        doc /* Conduct human research and technology demonstrations on the surface of Earth, low-Earth orbit platforms, cislunar platforms, and on the surface of the moon, to evaluate the effects of extended mission durations on the performance of crew and systems, reduce risk, and shorten the timeframe for system testing and readiness prior to the initial human Mars exploration campaign. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
        frame Gaps::'DN-033 L' { @Enables; }
        frame Gaps::'DN-036 L' { @Supports; }
        frame Gaps::'DN-037 L' { @Supports; }
        frame Gaps::'DN-038 LM' { @Enables; }
    }
    requirement <'OP-02 LM'> 'OP-02 LM' : ExplorationObjective {
        doc /* Optimize operations, training and interaction between the team on Earth, crew members on orbit, and a Martian surface team considering communication delays, autonomy level, and time required for an early return to the Earth. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement <'OP-03 LM'> 'OP-03 LM' : ExplorationObjective {
        doc /* Characterize accessible resources, gather scientific research data, and analyze potential reserves to satisfy science and technology objectives and enable use of resources on successive missions. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-006 L' { @Enables; }
        frame Gaps::'DN-007 L' { @Enables; }
    }
    requirement <'OP-04 LM'> 'OP-04 LM' : ExplorationObjective {
        doc /* Establish command and control processes, common interfaces, and ground systems that will support expanding human missions at the Moon and Mars. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement <'OP-05 LM'> 'OP-05 LM' : ExplorationObjective {
        doc /* Operate surface mobility systems, e.g., extra-vehicular activity (EVA) suits, tools and vehicles. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-008 L' { @Enables; }
        frame Gaps::'DN-009 L' { @Enables; }
        frame Gaps::'DN-010 L' { @Enables; }
        frame Gaps::'DN-014 L' { @Enables; }
        frame Gaps::'DN-020 M' { @Enables; }
        frame Gaps::'DN-027 L' { @Enables; }
        frame Gaps::'DN-028 L' { @Enables; }
        frame Gaps::'DN-032 L' { @Enables; }
    }
    requirement <'OP-06 L'> 'OP-06 L' : ExplorationObjective {
        doc /* Evaluate, understand, and mitigate the impacts on crew health and performance of a long deep space orbital mission, followed by partial gravity surface operations on the Moon. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon");
        frame Gaps::'DN-038 LM' { @Enables; }
    }
    requirement <'OP-07 LM'> 'OP-07 LM' : ExplorationObjective {
        doc /* Validate readiness of systems and operations to support crew health and performance for the initial human Mars exploration campaign. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
        frame Gaps::'DN-038 LM' { @Supports; }
    }
    requirement <'OP-08 LM'> 'OP-08 LM' : ExplorationObjective {
        doc /* Demonstrate the capability to find, service, upgrade, or utilize instruments and equipment from robotic landers or previous human missions on the surface of the Moon and Mars. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement <'OP-09 LM'> 'OP-09 LM' : ExplorationObjective {
        doc /* Demonstrate the capability of integrated robotic systems to support and maximize the useful work performed by crewmembers on the surface, and in orbit. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement <'OP-10 LM'> 'OP-10 LM' : ExplorationObjective {
        doc /* Demonstrate the capability to operate robotic systems that are used to support crew members on the lunar or Martian surface, autonomously or remotely from the Earth or from orbiting platforms. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement <'OP-11 LM'> 'OP-11 LM' : ExplorationObjective {
        doc /* Demonstrate the capability to use commodities produced from planetary surface or in-space resources to reduce the mass required to be transported from Earth. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }
    requirement <'OP-12 LM'> 'OP-12 LM' : ExplorationObjective {
        doc /* Establish procedures and systems that will minimize the disturbance to the local environment, maximize the resources available to future explorers, and allow for reuse/recycling of material transported from Earth (and from the lunar surface in the case of Mars) to be used during exploration. */
        attribute :>> source = "Vol 00 Human Exploration Objectives";
        attribute :>> destinations = ("Moon", "Mars");
    }

    // PhaseObjective (8)
    requirement <'MBO-1A'> 'Establish Reliable Access to the Moon' : PhaseObjective {
        attribute :>> source = "Vol 02 Phase Objectives";
        attribute :>> label = "Objective 1-A";
        requirement <'MBO-1A-SC'> 'Success criteria for Objective 1-A' : SuccessCriterion {
            doc /* The Moon Base Program will demonstrate the ability of at least three dissimilar vendors to launch and land payloads on the lunar surface, with each vendor landing at least twice.Crewed missions will validate lander performance, EVA safety, and initial human interaction with surface systems, providing high‑fidelity confirmation of reliable access and operational readiness. */
            attribute :>> source = "Vol 02 Phase Objectives";
        }
    }
    requirement <'MBO-1B'> 'Acquire Ground Truth Data' : PhaseObjective {
        attribute :>> source = "Vol 02 Phase Objectives";
        attribute :>> label = "Objective 1-B";
        requirement <'MBO-1B-SC'> 'Success criteria for Objective 1-B' : SuccessCriterion {
            doc /* The Moon Base Program will collect data to address priority data gaps about the lunar thermal environment, lighting environment, and regolith and geotechnical properties, and conduct reconnaissance at sites of interest.
Crewed missions will collect and return geological samples. */
            attribute :>> source = "Vol 02 Phase Objectives";
        }
    }
    requirement <'MBO-1C'> 'Demonstrate Moon Base–Enabling Technologies' : PhaseObjective {
        attribute :>> source = "Vol 02 Phase Objectives";
        attribute :>> label = "Objective 1-C";
        requirement <'MBO-1C-SC'> 'Success criteria for Objective 1-C' : SuccessCriterion {
            doc /* The Moon Base Program will deploy and operate at least two mid-scale mobility systems, including human-in-the-loop operation during crewed missions.
The Moon Base Program will deploy and operate at least two power systems of more than 1 kW generation, supporting survive-the-night power for utilization/system hibernation of longer than 120 hours. */
            attribute :>> source = "Vol 02 Phase Objectives";
        }
    }
    requirement <'MBO-1D'> 'Establish Initial Command and Control' : PhaseObjective {
        attribute :>> source = "Vol 02 Phase Objectives";
        attribute :>> label = "Objective 1-D";
        requirement <'MBO-1D-SC'> 'Success criteria for Objective 1-D' : SuccessCriterion {
            doc /* The Moon Base Program will establish operational command and control processes, systems, and facilities for individual and localized surface systems, including crew-compatible interfaces and procedures. */
            attribute :>> source = "Vol 02 Phase Objectives";
        }
    }
    requirement <'MBO-2A'> 'Establish Robust Access to the Moon' : PhaseObjective {
        attribute :>> source = "Vol 02 Phase Objectives";
        attribute :>> label = "Objective 2-A";
        requirement <'MBO-2A-SC'> 'Success criteria for Objective 2-A' : SuccessCriterion {
            doc /* The Moon Base Program will demonstrate the ability of at least three dissimilar vendors to provide multi-ton cargo deliveries, including offloading, on a regular basis.
The Moon Base Program will demonstrate the ability to conduct longer-duration human missions (i.e., for weeks at a time). */
            attribute :>> source = "Vol 02 Phase Objectives";
        }
    }
    requirement <'MBO-2B'> 'Establish Initial Infrastructure' : PhaseObjective {
        attribute :>> source = "Vol 02 Phase Objectives";
        attribute :>> label = "Objective 2-B";
        requirement <'MBO-2B-SC'> 'Success criteria for Objective 2-B' : SuccessCriterion {
            doc /* The Moon Base Program will enable the operation and management of power microgrids and interconnectivity. This includes establishing power generation, storage, and distribution nodes in at least three sites, offering a minimum of 3–5 kW of sustained power, including shadow periods of 120 to 354 hours.
The Moon Base Program will enable routine relay/end-to-end communications that support flight‑critical crew operations in non–direct-with-Earth regions. */
            attribute :>> source = "Vol 02 Phase Objectives";
        }
    }
    requirement <'MBO-2C'> 'Establish Initial Crewed Systems (Habitation & Logistics)' : PhaseObjective {
        attribute :>> source = "Vol 02 Phase Objectives";
        attribute :>> label = "Objective 2-C";
        requirement <'MBO-2C-SC'> 'Success criteria for Objective 2-C' : SuccessCriterion {
            doc /* The Moon Base Program will deploy and operate sufficient pressurized volume and system capabilities to support 4 crew on the lunar surface.
The Moon Base Program will deploy systems to enable crewed mobility supporting ranges of greater than 10 km per stored energy charge.
The Moon Base Program will deliver and sustain 2-ton palletized logistics and at least two cargo mobility systems in support of crewed missions. */
            attribute :>> source = "Vol 02 Phase Objectives";
        }
    }
    requirement <'MBO-2D'> 'Establish Integrated Command and Control' : PhaseObjective {
        attribute :>> source = "Vol 02 Phase Objectives";
        attribute :>> label = "Objective 2-D";
        requirement <'MBO-2D-SC'> 'Success criteria for Objective 2-D' : SuccessCriterion {
            doc /* Demonstrate sustainable, interdependent command and control of human-robotic and robotic-robotic activities to sustain Moon Base operations during both crewed and uncrewed periods. */
            attribute :>> source = "Vol 02 Phase Objectives";
        }
    }

    // DomainKPP (14)
    requirement <'KPP-01'> 'Reliable access to the lunar surface with 1-ton+ class landers' : DomainKPP {
        doc /* Key Performance Parameter: Reliable access to the lunar surface with 1-ton+ class landers */
        attribute :>> source = "Vol 02 Operational Vision";
        subject cargoTransport : Elements::'EC-CT' { @Inferred; }
        require constraint { cargoTransport.landedMass >= 1 [SI::tonne] }
    }
    requirement <'KPP-02'> 'Routine deliveries of more than 5 tons' : DomainKPP {
        doc /* Key Performance Parameter: Routine deliveries of more than 5 tons */
        attribute :>> source = "Vol 02 Operational Vision";
        subject cargoTransport : Elements::'EC-CT' { @Inferred; }
        require constraint { cargoTransport.deliveredMass > 5 [SI::tonne] }
    }
    requirement <'KPP-03'> 'Up to 150 Mbps off-surface with one terminal for three users' : DomainKPP {
        doc /* Key Performance Parameter: Up to 150 Mbps off-surface capacity, demonstrate 1 surface terminal serving 3 users */
        attribute :>> source = "Vol 02 Operational Vision";
        subject communicationsAndPNT : Elements::'EC-CPNT' { @Inferred; }
        require constraint { communicationsAndPNT.offSurfaceCapacityMbps <= 150 and communicationsAndPNT.surfaceTerminals >= 1 and communicationsAndPNT.usersPerTerminal >= 3 }
    }
    requirement <'KPP-04'> 'Up to 550 Mbps off-surface with three terminals for 5+ users each' : DomainKPP {
        doc /* Key Performance Parameter: Up to 550 Mbps off-surface capacity, with 3 surface terminals serving 5+ users each */
        attribute :>> source = "Vol 02 Operational Vision";
        subject communicationsAndPNT : Elements::'EC-CPNT' { @Inferred; }
        require constraint { communicationsAndPNT.offSurfaceCapacityMbps <= 550 and communicationsAndPNT.surfaceTerminals >= 3 and communicationsAndPNT.usersPerTerminal >= 5 }
    }
    requirement <'KPP-05'> 'Two survive-the-night power systems over 1 kW' : DomainKPP {
        doc /* Key Performance Parameters: Deploy and operate at least two power systems of more than 1 kW generation, supporting survive-the-night power for utilization/system hibernation of longer than 120 hours */
        attribute :>> source = "Vol 02 Operational Vision";
        subject power : Elements::'EC-PWR' { @Inferred; }
        require constraint { power.powerSystems >= 2 and power.generationPerSystem > 1 [SI::kW] and power.hibernationDuration > 120 [SI::h] }
    }
    requirement <'KPP-06'> '3–5 kW across three locations and 10 kW at the center' : DomainKPP {
        doc /* Key Performance Parameter: Power generation, storage, and distribution providing at least 3–5 kW across at least 3 locations, and at least 10 kW available at central region */
        attribute :>> source = "Vol 02 Operational Vision";
        subject power : Elements::'EC-PWR' { @Inferred; }
        require constraint { power.distributedPower >= 3 [SI::kW] and power.powerLocations >= 3 and power.centralPower >= 10 [SI::kW] }
    }
    requirement <'KPP-07'> 'Initial crewed mobility' : DomainKPP {
        doc /* Key Performance Parameter: Initial crewed mobility */
        attribute :>> source = "Vol 02 Operational Vision";
    }
    requirement <'KPP-08'> 'Relocate 2 tons of cargo on 10 km trips up 10–15 degree slopes' : DomainKPP {
        doc /* Key Performance Parameter: Self load, unload, and relocate 2 tons of cargo; make a single 10+ km trip; manage slope of 10–15 degrees */
        attribute :>> source = "Vol 02 Operational Vision";
        subject uncrewedMobility : Elements::'EC-UM' { @Inferred; }
        require constraint { uncrewedMobility.relocatedMass >= 2 [SI::tonne] and uncrewedMobility.tripDistance >= 10 [SI::km] and uncrewedMobility.traversableSlope >= 10 [SI::'°'] }
    }
    requirement <'KPP-09'> 'Relocate 5 tons of cargo on repeated 10 km trips up 15–20 degree slopes' : DomainKPP {
        doc /* Key Performance Parameter: Self load, unload, and relocate 5 tons of cargo; make multiple 10+ km trips; manage slope of 15–20 degrees */
        attribute :>> source = "Vol 02 Operational Vision";
        subject uncrewedMobility : Elements::'EC-UM' { @Inferred; }
        require constraint { uncrewedMobility.relocatedMass >= 5 [SI::tonne] and uncrewedMobility.tripDistance >= 10 [SI::km] and uncrewedMobility.traversableSlope >= 15 [SI::'°'] }
    }
    requirement <'KPP-10'> 'Artemis-delivered logistics' : DomainKPP {
        doc /* Key Performance Parameter: Artemis-delivered logistics */
        attribute :>> source = "Vol 02 Operational Vision";
    }
    requirement <'KPP-11'> '2-ton logistics pallets' : DomainKPP {
        doc /* Key Performance Parameter: 2-ton logistics pallets */
        attribute :>> source = "Vol 02 Operational Vision";
        subject logistics : Elements::'EC-LOG' { @Inferred; }
        require constraint { logistics.palletCapacity >= 2 [SI::tonne] }
    }
    requirement <'KPP-12'> '4–5-ton mated carriers' : DomainKPP {
        doc /* Key Performance Parameter: 4–5-ton mated carriers */
        attribute :>> source = "Vol 02 Operational Vision";
        subject logistics : Elements::'EC-LOG' { @Inferred; }
        require constraint { logistics.carrierCapacity >= 4 [SI::tonne] }
    }
    requirement <'KPP-13'> 'Habitation aboard Artemis elements' : DomainKPP {
        doc /* Key Performance Parameter: Habitation aboard Artemis elements */
        attribute :>> source = "Vol 02 Operational Vision";
    }
    requirement <'KPP-14'> 'Habitable volume for 4 crew members [specific volume TBR]' : DomainKPP {
        doc /* Key Performance Parameter: Habitable volume for 4 crew members [specific volume TBR] */
        attribute :>> source = "Vol 02 Operational Vision";
        subject habitation : Elements::'EC-HAB' { @Inferred; }
        require constraint { habitation.crewHabitable >= 4 }
    }

}
