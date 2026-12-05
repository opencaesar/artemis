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
    private import Traces::*;

    // ElementClass (11)
    abstract part def <'EC-CT'> 'Cargo Transport' :> ElementClass {
        doc /* The cargo transport element class aggregates elements whose primary functional purpose is the delivery of infrastructure, logistics, and other payloads. Destinations can include orbital regimes, planetary surfaces, and other deep space locations. Composite systems can include landers, space tugs, transfer vehicles, and other transportation systems not primarily on the surface of other planetary bodies. */
        attribute :>> source = "Vol 00 Element Classes";
        #ParametersOfInterestMetadata::MeasureOfPerformance attribute landedMass : ISQ::MassValue;
        #ParametersOfInterestMetadata::MeasureOfPerformance attribute deliveredMass : ISQ::MassValue;
    }
    abstract part def <'EC-CPNT'> 'Communications and PNT' :> ElementClass {
        doc /* Communications and Positioning, Navigation, and Timing.

The communications and positioning, navigation, and timing element class aggregates elements whose primary functional purpose is the transmission of data and commands or the dissemination of positioning, navigation, and timing information. Composite systems can include ground antennas, integrated networks, communications relays, surface infrastructure, navigation constellations, and more. */
        attribute :>> source = "Vol 00 Element Classes";
        #ParametersOfInterestMetadata::MeasureOfPerformance attribute offSurfaceCapacityMbps : ScalarValues::Real;
        #ParametersOfInterestMetadata::MeasureOfPerformance attribute surfaceTerminals : ScalarValues::Integer;
        #ParametersOfInterestMetadata::MeasureOfPerformance attribute usersPerTerminal : ScalarValues::Integer;
    }
    abstract part def <'EC-CM'> 'Crewed Mobility' :> ElementClass {
        doc /* The crewed mobility element class aggregates elements whose primary functional purpose is enabling crew traverse across the surface of extraterrestrial bodies like the Moon and Mars. Composite systems include rovers with a variety of disparate capabilities for range, slope, speed, and more. Systems included in this element class may also provide supplemental cargo mobility or utilization functions during uncrewed periods. */
        attribute :>> source = "Vol 00 Element Classes";
    }
    abstract part def <'EC-CRT'> 'Crewed Transport' :> ElementClass {
        doc /* The crewed transport element class aggregates elements whose primary functional purpose is the delivery of crew to orbital regimes, planetary surfaces, and other deep space locations. Composite systems can include landers, transfer vehicles, launch vehicles and other transportation vehicles designed specifically for crew. */
        attribute :>> source = "Vol 00 Element Classes";
    }
    abstract part def <'EC-EGS'> 'Earth Ground Services' :> ElementClass {
        doc /* The Earth ground services element class aggregates elements whose primary functional purpose is enabling the launch, landing, and recovery of crew, cargo, and exploration systems. It also includes terrestrial facilities for the handling and curation of samples returned from deep space. */
        attribute :>> source = "Vol 00 Element Classes";
    }
    abstract part def <'EC-EVA'> 'Extravehicular Activities' :> ElementClass {
        doc /* The extravehicular activities element class aggregates elements whose primary functional purpose is enabling crew to perform suited utilization in deep space and on the surface of planetary bodies. Composite systems can include EVA suits, tools, and equipment. */
        attribute :>> source = "Vol 00 Element Classes";
    }
    abstract part def <'EC-HAB'> 'Habitation' :> ElementClass {
        doc /* The habitation element class aggregates elements whose primary functional purpose is providing habitable volumes for humans to live in deep space, including in space and on the surface of planetary bodies. Composite systems include dedicated habitation modules, other shirt-sleeve environments in deep space, and pressurized connections between associated volumes, but does not include habitable volumes whose primary purpose is transportation even though those elements can provide architecture-critical habitation functions. Habitation element class systems can be static, emplaced volumes, as well as mobile elements that support prolonged crew habitation (e.g., the Pressurized Rover). */
        attribute :>> source = "Vol 00 Element Classes";
        #ParametersOfInterestMetadata::MeasureOfPerformance attribute crewHabitable : ScalarValues::Integer;
    }
    abstract part def <'EC-LOG'> 'Logistics' :> ElementClass {
        doc /* The logistics element class aggregates elements whose primary functional purpose is packaging, sustaining, and delivering food, water, gasses, clothing, spares, and other supplies. Composite systems can include canisters, crew-portable carriers, pressurized mated carriers, palletized logistics, and more. */
        attribute :>> source = "Vol 00 Element Classes";
        #ParametersOfInterestMetadata::MeasureOfPerformance attribute palletCapacity : ISQ::MassValue;
        #ParametersOfInterestMetadata::MeasureOfPerformance attribute carrierCapacity : ISQ::MassValue;
    }
    abstract part def <'EC-PWR'> 'Power' :> ElementClass {
        doc /* The power element class aggregates elements whose primary functional purpose is the generation, storage, and distribution of electrical power to other elements in the architecture. Composite systems can include power generation assets (e.g., solar panels, nuclear fission reactors), power storage assets (e.g., batteries, fuel cells), and power distribution assets (e.g., cabling, power beaming, power adapters). */
        attribute :>> source = "Vol 00 Element Classes";
        #ParametersOfInterestMetadata::MeasureOfPerformance attribute powerSystems : ScalarValues::Integer;
        #ParametersOfInterestMetadata::MeasureOfPerformance attribute generationPerSystem : ISQ::PowerValue;
        #ParametersOfInterestMetadata::MeasureOfPerformance attribute hibernationDuration : ISQ::DurationValue;
        #ParametersOfInterestMetadata::MeasureOfPerformance attribute distributedPower : ISQ::PowerValue;
        #ParametersOfInterestMetadata::MeasureOfPerformance attribute powerLocations : ScalarValues::Integer;
        #ParametersOfInterestMetadata::MeasureOfPerformance attribute centralPower : ISQ::PowerValue;
    }
    abstract part def <'EC-UM'> 'Uncrewed Mobility' :> ElementClass {
        doc /* The uncrewed mobility element class aggregates elements whose primary functional purpose is the autonomous and telerobotic systems that transport cargo, emplace infrastructure, and conduct reconnaissance on the surface of planetary bodies. Composite systems can include rovers, hoppers, and other mobile elements not designed to directly support crew traverse. */
        attribute :>> source = "Vol 00 Element Classes";
        #ParametersOfInterestMetadata::MeasureOfPerformance attribute relocatedMass : ISQ::MassValue;
        #ParametersOfInterestMetadata::MeasureOfPerformance attribute tripDistance : ISQ::LengthValue;
        #ParametersOfInterestMetadata::MeasureOfPerformance attribute traversableSlope : ISQ::AngularMeasureValue;
    }
    abstract part def <'EC-UTL'> 'Utilization' :> ElementClass {
        doc /* The utilization element class aggregates elements whose primary functional purpose is enabling scientific investigations, technology demonstrations, and activities meant to inspire humanity. Composite systems can include science rovers, sensor packages, experiments, and high-definition cameras meant to engage the public with the excitement of crewed deep space exploration. */
        attribute :>> source = "Vol 00 Element Classes";
    }

    // Element (23)
    part def <'CLPS'> 'Commercial Lunar Payload Services' :> Element, 'EC-CT' {
        doc /* NASA’s Commercial Lunar Payload Services (CLPS) program offers rapid acquisition of lunar delivery services from American companies for payloads that advance science, technology, and exploration capabilities and/or empower commercial development of the Moon. As the Moon Base evolves, CLPS can provide lunar delivery capabilities in addition to those offered by other elements, like the Human-class Delivery Lander. */
        attribute :>> source = "Vol 02";
        attribute :>> volumes = ("02");
    }
    part def <'HDL'> 'Human-Class Delivery Lander' :> Element, 'EC-CT' {
        doc /* The Human-class Delivery Lander (HDL) supports delivery missions to the lunar South Pole region. HDL can deliver a wide range of small to large lunar surface assets as cargo, including cargo that remains integrated with the lander on the lunar surface. HDL also offers offloading capabilities, delivering cargo directly to the lunar surface.
Examples of large cargo include the Pressurized Rover, surface habitation elements, and future surface power elements. HDL can also deliver smaller cargo items, either co-manifested with larger items or as many small items grouped together. */
        attribute :>> source = "Vol 02";
        attribute :>> volumes = ("02");
    }
    part def <'SR1'> 'Space Reactor-1 Freedom' :> Element, 'EC-CT' {
        doc /* Space Reactor-1 Freedom is a pathfinder mission demonstrating nuclear electric propulsion, a key technology of the Mars transit propulsion trade space. The spacecraft will also carry the SkyFall payload: three Mars helicopters evolved from NASA's heritage Ingenuity Mars Helicopter design. */
        attribute :>> source = "Vol 03";
        attribute :>> volumes = ("03");
    }
    part def <'SCAN'> 'Space Communications and Navigation Networks' :> Element, 'EC-CPNT' {
        doc /* The SCaN (Space Communications and Navigation) Program operates and manages the communications and navigation systems that are critical to every NASA mission. Their networks provide critical services to Artemis elements during every phase of Artemis missions. */
        attribute :>> source = "Vol 01, 02, 03";
        attribute :>> volumes = ("01", "02", "03");
    }
    part def <'LCRNS'> 'Lunar Communications Relay and Navigation Systems' :> Element, 'EC-CPNT' {
        attribute :>> source = "Decomposition workbook (not described in volumes)";
    }
    part def <'MTN'> 'Mars Telecommunications Network' :> Element, 'EC-CPNT' {
        doc /* The Mars Telecommunications Network is a next generation system enabling high-bandwidth communications services for users on Mars surface. The mission will support current and future Mars missions, including initial human missions to the Red Planet. NASA has selected Blue Origin to develop the develop the Mars Telecommunications Network. */
        attribute :>> source = "Vol 03";
        attribute :>> volumes = ("03");
    }
    part def <'LTV-HAM'> 'Lunar Terrain Vehicle (High Achievability Mission)' :> Element, 'EC-CM' {
        doc /* These rovers represent lighter, mission-ready initial versions of the Lunar Terrain Vehicle. Deploying multiple LTVs early in Moon Base development will accelerate technology demonstrations, inform site planning, and reduce operational risk ahead of crewed Artemis missions, enabling NASA to characterize terrain hazards, move materials, pre-stage resources, and mature system needs for long-duration lunar exploration. */
        attribute :>> source = "Vol 02";
        attribute :>> volumes = ("02");
    }
    part def <'LTV'> 'Lunar Terrain Vehicle' :> Element, 'EC-CM' {
        doc /* The Lunar Terrain Vehicle (LTV) is an unpressurized rover capable of transporting crew and cargo across the lunar surface. It also supports science, exploration, and operations objectives.
The LTV provides reliable and safe transportation between waypoints for two suited crewmembers and cargo. Cargo can include various payloads, work packages, logistics supplies, science tools, samples, and associated stowage containers. The LTV can be operated autonomously, by teleoperators, or by a single suited crewmember. */
        attribute :>> source = "Vol 02";
        attribute :>> volumes = ("02");
    }
    part def <'HLS'> 'Human Landing System' :> Element, 'EC-CRT' {
        doc /* The Human Landing System is the mode of transportation that will take astronauts to the lunar surface as part of the Artemis program. Partner-provided Human Landing Systems will dock with the Orion Spacecraft in lunar orbit and then descend with crew to the lunar South Pole region. */
        attribute :>> source = "Vol 01, 02";
        attribute :>> volumes = ("01", "02");
    }
    part def <'ORION'> 'Orion Spacecraft' :> Element, 'EC-CRT' {
        doc /* NASA’s Orion spacecraft is carrying humanity to the Moon. Launching atop NASA’s Space Launch System rocket, Orion carries and sustains the crew on Artemis missions to the Moon and returns them safely to Earth. */
        attribute :>> source = "Vol 01";
        attribute :>> volumes = ("01");
    }
    part def <'SLS'> 'Space Launch System' :> Element, 'EC-CRT' {
        doc /* Combining power and capability, NASA’s Space Launch System rocket is part of NASA’s backbone for deep space exploration and Artemis. The Space Launch System is the only rocket that can send Orion, astronauts, and cargo directly to the Moon in a single launch. */
        attribute :>> source = "Vol 01";
        attribute :>> volumes = ("01");
    }
    part def <'EGS'> 'Exploration Ground Systems' :> Element, 'EC-EGS' {
        doc /* Exploration Ground Systems, based at NASA’s Kennedy Space Center in Florida, develops and operates the systems and facilities needed to process, launch, and recover rockets and spacecraft for NASA’s Artemis missions. */
        attribute :>> source = "Vol 01";
        attribute :>> volumes = ("01");
    }
    part def <'XEVAS'> 'Exploration Extravehicular Activity System' :> Element, 'EC-EVA' {
        doc /* The Exploration Extravehicular System element is a next-generation spacesuit designed to support Artemis mission EVAs. Industry partner Axiom Space is developing these suits for NASA. */
        attribute :>> source = "Vol 01, 02";
        attribute :>> volumes = ("01", "02");
    }
    part def <'ISH'> 'Initial Surface Habitat' :> Element, 'EC-HAB' {
        doc /* The initial surface habitat offers expanded exploration capabilities and increases crew size, exploration range, and utilization opportunities. The habitat enables crew EVAs, as well as science and technology utilization during both crewed and uncrewed periods. It supports general habitation functions, such as provisioning medical systems, accommodating utilization hardware, supplying environmental control and life support, and supporting logistics transfer. */
        attribute :>> source = "Vol 02";
        attribute :>> volumes = ("02");
    }
    part def <'PR'> 'Pressurized Rover' :> Element, 'EC-HAB' {
        doc /* The Japan-provided Pressurized Rover is a mobile vehicle designed to support crew habitation, utilization, and operations. The Pressurized Rover provides reliable and safe transportation of two crew members inside a pressurized cabin.
It can support various payloads, work packages, logistics, science tools, samples, and associated stowage containers. The rover can be operated manually by a single crew member from the cabin, remotely by tele-operators on Earth, or via some autonomous operations. The rover can perform extended exploration missions lasting up to 28 days, with up to 14 days between cargo resupplies. */
        attribute :>> source = "Vol 02";
        attribute :>> volumes = ("02");
    }
    part def <'LSCL'> 'Lunar Surface Cargo Lander' :> Element, 'EC-LOG' {
        doc /* The lunar surface cargo lander delivers assets to the Moon, much like the HDL or CLPS elements. However, the anticipated capability of the element is much smaller than HDL, delivering moderate amounts of cargo to the lunar surface.
NASA targets the lunar surface cargo lander for delivery of logistics, utilization, power, communications, and other payloads. The element provides all the services necessary to maintain its cargo from launch vehicle integration through landing on the lunar surface and until cargo offloading or independent operations. */
        attribute :>> source = "Vol 02";
        attribute :>> volumes = ("02");
    }
    part def <'LR1'> 'Lunar Reactor 1' :> Element, 'EC-PWR' {
        doc /* This external power augmentation can supplement onboard solar power systems for existing elements (e.g., for habitation and mobility systems), support expanded exploration activities (e.g., operations during the lunar winter), and enable technology demonstrations with greater power needs (e.g., for in-situ resource utilization). */
        attribute :>> source = "Vol 02";
        attribute :>> volumes = ("02");
    }
    part def <'LUR'> 'Lunar Utility Rover' :> Element, 'EC-UM' {
        doc /* The lunar utility rover is an uncrewed, unpressurized rover that provides cargo and payload mobility, EVA support, and utilization support. It can also transport a moderate amount of cargo (thousands of kg) and will provide power and data interfaces for transported cargo and payloads.  It supports multiple operational modes, including local astronaut control, teleoperated (from Earth), semi-autonomous, and full autonomous control. During crewed expeditions, the rover will support longer traverses and increase available science targets by carrying support cargo. */
        attribute :>> source = "Vol 02";
        attribute :>> volumes = ("02");
    }
    part def <'MOONFALL'> 'MoonFall Drone' :> Element, 'EC-UM' {
        doc /* NASA’s MoonFall mission will help pave the way for Moon Base development by deploying four highly mobile drones to survey the lunar South Pole. Designed to explore one of the most challenging and strategically important regions on the Moon, MoonFall drones will provide valuable data to support future surface operations and site development. */
        attribute :>> source = "Vol 02";
        attribute :>> volumes = ("02");
    }
    part def <'PROSPECT'> 'Prospecting Rover' :> Element, 'EC-UM' {
        doc /* Description TBD */
        attribute :>> source = "Vol 02";
        attribute :>> volumes = ("02");
    }
    part def <'VIPER'> 'Volatiles Investigating Polar Exploration Rover' :> Element, 'EC-UTL' {
        doc /* The Volatiles Investigating Polar Exploration Rover (VIPER) is designed to explore the lunar South Pole in search of ice and other potential resources. Data from the rover could show where the Moon’s ice is most likely to the found and is easiest to access, making VIPER the first-ever resource mapping mission on another celestial body. The first resource maps of the Moon will support the Moon Base in establishing an enduring human presence at the lunar South Pole. */
        attribute :>> source = "Vol 02";
        attribute :>> volumes = ("02");
    }
    part def <'SKYFALL'> 'SkyFall Mars Helicopters' :> Element, 'EC-UTL' {
        doc /* NASA’s SkyFall mission will send three rotorcraft to investigate the geology and climate history of the Red Planet. Equipped with a suite of scientific instruments, these aerial scouts will map hidden ice deposits and analyze weather patterns. The mission will also demonstrate how aerial vehicles can generate wide terrain and subsurface maps to identify safe and resource-rich destinations for future American astronauts venturing to Mars. */
        attribute :>> source = "Vol 03";
        attribute :>> volumes = ("03");
    }
    part def <'UPE'> 'Utilization Payloads and Equipment' :> Element, 'EC-UTL' {
        doc /* Items primarily in support of and attributed to utilization objectives. */
        attribute :>> source = "Vol 01";
        attribute :>> volumes = ("01");
    }

    // ElementConfiguration (2)
    part def <'HLS-INITIAL'> 'HLS Initial' :> ElementConfiguration, 'HLS' {
        doc /* Phase-specific configuration of the Human Landing System. */
        attribute :>> source = "Decomposition workbook allocation sheets";
    }
    part def <'HLS-SUSTAINED'> 'HLS Sustained' :> ElementConfiguration, 'HLS' {
        doc /* Phase-specific configuration of the Human Landing System. */
        attribute :>> source = "Decomposition workbook allocation sheets";
    }

    // DesignImplementation (10)
    part def <'DI-BLUE-MOON'> 'Blue Moon' :> DesignImplementation {
        attribute :>> source = "Vol 01 Design Implementations";
        attribute :>> vendor = "Blue Origin";
        allocate 'HLS' to 'DI-BLUE-MOON';
    }
    part def <'DI-STARSHIP'> 'Starship' :> DesignImplementation {
        attribute :>> source = "Vol 01 Design Implementations";
        attribute :>> vendor = "SpaceX";
        allocate 'HLS' to 'DI-STARSHIP';
    }
    part def <'DI-STARSHIP-HDL'> 'Starship HDL' :> DesignImplementation {
        attribute :>> source = "Vol 02 Design Implementations";
        attribute :>> vendor = "SpaceX";
        allocate 'HDL' to 'DI-STARSHIP-HDL';
    }
    part def <'DI-BLUE-MOON-HDL'> 'Blue Moon HDL' :> DesignImplementation {
        attribute :>> source = "Vol 02 Design Implementations";
        attribute :>> vendor = "Blue Origin";
        allocate 'HDL' to 'DI-BLUE-MOON-HDL';
    }
    part def <'DI-CREWED-LUNAR-VEHICLE'> 'Crewed Lunar Vehicle' :> DesignImplementation {
        attribute :>> source = "Vol 02 Design Implementations";
        attribute :>> vendor = "Astrolab";
        allocate 'LTV-HAM' to 'DI-CREWED-LUNAR-VEHICLE';
    }
    part def <'DI-PEGASUS'> 'Pegasus' :> DesignImplementation {
        attribute :>> source = "Vol 02 Design Implementations";
        attribute :>> vendor = "Lunar Outpost";
        allocate 'LTV-HAM' to 'DI-PEGASUS';
    }
    part def <'DI-STARSHIP-HLS'> 'Starship HLS' :> DesignImplementation {
        attribute :>> source = "Vol 02 Design Implementations";
        attribute :>> vendor = "SpaceX";
        allocate 'HLS' to 'DI-STARSHIP-HLS';
    }
    part def <'DI-BLUE-MOON-HLS'> 'Blue Moon HLS' :> DesignImplementation {
        attribute :>> source = "Vol 02 Design Implementations";
        attribute :>> vendor = "Blue Origin";
        allocate 'HLS' to 'DI-BLUE-MOON-HLS';
    }
    part def <'DI-EXTRAVEHICULAR-MOBILITY-UNIT'> 'Extravehicular Mobility Unit' :> DesignImplementation {
        attribute :>> source = "Vol 02 Design Implementations";
        attribute :>> vendor = "Axiom Space";
        allocate 'XEVAS' to 'DI-EXTRAVEHICULAR-MOBILITY-UNIT';
    }
    part def <'DI-LUNAR-CRUISER'> 'Lunar Cruiser' :> DesignImplementation {
        attribute :>> source = "Vol 02 Design Implementations";
        attribute :>> vendor = "Japan Aerospace Exploration Agency";
        allocate 'PR' to 'DI-LUNAR-CRUISER';
    }

}
