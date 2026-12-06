package Elements {
    private import SEMethod::*;
    private import ADDTailoring::*;
    private import StakeholderExpectations::*;
    private import Taxonomy::*;
    private import ConOps::*;
    private import Functions::*;
    private import Gaps::*;
    private import Decisions::*;
    private import Discrepancies::*;
    private import Judgments::*;
    private import Traces::*;
    private import Campaigns::*;
    private import OperationalVision::*;
    private import Strategy::*;

    abstract part def <'EC-CT'> 'Cargo Transport' :> ElementClass {
        doc /* The cargo transport element class aggregates elements whose primary functional purpose is the delivery of infrastructure, logistics, and other payloads. Destinations can include orbital regimes, planetary surfaces, and other deep space locations. Composite systems can include landers, space tugs, transfer vehicles, and other transportation systems not primarily on the surface of other planetary bodies. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Element Classes"; }
        doc /* For the Moon Base, cargo transport elements and assets deliver infrastructure, logistics, and other payloads with increasing frequency and total mass. This is an essential capability for enabling any Moon Base capability; cargo landers form the backbone of the surface access and cargo delivery capability domain. As the Moon Base evolves, this element class can grow to include additional transportation systems, more frequent missions, and larger masses. */
        doc /* For the Humans to Mars segment, the cargo transport element class also offers opportunities to advance new or innovative propulsion techniques, enabling features of the crewed transportation architecture. */
    }
    abstract part def <'EC-CPNT'> 'Communications and PNT' :> ElementClass {
        doc /* Communications and Positioning, Navigation, and Timing.

The communications and positioning, navigation, and timing element class aggregates elements whose primary functional purpose is the transmission of data and commands or the dissemination of positioning, navigation, and timing information. Composite systems can include ground antennas, integrated networks, communications relays, surface infrastructure, navigation constellations, and more. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Element Classes"; }
        doc /* The communications, positioning, navigation, and timing element class includes the networks and systems that enable communication and data exchange between Moon Base users on the surface, in cislunar space, and on Earth. It enables the operations described in the communications and PNT operational domain. Nearly every Moon Base element and asset is a user of communications and positioning, navigation, and timing. */
        doc /* Artemis users rely on communications and positioning, navigation, and timing (C&PNT) services provided through a combination of elements on Earth, in lunar orbit, and demonstrations of systems on the lunar surface. */
        doc /* For the Humans to Mars segment, the C&PNT class enables communications and data exchange between local users at Mars and between Mars assets and Earth, and provides PNT data for navigation on and around Mars. */
    }
    abstract part def <'EC-CM'> 'Crewed Mobility' :> ElementClass {
        doc /* The crewed mobility element class aggregates elements whose primary functional purpose is enabling crew traverse across the surface of extraterrestrial bodies like the Moon and Mars. Composite systems include rovers with a variety of disparate capabilities for range, slope, speed, and more. Systems included in this element class may also provide supplemental cargo mobility or utilization functions during uncrewed periods. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Element Classes"; }
        doc /* The crewed mobility element class includes the systems that enable astronauts to move around, within, and beyond the Moon Base. Early systems, like the initial Lunar Terrain Vehicle, will provide basic mobility capabilities, with future systems expanding range and capacity to enable more ambitious exploration. Future iterations of mobility systems can increase capabilities and respond to emergent needs identified by early Moon Base operations. */
        doc /* Crewed mobility aggregates rovers enabling traverses across the Mars surface, designed for the Mars environment including Martian dust and dust storms. No Mars elements are formally instantiated for this class. */
    }
    abstract part def <'EC-CRT'> 'Crewed Transport' :> ElementClass {
        doc /* The crewed transport element class aggregates elements whose primary functional purpose is the delivery of crew to orbital regimes, planetary surfaces, and other deep space locations. Composite systems can include landers, transfer vehicles, launch vehicles and other transportation vehicles designed specifically for crew. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Element Classes"; }
        doc /* The Artemis program provides transportation to and from the Moon Base. The Human Landing System is also captured here, as it provides important functions on the surface during Moon Base operations. */
        doc /* Crewed transport aggregates vehicles delivering crew from Earth to Mars vicinity and from Mars vicinity to the surface; it depends heavily on the outcomes of Mars definition tasks defining propulsion and entry, descent and landing technologies. No Mars elements are formally instantiated for this class. */
    }
    abstract part def <'EC-EGS'> 'Earth Ground Services' :> ElementClass {
        doc /* The Earth ground services element class aggregates elements whose primary functional purpose is enabling the launch, landing, and recovery of crew, cargo, and exploration systems. It also includes terrestrial facilities for the handling and curation of samples returned from deep space. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Element Classes"; }
        doc /* For the Moon Base, the Earth ground services element class includes all of the systems that enable launch, landing, and recovery, including future sample return handling and curation facilities and command centers, as well as commercial services. As exploration and Moon Base operations expand, this element class can evolve to support additional launch capacity, more frequent recovery, refurbishment of reusable systems, and handling of sensitive materials (e.g., nuclear reactor fuel). */
        doc /* Earth ground services enable launch, landing and recovery of Mars crew, cargo and systems, possibly including ground systems for nuclear propulsion and planetary protection for landing and recovery, and terrestrial facilities for handling and curation of samples returned from Mars. No Mars elements are formally instantiated for this class. */
    }
    abstract part def <'EC-EVA'> 'Extravehicular Activities' :> ElementClass {
        doc /* The extravehicular activities element class aggregates elements whose primary functional purpose is enabling crew to perform suited utilization in deep space and on the surface of planetary bodies. Composite systems can include EVA suits, tools, and equipment. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Element Classes"; }
        doc /* For the Moon Base, the extravehicular activities element class includes the systems that enable astronauts to conduct EVAs and Moonwalks: space suits, tools, and equipment. As the Moon Base evolves, NASA can procure additional systems to continue to enhance EVA capabilities and maximize exploration returns. */
        doc /* Extravehicular activities aggregate suits, tools and equipment for EVAs en route to, in the vicinity of, on, and returning from Mars, supporting utilization, maintenance, logistics and more; Mars surface suits must address Martian dust and dust storms. No Mars elements are formally instantiated for this class. */
    }
    abstract part def <'EC-HAB'> 'Habitation' :> ElementClass {
        doc /* The habitation element class aggregates elements whose primary functional purpose is providing habitable volumes for humans to live in deep space, including in space and on the surface of planetary bodies. Composite systems include dedicated habitation modules, other shirt-sleeve environments in deep space, and pressurized connections between associated volumes, but does not include habitable volumes whose primary purpose is transportation even though those elements can provide architecture-critical habitation functions. Habitation element class systems can be static, emplaced volumes, as well as mobile elements that support prolonged crew habitation (e.g., the Pressurized Rover). */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Element Classes"; }
        doc /* For the Moon Base, the habitation element class provides habitable volumes for crew to live and work on the Moon. Initial systems like the Pressurized Rover will provide small-scale habitation, but as the Moon Base evolves, additional modular habitats will add scalable volume, enabling more crew, longer mission durations, modular logistics capabilities, and increasing intravehicular activities. */
        doc /* Habitation aggregates habitable volumes for journeying to and living on Mars: modules attached to the crewed transportation system, in Mars orbit or at surface sites, and possibly mobile shirt-sleeve environments. No Mars elements are formally instantiated for this class. */
    }
    abstract part def <'EC-LOG'> 'Logistics' :> ElementClass {
        doc /* The logistics element class aggregates elements whose primary functional purpose is packaging, sustaining, and delivering food, water, gasses, clothing, spares, and other supplies. Composite systems can include canisters, crew-portable carriers, pressurized mated carriers, palletized logistics, and more. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Element Classes"; }
        doc /* Logistics (food, water, gasses, clothing, and other supplies) are essential for sustaining crewed missions to the Moon Base. The logistics element class includes the systems that package, sustain, and deliver logistics to the Moon Base. As the Moon Base grows to accommodate more crew and longer mission durations, logistics capabilities scale up to include regular deliveries, larger masses, and more robust containers and packaging. */
        doc /* Logistics aggregates systems packaging, sustaining and delivering food, water, gases, clothing, spares and other supplies; unique Mars considerations include emplacing logistics before crew and extended logistics conditioning. No Mars elements are formally instantiated for this class. */
    }
    abstract part def <'EC-PWR'> 'Power' :> ElementClass {
        doc /* The power element class aggregates elements whose primary functional purpose is the generation, storage, and distribution of electrical power to other elements in the architecture. Composite systems can include power generation assets (e.g., solar panels, nuclear fission reactors), power storage assets (e.g., batteries, fuel cells), and power distribution assets (e.g., cabling, power beaming, power adapters). */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Element Classes"; }
        doc /* The Moon Base power grid generates, stores, and distributes power among many different systems; the power element class includes all of the systems that enable this capability. Initial Moon Base systems are self-sufficient from a power perspective, with additional power capabilities including thermal management and survive-the-night systems. As the Moon Base grows, power systems will scale up to provide external power augmentation to other systems (e.g., powering habitats and recharging mobility systems). */
    }
    abstract part def <'EC-UM'> 'Uncrewed Mobility' :> ElementClass {
        doc /* The uncrewed mobility element class aggregates elements whose primary functional purpose is the autonomous and telerobotic systems that transport cargo, emplace infrastructure, and conduct reconnaissance on the surface of planetary bodies. Composite systems can include rovers, hoppers, and other mobile elements not designed to directly support crew traverse. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Element Classes"; }
        doc /* For the Moon Base, the uncrewed mobility element class includes the autonomous and robotic mobility systems that transport cargo on the surface, emplace infrastructure, and conduct reconnaissance. Initial systems provide basic mobility and enable NASA to characterize the local environment. As other capabilities scale up, uncrewed mobility systems will transport more mass for longer distances and enable an increasing diversity of operations. */
    }
    abstract part def <'EC-UTL'> 'Utilization' :> ElementClass {
        doc /* The utilization element class aggregates elements whose primary functional purpose is enabling scientific investigations, technology demonstrations, and activities meant to inspire humanity. Composite systems can include science rovers, sensor packages, experiments, and high-definition cameras meant to engage the public with the excitement of crewed deep space exploration. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Element Classes"; }
        doc /* For the Moon Base, the utilization element class includes the many systems and assets that enable utilization: scientific investigations, technology demonstrations, knowledge gathering, and inspiration activities. The Moon Base will conduct utilization activities constantly, during both crewed and uncrewed periods. */
        doc /* For the Artemis campaign, the utilization payloads and equipment element class includes the elements, tools, and resources crewmembers will use to conduct scientific investigations, technology demonstrations, and inspiration and outreach activities on the lunar surface and in space. It represents a wide variety of individual assets as a single category, as the full list is highly dynamic. */
        doc /* For the Humans to Mars segment, the utilization element class aggregates Mars architecture systems enabling scientific investigations, technology demonstrations, and activities meant to inspire humanity. */
    }

    part def <'CLPS'> 'Commercial Lunar Payload Services' :> Element, 'EC-CT' {
        doc /* NASA’s Commercial Lunar Payload Services (CLPS) program offers rapid acquisition of lunar delivery services from American companies for payloads that advance science, technology, and exploration capabilities and/or empower commercial development of the Moon. As the Moon Base evolves, CLPS can provide lunar delivery capabilities in addition to those offered by other elements, like the Human-class Delivery Lander. */
        @Source { document = "ADD Volume 02 - Moon Base"; }
    }
    part def <'HDL'> 'Human-Class Delivery Lander' :> Element, 'EC-CT' {
        doc /* The Human-class Delivery Lander (HDL) supports delivery missions to the lunar South Pole region. HDL can deliver a wide range of small to large lunar surface assets as cargo, including cargo that remains integrated with the lander on the lunar surface. HDL also offers offloading capabilities, delivering cargo directly to the lunar surface.
Examples of large cargo include the Pressurized Rover, surface habitation elements, and future surface power elements. HDL can also deliver smaller cargo items, either co-manifested with larger items or as many small items grouped together. */
        @Source { document = "ADD Volume 02 - Moon Base"; }
        doc /* The Artemis program office also manages development of the Human-class Delivery Landers, uncrewed cargo delivery systems detailed in the Moon Base volume. */
    }
    part def <'SR1'> 'Space Reactor-1 Freedom' :> Element, 'EC-CT' {
        doc /* Space Reactor-1 Freedom is a pathfinder mission demonstrating nuclear electric propulsion, a key technology of the Mars transit propulsion trade space. The spacecraft will also carry the SkyFall payload: three Mars helicopters evolved from NASA's heritage Ingenuity Mars Helicopter design. */
        @Source { document = "ADD Volume 03 - Mars"; }
        ref part : 'SKYFALL';
    }
    part def <'SCAN'> 'Space Communications and Navigation Networks' :> Element, 'EC-CPNT' {
        doc /* The SCaN (Space Communications and Navigation) Program operates and manages the communications and navigation systems that are critical to every NASA mission. Their networks provide critical services to Artemis elements during every phase of Artemis missions. */
        @Source { document = ("ADD Volume 01 - Artemis", "ADD Volume 02 - Moon Base", "ADD Volume 03 - Mars"); }
    }
    part def <'LCRNS'> 'Lunar Communications Relay and Navigation Systems' :> Element, 'EC-CPNT' {
        @Source { document = "ADD Volume 01 - Artemis"; }
    }
    part def <'MTN'> 'Mars Telecommunications Network' :> Element, 'EC-CPNT' {
        doc /* The Mars Telecommunications Network is a next generation system enabling high-bandwidth communications services for users on Mars surface. The mission will support current and future Mars missions, including initial human missions to the Red Planet. NASA has selected Blue Origin to develop the develop the Mars Telecommunications Network. */
        @Source { document = "ADD Volume 03 - Mars"; }
        doc /* NASA has selected Blue Origin to develop the Mars Telecommunications Network, a next generation system enabling high-bandwidth communications for users on the Mars surface, supporting current and future Mars missions including initial human missions. */
    }
    part def <'LTV-HAM'> 'Lunar Terrain Vehicle (High Achievability Mission)' :> Element, 'EC-CM' {
        doc /* These rovers represent lighter, mission-ready initial versions of the Lunar Terrain Vehicle. Deploying multiple LTVs early in Moon Base development will accelerate technology demonstrations, inform site planning, and reduce operational risk ahead of crewed Artemis missions, enabling NASA to characterize terrain hazards, move materials, pre-stage resources, and mature system needs for long-duration lunar exploration. */
        @Source { document = "ADD Volume 02 - Moon Base"; }
    }
    part def <'LTV'> 'Lunar Terrain Vehicle' :> Element, 'EC-CM' {
        doc /* The Lunar Terrain Vehicle (LTV) is an unpressurized rover capable of transporting crew and cargo across the lunar surface. It also supports science, exploration, and operations objectives.
The LTV provides reliable and safe transportation between waypoints for two suited crewmembers and cargo. Cargo can include various payloads, work packages, logistics supplies, science tools, samples, and associated stowage containers. The LTV can be operated autonomously, by teleoperators, or by a single suited crewmember. */
        @Source { document = "ADD Volume 02 - Moon Base"; }
    }
    part def <'HLS'> 'Human Landing System' :> Element, 'EC-CRT' {
        doc /* The Human Landing System is the mode of transportation that will take astronauts to the lunar surface as part of the Artemis program. Partner-provided Human Landing Systems will dock with the Orion Spacecraft in lunar orbit and then descend with crew to the lunar South Pole region. */
        @Source { document = ("ADD Volume 01 - Artemis", "ADD Volume 02 - Moon Base"); }
        doc /* The Human Landing System transports crew members, support payloads, cargo, and logistics between a crew staging vehicle orbiting the Moon (e.g., Orion) and the lunar surface. On the surface, HLS offers a habitable volume, consumables, and other features that enable crew surface stays and lunar surface EVAs. HLS also accommodates utilization payloads inside the cabin and attached to its exterior. Specific HLS capabilities depend on the design implementation approach of its commercial provider. */
        doc /* The Human Landing System is an Artemis element, but provides important functionality for Moon Base operations. */
    }
    part def <'ORION'> 'Orion Spacecraft' :> Element, 'EC-CRT' {
        doc /* NASA’s Orion spacecraft is carrying humanity to the Moon. Launching atop NASA’s Space Launch System rocket, Orion carries and sustains the crew on Artemis missions to the Moon and returns them safely to Earth. */
        @Source { document = "ADD Volume 01 - Artemis"; }
    }
    part def <'SLS'> 'Space Launch System' :> Element, 'EC-CRT' {
        doc /* Combining power and capability, NASA’s Space Launch System rocket is part of NASA’s backbone for deep space exploration and Artemis. The Space Launch System is the only rocket that can send Orion, astronauts, and cargo directly to the Moon in a single launch. */
        @Source { document = "ADD Volume 01 - Artemis"; }
        doc /* The Space Launch System architecture enables NASA to deliver supplemental payloads to a variety of cislunar locations, including CubeSats developed by NASA, industry or international partners. Artemis science also includes human research by astronauts on Orion and investigations enabled by other Orion payloads. */
    }
    part def <'EGS'> 'Exploration Ground Systems' :> Element, 'EC-EGS' {
        doc /* Exploration Ground Systems, based at NASA’s Kennedy Space Center in Florida, develops and operates the systems and facilities needed to process, launch, and recover rockets and spacecraft for NASA’s Artemis missions. */
        @Source { document = "ADD Volume 01 - Artemis"; }
    }
    part def <'XEVAS'> 'Exploration Extravehicular Activity System' :> Element, 'EC-EVA' {
        doc /* The Exploration Extravehicular System element is a next-generation spacesuit designed to support Artemis mission EVAs. Industry partner Axiom Space is developing these suits for NASA. */
        @Source { document = ("ADD Volume 01 - Artemis", "ADD Volume 02 - Moon Base"); }
        doc /* The Exploration Extravehicular Activity (xEVA) System is a next-generation spacesuit that allows crew members to perform extravehicular exploration, research, construction, servicing, repairs, and utilization on the lunar surface. It includes a portable life support system and maximizes mobility and freedom of movement. The suit enables traverse and utilization activities, which may include augmentation by robotic systems and rovers. The xEVA System includes suits, tools, and vehicle interface equipment. */
        doc /* Industry partner Axiom Space is developing the Exploration Extravehicular System suits for NASA. The xEVA System includes suits, tools and vehicle interface equipment and a portable life support system; NASA could procure suits from different vendors or include upgrades. */
    }
    part def <'ISH'> 'Initial Surface Habitat' :> Element, 'EC-HAB' {
        doc /* The initial surface habitat offers expanded exploration capabilities and increases crew size, exploration range, and utilization opportunities. The habitat enables crew EVAs, as well as science and technology utilization during both crewed and uncrewed periods. It supports general habitation functions, such as provisioning medical systems, accommodating utilization hardware, supplying environmental control and life support, and supporting logistics transfer. */
        @Source { document = "ADD Volume 02 - Moon Base"; }
    }
    part def <'PR'> 'Pressurized Rover' :> Element, 'EC-HAB' {
        doc /* The Japan-provided Pressurized Rover is a mobile vehicle designed to support crew habitation, utilization, and operations. The Pressurized Rover provides reliable and safe transportation of two crew members inside a pressurized cabin.
It can support various payloads, work packages, logistics, science tools, samples, and associated stowage containers. The rover can be operated manually by a single crew member from the cabin, remotely by tele-operators on Earth, or via some autonomous operations. The rover can perform extended exploration missions lasting up to 28 days, with up to 14 days between cargo resupplies. */
        @Source { document = "ADD Volume 02 - Moon Base"; }
    }
    part def <'LSCL'> 'Lunar Surface Cargo Lander' :> Element, 'EC-LOG' {
        doc /* The lunar surface cargo lander delivers assets to the Moon, much like the HDL or CLPS elements. However, the anticipated capability of the element is much smaller than HDL, delivering moderate amounts of cargo to the lunar surface.
NASA targets the lunar surface cargo lander for delivery of logistics, utilization, power, communications, and other payloads. The element provides all the services necessary to maintain its cargo from launch vehicle integration through landing on the lunar surface and until cargo offloading or independent operations. */
        @Source { document = "ADD Volume 02 - Moon Base"; }
    }
    part def <'LR1'> 'Lunar Reactor 1' :> Element, 'EC-PWR' {
        doc /* This external power augmentation can supplement onboard solar power systems for existing elements (e.g., for habitation and mobility systems), support expanded exploration activities (e.g., operations during the lunar winter), and enable technology demonstrations with greater power needs (e.g., for in-situ resource utilization). */
        @Source { document = "ADD Volume 02 - Moon Base"; }
    }
    part def <'LUR'> 'Lunar Utility Rover' :> Element, 'EC-UM' {
        doc /* The lunar utility rover is an uncrewed, unpressurized rover that provides cargo and payload mobility, EVA support, and utilization support. It can also transport a moderate amount of cargo (thousands of kg) and will provide power and data interfaces for transported cargo and payloads.  It supports multiple operational modes, including local astronaut control, teleoperated (from Earth), semi-autonomous, and full autonomous control. During crewed expeditions, the rover will support longer traverses and increase available science targets by carrying support cargo. */
        @Source { document = "ADD Volume 02 - Moon Base"; }
    }
    part def <'MOONFALL'> 'MoonFall Drone' :> Element, 'EC-UM' {
        doc /* NASA’s MoonFall mission will help pave the way for Moon Base development by deploying four highly mobile drones to survey the lunar South Pole. Designed to explore one of the most challenging and strategically important regions on the Moon, MoonFall drones will provide valuable data to support future surface operations and site development. */
        @Source { document = "ADD Volume 02 - Moon Base"; }
    }
    part def <'PROSPECT'> 'Prospecting Rover' :> Element, 'EC-UM' {
        doc /* Description TBD */
        @Source { document = "ADD Volume 02 - Moon Base"; }
    }
    part def <'VIPER'> 'Volatiles Investigating Polar Exploration Rover' :> Element, 'EC-UTL' {
        doc /* The Volatiles Investigating Polar Exploration Rover (VIPER) is designed to explore the lunar South Pole in search of ice and other potential resources. Data from the rover could show where the Moon’s ice is most likely to the found and is easiest to access, making VIPER the first-ever resource mapping mission on another celestial body. The first resource maps of the Moon will support the Moon Base in establishing an enduring human presence at the lunar South Pole. */
        @Source { document = "ADD Volume 02 - Moon Base"; }
    }
    part def <'SKYFALL'> 'SkyFall Mars Helicopters' :> Element, 'EC-UTL' {
        doc /* NASA’s SkyFall mission will send three rotorcraft to investigate the geology and climate history of the Red Planet. Equipped with a suite of scientific instruments, these aerial scouts will map hidden ice deposits and analyze weather patterns. The mission will also demonstrate how aerial vehicles can generate wide terrain and subsurface maps to identify safe and resource-rich destinations for future American astronauts venturing to Mars. */
        @Source { document = "ADD Volume 03 - Mars"; }
    }
    part def <'UPE'> 'Utilization Payloads and Equipment' :> Element, 'EC-UTL' {
        doc /* Items primarily in support of and attributed to utilization objectives. */
        @Source { document = "ADD Volume 01 - Artemis"; }
    }

    part def <'HLS-INITIAL'> 'HLS Initial' :> ElementConfiguration, 'HLS' {
        doc /* Phase-specific configuration of the Human Landing System. */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "allocation sheets"; }
    }
    part def <'HLS-SUSTAINED'> 'HLS Sustained' :> ElementConfiguration, 'HLS' {
        doc /* Phase-specific configuration of the Human Landing System. */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "allocation sheets"; }
    }

    part def <'DI-BLUE-MOON'> 'Blue Moon' :> DesignImplementation {
        @Source { document = "ADD Volume 01 - Artemis"; section = "Design Implementations"; }
        attribute :>> vendor = "Blue Origin";
        allocate 'HLS' to 'DI-BLUE-MOON';
    }
    part def <'DI-STARSHIP'> 'Starship' :> DesignImplementation {
        @Source { document = "ADD Volume 01 - Artemis"; section = "Design Implementations"; }
        attribute :>> vendor = "SpaceX";
        allocate 'HLS' to 'DI-STARSHIP';
    }
    part def <'DI-STARSHIP-HDL'> 'Starship HDL' :> DesignImplementation {
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Design Implementations"; }
        attribute :>> vendor = "SpaceX";
        allocate 'HDL' to 'DI-STARSHIP-HDL';
    }
    part def <'DI-BLUE-MOON-HDL'> 'Blue Moon HDL' :> DesignImplementation {
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Design Implementations"; }
        attribute :>> vendor = "Blue Origin";
        allocate 'HDL' to 'DI-BLUE-MOON-HDL';
    }
    part def <'DI-CREWED-LUNAR-VEHICLE'> 'Crewed Lunar Vehicle' :> DesignImplementation {
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Design Implementations"; }
        attribute :>> vendor = "Astrolab";
        allocate 'LTV-HAM' to 'DI-CREWED-LUNAR-VEHICLE';
    }
    part def <'DI-PEGASUS'> 'Pegasus' :> DesignImplementation {
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Design Implementations"; }
        attribute :>> vendor = "Lunar Outpost";
        allocate 'LTV-HAM' to 'DI-PEGASUS';
    }
    part def <'DI-STARSHIP-HLS'> 'Starship HLS' :> DesignImplementation {
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Design Implementations"; }
        attribute :>> vendor = "SpaceX";
        allocate 'HLS' to 'DI-STARSHIP-HLS';
    }
    part def <'DI-BLUE-MOON-HLS'> 'Blue Moon HLS' :> DesignImplementation {
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Design Implementations"; }
        attribute :>> vendor = "Blue Origin";
        allocate 'HLS' to 'DI-BLUE-MOON-HLS';
    }
    part def <'DI-EXTRAVEHICULAR-MOBILITY-UNIT'> 'Extravehicular Mobility Unit' :> DesignImplementation {
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Design Implementations"; }
        attribute :>> vendor = "Axiom Space";
        allocate 'XEVAS' to 'DI-EXTRAVEHICULAR-MOBILITY-UNIT';
    }
    part def <'DI-LUNAR-CRUISER'> 'Lunar Cruiser' :> DesignImplementation {
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Design Implementations"; }
        attribute :>> vendor = "Japan Aerospace Exploration Agency";
        allocate 'PR' to 'DI-LUNAR-CRUISER';
    }

}
