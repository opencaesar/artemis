package Strategy {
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
    private import OperationalVision::*;

    doc /* Past assumptions were that lunar exploration would be feasible via large, monolithic, self-sufficient assets. However, analysis and early system definition efforts have revealed that large, fully independent systems are costly, time-consuming, and overburdened by the lunar surface environment. NASA is now employing an iterative and modular approach to initiate and grow the Moon Base. The advanced nature of the technologies involved and the need for robustness implore dissimilar redundancies along a focused developmental path.

Humanity has over 60 years of human spaceflight experience, mostly in low Earth orbit. NASA's history of human lunar exploration spans nine Apollo missions on and around the Moon over five years; only 12 humans have walked on the lunar surface. To date, only robotic missions have explored Mars. */
    concern <'N-GF-47'> 'Maintain flexibility to build the Moon Base incrementally toward Mars' : ArchitectureConsideration {
        doc /* The current lunar architecture is significantly more complex than Apollo with many unique considerations; the architecture must maintain flexibility to incrementally build functionality at the Moon Base while laying the foundation for crewed missions to Mars. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Background > Architecture Considerations"; quote = "must maintain flexibility to incrementally build functionality at the Moon Base while laying the foundation for crewed missions to Mars"; }
    }
    concern <'N-GF-48'> 'Lunar South Pole aborts and rescue take days versus hours from ISS' : ArchitectureConsideration {
        doc /* Lunar concepts of operations differ significantly from low Earth orbit. Aborts or rescue operations for missions to the lunar South Pole are more complex and would take days (versus hours from the International Space Station). */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Background > Architecture Considerations"; quote = "aborts or rescue operations for missions to the lunar South Pole are more complex and would take days (versus hours from the International Space Station)"; }
    }
    concern <'N-GF-49'> 'South Pole lighting and terrain present planning challenges' : ArchitectureConsideration {
        doc /* The lunar South Pole region's unique lighting, terrain, and other environmental conditions present unique strategic planning challenges; the Moon Base will need to address them with capabilities like power sharing, mobility, C&PNT, and others. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Background > Architecture Considerations"; quote = "The lunar South Pole region’s unique lighting, terrain, and other environmental conditions present unique strategic planning challenges."; }
    }
    concern <'N-GF-50'> 'Crew transitions between microgravity and partial gravity' : ArchitectureConsideration {
        doc /* Lunar and Mars missions will require crew members to transition between microgravity and partial gravity environments, eventually after extended durations in microgravity. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Background > Architecture Considerations"; quote = "Lunar and Mars missions will also require crew members to transition between microgravity and partial gravity environments"; }
    }
    concern <'N-GF-51'> 'Deep space crews cannot rely on LEO ground support' : ArchitectureConsideration {
        doc /* Deep space astronauts will not be able to rely on the ground support that astronauts returning from the International Space Station and other low Earth orbit missions count on. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Background > Architecture Considerations"; quote = "Deep space astronauts will not be able to rely on the ground support that astronauts returning from the International Space Station"; }
    }
    concern <'N-GF-52'> 'Testing surface operations with deconditioned crew is Mars-forward' : ArchitectureConsideration {
        doc /* Testing concepts of operations for surface exploration with deconditioned crew members at the Moon Base is a crucial Mars-forward activity. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Background > Architecture Considerations"; quote = "Testing concepts of operations for surface exploration with deconditioned crew members at the Moon Base is also a crucial Mars-forward activity."; }
    }
    concern <'N-GF-53'> 'Mars missions are an orders-of-magnitude increase in difficulty' : ArchitectureConsideration {
        doc /* Missions to Mars increase complexity in distance traveled, communications delays, Earth-independent operations, time in the deep space environment, and total mission duration, far exceeding LEO experience. Lunar missions create opportunities to address some of these challenges, but Mars missions still represent an orders-of-magnitude increase in difficulty. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Background > Architecture Considerations"; quote = "Mars missions still represent an orders-of-magnitude increase in difficulty"; }
    }
    concern <'PC-1'> 'American Leadership' : ProgrammaticConsideration {
        doc /* NASA’s human exploration campaign will reinforce the United States’ global leadership in space exploration. This includes developing the nation’s industrial base, advancing technologies, and expanding economic utilization at the Moon and Mars. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Background > Architecture Strategy > Programmatic Considerations"; quote = "American Leadership: NASA’s human exploration campaign will reinforce the United States’ global leadership in"; }
        attribute order = 1;
    }
    concern <'PC-2'> 'Engineering and Design' : ProgrammaticConsideration {
        doc /* The design and deployment of hardware necessary to reach a destination become increasingly challenging as the distance from Earth grows. The performance needed for a Mars mission is far greater than for a Moon mission, which is far greater than for a low Earth orbit mission. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Background > Architecture Strategy > Programmatic Considerations"; quote = "Engineering and Design: The design and deployment of hardware necessary to reach a destination"; }
        attribute order = 2;
    }
    concern <'PC-3'> 'Operations' : ProgrammaticConsideration {
        doc /* While NASA and partner space agencies have decades of human spaceflight experience, that experience has mostly been near the Earth. Humanity must develop experience and competency to operate in increasingly remote environments. Closing this gap is a key facet of human exploration activities. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Background > Architecture Strategy > Programmatic Considerations"; quote = "Operations: While NASA and partner space agencies have decades of human spaceflight experience, that"; }
        attribute order = 3;
    }
    concern <'PC-4'> 'The Human System' : ProgrammaticConsideration {
        doc /* Even the shortest missions to Mars will likely exceed the longest stays aboard the International Space Station; NASA will need to ensure that astronauts can respond to extended deconditioning in microgravity, changes in gravity, prolonged isolation and confinement, deep space radiation, and other hazards. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Background > Architecture Strategy > Programmatic Considerations"; quote = "The Human System: Even the shortest missions to Mars will likely exceed the longest"; }
        attribute order = 4;
    }
    concern <'GQ-1'> 'Where do we go' : GuidingQuestion {
        doc /* A guiding question an appropriately defined exploration architecture must answer: Where do we go? */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Background > Architecture Definition > Roadmapping Approach"; quote = "Where do we go?"; }
        attribute order = 1;
    }
    concern <'GQ-2'> 'Why do we go' : GuidingQuestion {
        doc /* A guiding question an appropriately defined exploration architecture must answer: Why do we go? */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Background > Architecture Definition > Roadmapping Approach"; quote = "Why do we go?"; }
        attribute order = 2;
    }
    concern <'GQ-3'> 'How do we get there and back' : GuidingQuestion {
        doc /* A guiding question an appropriately defined exploration architecture must answer: How do we get there and back? */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Background > Architecture Definition > Roadmapping Approach"; quote = "How do we get there and back?"; }
        attribute order = 3;
    }
    concern <'GQ-4'> 'What do we do there' : GuidingQuestion {
        doc /* A guiding question an appropriately defined exploration architecture must answer: What do we do there? */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Background > Architecture Definition > Roadmapping Approach"; quote = "What do we do there?"; }
        attribute order = 4;
    }
    concern <'GQ-5'> 'Who is involved' : GuidingQuestion {
        doc /* A guiding question an appropriately defined exploration architecture must answer: Who is involved? */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Background > Architecture Definition > Roadmapping Approach"; quote = "Who is involved?"; }
        attribute order = 5;
    }
    requirement <'TS-ARTEMIS'> 'Annual crewed landings at the lunar South Pole' : TargetState {
        doc /* An objective of the Artemis program is to enable a minimum of annual crewed landings or more frequently on the lunar surface in the lunar South Pole Region, enabled once all Artemis elements have successfully completed flight testing. Once Artemis elements routinely transport crew, crewmembers will utilize Moon Base infrastructure, enabling extended mission durations and increasing utilization returns. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Target State"; quote = "enable a minimum of annual crewed landings or more frequently on the lunar surface in the lunar South Pole Region"; }
        attribute crewedLandingsPerYear;
        require constraint { crewedLandingsPerYear >= 1 }
        attribute location = "lunar South Pole Region";
    }
    concern <'SP-1'> 'Focus on forward-leaning infrastructure missions' : StrategicPrinciple {
        doc /* Focus on forward-leaning infrastructure missions. Prioritize and fast track missions that allow bootstrapping and application across multiple infrastructure sites. Favor integrated surface infrastructure that decreases burden on future missions, and evaluate potential exploration data campaigns for their ability to inform future systems. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Moon Base Vision and Strategy > Moon Base Architectural Strategic Principles"; quote = "Focus on forward-leaning infrastructure missions. Prioritize and fast track missions that allow bootstrapping"; }
        attribute order = 1;
    }
    concern <'SP-2'> 'Prioritize schedule certainty and near-term milestones' : StrategicPrinciple {
        doc /* To build confidence in the trajectory of the Moon Base, favor speed and certainty in timeline over enhanced capabilities, comprehensive data collection, or novel implementations. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Moon Base Vision and Strategy > Moon Base Architectural Strategic Principles"; quote = "Prioritize schedule certainty and near-term milestones"; }
        attribute order = 2;
    }
    concern <'SP-3'> 'Favor marketplace-enabling technologies' : StrategicPrinciple {
        doc /* Favor marketplace-enabling technologies that can be deployed across multiple sites and aggregated as necessary. Repeated production stimulates commercial innovation, and dissimilar redundancy can provide resiliency, together yielding a competitive, growing marketplace. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Moon Base Vision and Strategy > Moon Base Architectural Strategic Principles"; quote = "Favor marketplace-enabling technologies that can be deployed across multiple sites and aggregated as necessary"; }
        attribute order = 3;
    }
    concern <'SP-4'> 'Communicate how Moon Base is being pursued and accomplished' : StrategicPrinciple {
        doc /* Communicate details about how Moon Base is being pursued and accomplished. Commercial performers, NASA implementation teams, international partners, and the full set of lunar stakeholders need guidance to take coherent action. Consistent communication of Moon Base plans, combined with focused follow-through that advances on stated objectives, is necessary to build confidence and grow desire for cost-sharing. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Moon Base Vision and Strategy > Moon Base Architectural Strategic Principles"; quote = "Communicate details about how Moon Base is being pursued and accomplished"; }
        attribute order = 4;
    }
    concern <'KE-MASS'> 'Mass' : KeyEnabler {
        doc /* Mass, power, and volume are the three primary drivers that pose common challenges across all future systems; they are inextricably linked (e.g., batteries can meet power demand but affect total mass and volume usage for self-sufficient assets). NASA can reduce the burden on major individual systems by deploying early infrastructure and providing connectivity to subsequent elements in these key areas. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Phased Implementation > Implementation Factors > Key Architecture Enablers"; quote = "Three primary drivers pose common challenges across all future systems: mass, power, and volume."; }
        concern <'ST-MASS'> 'Mass to the surface' : StrategicThrust {
            doc /* Infrastructure and human-scale elements substantially exceed capabilities, and providers have not yet demonstrated consistent performance at cadence, precision, and scale. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Moon Base Vision and Strategy > Strategic Thrusts"; quote = "Mass to the surface: Infrastructure and human-scale elements substantially exceed capabilities"; }
            concern <'ST-MASS-CAD'> 'Cadence' : StrategicThrust {
                doc /* Follow-through on Moon Base targets for landings using bulk-buys for commercial cost-sharing and to build experience and stronger supply chains. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Moon Base Vision and Strategy > Strategic Thrusts"; quote = "Cadence: follow-through on Moon Base targets for landings using bulk-buys for commercial cost-sharing"; }
                attribute order = 1;
            }
            concern <'ST-MASS-PREC'> 'Precision' : StrategicThrust {
                doc /* Perform ground-truth proximity landings to determine operational impacts that critically inform architectural decisions on aggregating assets. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Moon Base Vision and Strategy > Strategic Thrusts"; quote = "Precision: perform ground-truth proximity landings to determine operational impacts"; }
                attribute order = 2;
            }
            concern <'ST-MASS-SCALE'> 'Scale' : StrategicThrust {
                doc /* Acquire infrastructure-scale landers as soon as viable across multiple vendors. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Moon Base Vision and Strategy > Strategic Thrusts"; quote = "Scale: Acquire infrastructure-scale landers as soon as viable across multiple vendors."; }
                attribute order = 3;
            }
            attribute order = 1;
        }
        attribute order = 1;
    }
    #About dependency from 'KE-MASS' to 'OD-1';
    #About dependency from 'KE-MASS'::'ST-MASS' to 'KE-MASS';
    concern <'KE-POWER'> 'Power' : KeyEnabler {
        doc /* Mass, power, and volume are the three primary drivers that pose common challenges across all future systems; they are inextricably linked (e.g., batteries can meet power demand but affect total mass and volume usage for self-sufficient assets). NASA can reduce the burden on major individual systems by deploying early infrastructure and providing connectivity to subsequent elements in these key areas. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Phased Implementation > Implementation Factors > Key Architecture Enablers"; quote = "Three primary drivers pose common challenges across all future systems: mass, power, and volume."; }
        concern <'ST-POWER'> 'Power' : StrategicThrust {
            doc /* Hundreds of hours of darkness impose severe thermal conditions that limit mission duration, demand sizable and reliable energy storage, and strain mass to surface. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Moon Base Vision and Strategy > Strategic Thrusts"; quote = "Power: Hundreds of hours of darkness impose severe thermal conditions that limit mission duration"; }
            concern <'ST-POWER-STN'> 'Scalable survive-the-night capabilities' : StrategicThrust {
                doc /* Focus on scalable survive-the-night capabilities with certain path to flight to enable initial operations at key Moon Base locations. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Moon Base Vision and Strategy > Strategic Thrusts"; quote = "Focus on scalable survive the night-capabilities with certain path to flight"; }
                attribute order = 1;
            }
            concern <'ST-POWER-DIST'> 'Extensible minimum-viable power distribution' : StrategicThrust {
                doc /* Power distribution needs are highly dependent on architecture. Demonstrate key capabilities in extensible but minimum-viable integrated operational systems and move progressively towards more capable, reliable systems in advance of human habitation. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Moon Base Vision and Strategy > Strategic Thrusts"; quote = "Demonstrate key capabilities in extensible but minimum-viable integrated operational systems"; }
                attribute order = 2;
            }
            attribute order = 2;
        }
        attribute order = 2;
    }
    #About dependency from 'KE-POWER' to 'OD-3';
    #About dependency from 'KE-POWER'::'ST-POWER' to 'KE-POWER';
    concern <'KE-VOLUME'> 'Volume' : KeyEnabler {
        doc /* Mass, power, and volume are the three primary drivers that pose common challenges across all future systems; they are inextricably linked (e.g., batteries can meet power demand but affect total mass and volume usage for self-sufficient assets). NASA can reduce the burden on major individual systems by deploying early infrastructure and providing connectivity to subsequent elements in these key areas. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Phased Implementation > Implementation Factors > Key Architecture Enablers"; quote = "Three primary drivers pose common challenges across all future systems: mass, power, and volume."; }
        concern <'ST-VOL'> 'Volume' : StrategicThrust {
            doc /* Even a modest crew size and duration includes substantial pressurized volume needs. These systems require the utmost attention to safety and include substantial development timelines. */
            @Source { document = "ADD Volume 02 - Moon Base"; section = "Moon Base Vision and Strategy > Strategic Thrusts"; quote = "Volume: Even a modest crew size and duration includes substantial pressurized volume needs."; }
            concern <'ST-VOL-IFC'> 'Identify external infrastructure requirements and interfaces' : StrategicThrust {
                doc /* Focus on identifying external infrastructure requirements, standards, and interfaces to inform scaling roadmaps and early missions. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Moon Base Vision and Strategy > Strategic Thrusts"; quote = "Focus on identifying external infrastructure requirements, standards, and interfaces"; }
                attribute order = 1;
            }
            concern <'ST-VOL-LOG'> 'Establish end-to-end logistics early' : StrategicThrust {
                doc /* Early on, establish capable resupply, end-to-end logistics delivery, transport, cargo containment, and conditioning systems; these are key enabling capabilities for human surface exploration and habitation. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Moon Base Vision and Strategy > Strategic Thrusts"; quote = "Early on, establish capable resupply, end-to-end logistics delivery, transport, cargo containment, and conditioning systems"; }
                attribute order = 2;
            }
            concern <'ST-VOL-THR'> 'Build to infrastructure thresholds for habitation' : StrategicThrust {
                doc /* Identify and build based on infrastructure thresholds for advancing Moon Base habitation to establish reliable foundational infrastructure; focus on enabling the capabilities that enable the Moon Base to clear these thresholds (e.g., continuous power availability, logistics capacity and stability). */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Moon Base Vision and Strategy > Strategic Thrusts"; quote = "Identify and build based on infrastructure thresholds for advancing Moon Base habitation"; }
                attribute order = 3;
            }
            concern <'ST-VOL-ROB'> 'Robotic missions ahead of human systems' : StrategicThrust {
                doc /* Use robotic missions to conduct high-risk demonstrations and establish enabling infrastructure ahead of human systems deployment. */
                @Source { document = "ADD Volume 02 - Moon Base"; section = "Moon Base Vision and Strategy > Strategic Thrusts"; quote = "Use robotic missions to conduct high-risk demonstrations and establish enabling infrastructure"; }
                attribute order = 4;
            }
            attribute order = 3;
        }
        attribute order = 3;
    }
    #About dependency from 'KE-VOLUME' to 'OD-6';
    #About dependency from 'KE-VOLUME'::'ST-VOL' to 'KE-VOLUME';
    requirement <'TS-PH1'> 'Secure reliable access to the surface and experiment' : TargetState {
        doc /* Phase 1: Secure reliable access to the surface and experiment; achieved via higher rate production and landing attempts to validate lander capabilities. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Phased Implementation > Moon Base Phases"; quote = "Phase 1: Secure reliable access to the surface and experiment"; }
        attribute order = 1;
    }
    #OccursIn dependency from 'TS-PH1' to moonBase::'PH-1';
    requirement <'TS-PH2'> 'Deploy the initial Moon Base operating capability' : TargetState {
        doc /* Phase 2: Deploy the initial Moon Base operating capability; achieved through installation of initial robotic surface infrastructure. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Phased Implementation > Moon Base Phases"; quote = "Phase 2: Deploy the initial Moon Base operating capability"; }
        attribute order = 2;
    }
    #OccursIn dependency from 'TS-PH2' to moonBase::'PH-2';
    requirement <'TS-PH3'> 'Achieve semi-permanent crew presence' : TargetState {
        doc /* Phase 3: Achieve semi-permanent crew presence; achieved by establishing large-scale crew assets supported by early infrastructure and scaling over time. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Phased Implementation > Moon Base Phases"; quote = "Phase 3: Achieve semi-permanent crew presence"; }
        attribute order = 3;
    }
    #OccursIn dependency from 'TS-PH3' to moonBase::'PH-3';
    concern <'SF-CENTRAL'> 'Central habitation site' : SiteFactor {
        doc /* The notional approach to site planning includes a central habitation site that serves as the focal point for infrastructure buildup. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Phased Implementation > Moon Base Phases"; quote = "a central habitation site that serves as the focal point for infrastructure buildup"; }
    }
    concern <'SF-REMOTE'> 'Additional locations of interest and remote exploration regions' : SiteFactor {
        doc /* Because not every location can support all of NASA's scientific and technology development goals, the Moon Base will need to provide access to, and infrastructure at, additional locations of interest. Remote exploration regions enable unique scientific and technology development opportunities and provide external power to assets to survive periods of shadow. Site selection, placement, and distribution are future work. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Phased Implementation > Moon Base Phases"; quote = "the Moon Base will need to provide access to — and infrastructure at — additional locations of interest"; }
    }
    concern <'SF-PH1'> 'Phase 1 landings distributed across many regions' : SiteFactor {
        doc /* Many early landing systems will be distributed across many regions, providing multiple dissimilar data points, video and imagery to assess terrain, and future navigation waypoints (retroreflectors and other payloads). Higher priority payloads such as LTVs will be considered for regional deployment; selection of early landing sites will consider potential future habitation regions. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Phased Implementation > Moon Base Phases > Phase 1: Access and Awareness"; quote = "Selection of early landing sites will consider potential future habitation regions."; }
    }
    #OccursIn dependency from 'SF-PH1' to moonBase::'PH-1';
    concern <'SF-PH2'> 'Phase 2 priority regions host early infrastructure' : SiteFactor {
        doc /* Informed by Phase 1 data, priority regions will begin to host early power, cargo mobility, and logistics systems, providing power augmentation for Phase 3 habitation, hibernation capabilities for mobility and rover systems, and survive-the-night nodes for future systems. Access to multiple regions provides architectural resilience, flexibility for contingencies, and a larger accessible footprint. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Phased Implementation > Moon Base Phases > Phase 2: Enabling Infrastructure"; quote = "priority regions will begin to host early power, cargo mobility, and logistics systems"; }
    }
    #OccursIn dependency from 'SF-PH2' to moonBase::'PH-2';
    concern <'SF-PH3'> 'Phase 3 central habitation region and distributed remote regions' : SiteFactor {
        doc /* A central habitation region aggregates fundamental systems including initial nuclear power, fixed habitation, and increasingly robust science and technology capabilities. Distributed remote exploration regions support Pressurized Rover crewed exploration through staged logistics and enable robotic exploration year-round, across modular, interconnected exploration regions. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Phased Implementation > Moon Base Phases > Phase 3: Living and Working"; quote = "Utilizing a central habitation region, the Moon Base aggregates fundamental systems"; }
    }
    #OccursIn dependency from 'SF-PH3' to moonBase::'PH-3';
    concern <'SF-PLACE'> 'Element Placement' : SiteFactor {
        doc /* Locations that offer flat terrain, significant amounts of solar illumination on peaks and ridges, and multiple traverse pathways are ideal spots for habitation systems, which will likely serve as the central hub for exploration activities. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Phased Implementation > Implementation Factors > Strategic Surface Distribution"; quote = "Element Placement: Locations that offer flat terrain, significant amounts of solar illumination"; }
        attribute order = 1;
    }
    concern <'SF-DEMAND'> 'Aggregate Demand' : SiteFactor {
        doc /* Crewed exploration requires minimum habitable volume, logistics resupply, power, communications, and a significant array of systems necessitating many cargo landers and accounting for induced environments created by disposal/decommissioning. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Phased Implementation > Implementation Factors > Strategic Surface Distribution"; quote = "Aggregate Demand: Crewed exploration requires minimum habitable volume, logistics resupply, power, communications"; }
        attribute order = 2;
    }
    concern <'SF-SAFETY'> 'Safety Zones and Separation' : SiteFactor {
        doc /* NASA must consider safety factors and distances to protect crew, permanent infrastructure and deconfliction with other exploration activities or nations, including radiation attenuation from nuclear systems, shadowing by emplaced systems, or plume-surface interaction hazards. Ideal locations for base systems (solar arrays, reactors, habitats) must consider local topography and layout, so integrated base systems span many square kilometers requiring coordination, notification, and due regard for NASA and external actors. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Phased Implementation > Implementation Factors > Strategic Surface Distribution"; quote = "Safety Zones and Separation: NASA must consider safety factors and distances to protect crew"; }
        attribute order = 3;
    }
    concern <'SF-ACCESS'> 'Access to Areas of Interest' : SiteFactor {
        doc /* From the central node, additional locations offer specific opportunities to achieve scientific or technological goals. The Moon Base will look less like a city on Earth than a series of towns connected by mobility traverse paths, with crew moving back and forth between locations. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Phased Implementation > Implementation Factors > Strategic Surface Distribution"; quote = "a series of towns connected by mobility traverse paths"; }
        attribute order = 4;
    }
    concern <'SF-REGION'> 'Regional Accessibility' : SiteFactor {
        doc /* The base's layout and usage must enable repeatable access for crewed landers, disposal or decommission of cargo landers in place, and removal and deconfliction of spent logistics and other hardware systems for all surface-based operators. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Phased Implementation > Implementation Factors > Strategic Surface Distribution"; quote = "Regional Accessibility: The base’s layout and usage must enable repeatable access for crewed landers"; }
        attribute order = 5;
    }
    concern <'SF-DISTRIB'> 'Distribution over many square kilometers' : SiteFactor {
        doc /* The site plan is subject to the complexity of the lunar terrain, the distribution of areas of industrial or scientific interest, and operational considerations such as safe distances between landers for plume-surface interaction. A full-scale Moon Base will distribute assets over many square kilometers around a primary area hosting crew systems, power, and cargo landers, plus remote outposts in secondary regions (e.g., ISRU, science). Analysis indicates no single location supports all or even most desired activities. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Phased Implementation > Implementation Factors > Strategic Surface Distribution"; quote = "no single location on the Moon supports all or even most desired activities or objectives"; }
    }
    concern <'SF-LANDER-POWER'> 'Power systems remaining aboard delivery landers' : SiteFactor {
        doc /* Site preparation could build berms and landing pads to minimize plume-surface interaction hazards and enable repeat landings and ascents, but separation from other assets will still be necessary. Some large systems such as power systems could remain aboard the landers that delivered them, necessitating connection to other systems (e.g., cabling or power beaming). */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Phased Implementation > Implementation Factors > Strategic Surface Distribution"; quote = "Some large systems, such as power systems, could remain aboard the landers that delivered them"; }
    }
}
