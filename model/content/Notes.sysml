package Notes {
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
    private import Strategy::*;

    package 'Artemis notes' {
        comment <'N-GF-13'> 'Artemis transportation class carries crew and cargo to the lunar surface' about 'EC-CRT', 'SLS', 'HLS', 'HDL' /* For the Artemis campaign, the transportation element class includes the elements that safely transport crew from Earth to the lunar surface and back, as well as uncrewed elements that can transport cargo and lunar surface elements to the lunar surface: currently the Space Launch System, Orion, the Human Landing System and the Human-Class Delivery Lander. Additional commercial providers may offer capabilities to replace or complement these elements. */
        comment <'N-GF-15'> 'Artemis EVA class may procure xEVA suits from different vendors' about 'EC-EVA', 'XEVAS' /* For the Artemis campaign, the extravehicular activities element class includes the spacesuits crewmembers will use to walk on the surface of the Moon and conduct other EVAs, currently the xEVA System. As the Artemis campaign evolves, NASA could procure xEVA suits from different vendors or include upgrades. */
        comment <'N-GF-26'> 'HLS docks with Orion and descends with crew to the South Pole region' about 'HLS', 'ORION' /* The Human Landing System is the mode of transportation that will take astronauts to the lunar surface as part of the Artemis program. Partner-provided Human Landing Systems will dock with the Orion Spacecraft in lunar orbit and then descend with crew to the lunar South Pole region. It is also included in the Moon Base volume to reflect the critical functions it enables for the Moon Base, particularly for habitation in early phases. */
        comment <'N-GF-54'> 'Initial Artemis missions include no unallocated functions' /* Initial Artemis missions do not currently include unallocated functions (existing elements provide all the functions necessary to carry out near-term missions). As the campaign evolves, new objectives may create new unallocated functions fulfilled with new or evolved elements. */
        comment <'N-GF-55'> 'No architecture-driven technology gaps for initial Artemis missions' /* There are no architecture-driven technology gaps associated with initial Artemis missions. */
        comment <'N-GF-56'> 'Artemis-related data gaps' about 'DN-004 L', 'DN-017 L', 'DN-018 L', 'DN-030 L', 'DN-031 L' /* The Artemis volume lists these Artemis-related data gaps with tiers: DN-004 L (tier 1), DN-017 L (tier 1), DN-018 L (tier 1), DN-030 L (tier 2), DN-031 L (tier 2). */
    }
    package 'Mars notes' {
        comment <'N-GF-18'> 'Mars power builds on Moon Base nuclear power development' about 'EC-PWR', 'MD-07' /* For the Humans to Mars segment, the power element class aggregates elements that generate, store, and distribute electrical power to human exploration assets on the Mars surface. In 2024, NASA selected nuclear fission as the primary surface power generation technology. NASA is currently developing nuclear and other power capabilities for the Moon Base; these efforts will serve as a foundation for NASA's surface power strategy for Mars. No Mars elements are formally instantiated for this class. */
        comment <'N-GF-57'> 'Loss of mission methodology extends the loss of crew methodology' about 'MD-08', 'MD-04' /* The Mars loss of mission risk methodology (MD-08) is an extension of the loss of crew risk methodology (MD-04) and is expected to be continually improved over time. */
    }
    package 'Moon Base notes' {
        comment <'N-GF-22'> 'SCaN provides C&PNT services through the NSN and DSN' about 'SCAN', 'EC-CPNT' /* NASA's Space Communications and Navigation (SCaN) program provides communications, positioning, navigation, and timing services to missions through two subnets: the Near Space Network (NSN) and the Deep Space Network (DSN). These networks include direct-with-Earth, space relay, and surface assets and services offered through government, commercial, and international providers, and comprise efforts to augment or improve those assets and services. For the Moon Base, the C&PNT element class is captured by this element, which includes multiple subsidiary systems. */
        comment <'N-GF-23'> 'LCRNS validates commercial lunar relay services' about 'LCRNS', 'SCAN' /* The NSN Lunar Communications Relay and Navigation Systems (LCRNS) project validates commercial lunar relay services. The NSN, through the Commercial Services contract, is contracting with commercial service providers to establish communication and PNT services that will be able to support cislunar users. */
    }
    package 'Other notes' {
        comment <'N-GF-59'> 'Incremental approach of Mercury Gemini and Apollo' about Strategy::'PC-1', Strategy::'PC-2', Strategy::'PC-3', Strategy::'PC-4' /* To prepare to land on the Moon in 1969, NASA followed an incremental programmatic approach: humans could live in space (Mercury), operate in space (Gemini), and land on the Moon and return safely (Apollo); robotic precursors like Ranger and Surveyor paved the way. NASA's current architecture follows a similar developmental approach, building capabilities across four facets. */
        comment <'N-PNT-USER-SIDE'> 'PNT providers and user-side capabilities' /* PNT capabilities comprise direct-with-Earth and space relay assets as radionavigation sources. User-side capabilities include onboard sensors and systems that collect, process and filter navigation data: optical sensors (cameras, lidar payloads), solar compasses, and inertial measurement units. */
        comment <'N-LUNAR-REFERENCE'> 'Define lunar reference systems and time early' /* Reference systems and time are fundamental to safe navigation, precision science, communications and interoperability at the Moon. NASA must define, adopt and implement lunar reference systems (including reference frames) in the early stages of architecture development; individual nations implement international standards, so close coordination is essential. U.S. policy is available and international coordination is underway. */
        comment <'N-MD12-AUTONOMY'> 'On-board autonomous systems remain an essential enabling capability' /* Additionally to communications coverage, providing the crew with on-board autonomous systems remains an essential enabling capability. */
        comment <'N-SR1-SKYFALL'> 'Space Reactor-1 Freedom carries the SkyFall helicopters' about 'SR1', 'SKYFALL' /* Space Reactor-1 Freedom is a pathfinder mission demonstrating nuclear electric propulsion, a key technology of the Mars transit propulsion trade space, and is delivering the SkyFall payload: three Mars helicopters evolved from NASA's heritage Ingenuity Mars Helicopter design. */
        comment <'N-KE-APPROACH'> 'Small mature systems first then scale up' about Strategy::'KE-MASS', Strategy::'KE-POWER', Strategy::'KE-VOLUME' /* While early infrastructure creates manifest dependencies, an approach that prioritizes small systems with high technological maturity can establish early operational knowledge. These early systems can support initial Moon Base elements while larger power, mobility, and logistics systems or those with lower technology readiness are matured, enabling scaling up. */
        comment <'N-OD-BUILDUP'> 'Operational domain buildup order' about 'OD-1', 'OD-2', 'OD-3', 'OD-4', 'OD-5', 'OD-6' /* The order in which the domains are listed (surface access and cargo delivery, communications, power, mobility, logistics, habitation) mirrors the order in which they are necessary to build the Moon Base. Each domain has extensive connectivity to every other domain. */
        comment <'N-OD1-ENABLES'> 'Surface access enables all subsequent domains' about 'OD-1' /* All Moon Base activities rely on surface access (and communications). Carrier for enable links from OD-1. */
        comment <'N-OD2-ENABLES'> 'Communications enables all subsequent domains' about 'OD-2' /* All Moon Base activities rely on (surface access and) communications. Carrier for enable links from OD-2. */
        comment <'N-OD3-ENABLES'> 'Power enables subsequent infrastructure' about 'OD-3' /* Power and mobility enable subsequent infrastructure: moving assets into place and providing power to them; then logistics and habitable volumes follow as human missions expand. Carrier for enable links from OD-3. */
        comment <'N-OD4-ENABLES'> 'Mobility enables power and logistics' about 'OD-4' /* Mobility is a key enabler for power and logistics, and with power enables subsequent infrastructure by moving assets into place. Carrier for enable links from OD-4. */
    }
}
