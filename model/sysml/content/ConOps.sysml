package ConOps {
    private import SEMethod::*;
    private import ADDTailoring::*;
    private import StakeholderExpectations::*;
    private import Taxonomy::*;
    private import Functions::*;
    private import Elements::*;
    private import Gaps::*;
    private import Decisions::*;
    private import Discrepancies::*;
    private import Traces::*;
    private import FunctionAllocations::*;

    // UseCase (135)
    use case def 'UC-T-101 L' :> UseCase {
        doc /* Transportation of crew from Earth to cislunar space */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-T-102 L' :> UseCase {
        doc /* Staging of crewed lunar surface missions from cislunar space */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-T-105 L' :> UseCase {
        doc /* Transportation of crew between cislunar space and lunar south pole region landing sites */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-T-106 L' :> UseCase {
        doc /* Transportation of crew from cislunar space to distributed landing sites outside of the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-T-107 L' :> UseCase {
        doc /* Transportation of crew from the lunar surface to cislunar space */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-T-108 L' :> UseCase {
        doc /* Transportation of crew from cislunar space to Earth */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-T-201 L' :> UseCase {
        doc /* Transportation of small cargo from Earth to distributed locations outside of the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-T-202 L' :> UseCase {
        doc /* Transportation of large cargo from Earth to the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-T-203 L' :> UseCase {
        doc /* Transportation of cargo from cislunar space to Earth */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-T-204 L' :> UseCase {
        doc /* Transportation of cargo from the lunar surface to cislunar space */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-T-301 L' :> UseCase {
        doc /* Return of a small amount of unconditioned samples and containers (10s of kg) from the lunar surface to Earth with the samples in sealed sample containers */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-T-302 L' :> UseCase {
        doc /* Return of a large amount of unconditioned samples and containers (100s of kg) from the lunar surface to Earth with the samples in sealed sample containers */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-T-303 L' :> UseCase {
        doc /* Return of a small amount of refrigerated samples and containers (10s of kg) from the lunar surface to Earth with the samples in sealed conditioned sample containers */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-T-304 L' :> UseCase {
        doc /* Return of a large amount of refrigerated samples and containers (100s of kg) from the lunar surface to Earth with the samples in sealed conditioned sample containers */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-T-305 L' :> UseCase {
        doc /* Return of a small amount of frozen samples and containers (10s of kg) from the lunar surface to Earth with the samples in sealed conditioned sample containers */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-T-306 L' :> UseCase {
        doc /* Return of a large amount of frozen samples and containers (100s of kg) from the lunar surface to Earth with the samples in sealed conditioned sample containers */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-T-307 L' :> UseCase {
        doc /* Return of a large amount of cryogenic samples and containers (100s of kg) from the lunar surface to Earth with the samples in sealed conditioned sample containers */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-T-308 L' :> UseCase {
        doc /* Return of a small amount of unconditioned samples and containers (10s of kg) from cislunar space to Earth with the samples in sealed sample containers */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-T-310 L' :> UseCase {
        doc /* Return of a small amount of refrigerated samples and containers (10s of kg) from cislunar space to Earth with the samples in sealed conditioned sample containers */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-T-401 L' :> UseCase {
        doc /* Landing of crew lander(s) at specific pre-defined locations */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-T-402 L' :> UseCase {
        doc /* Landing of cargo lander(s) at specific pre-defined locations */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-T-501 L' :> UseCase {
        doc /* Testing, contingency planning, and edge-case analyses of in-space systems */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-G-101 L' :> UseCase {
        doc /* Ground support on Earth for the launch of large nuclear assets */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-G-201 L' :> UseCase {
        doc /* Delivery of conditioned cargo to curation facilities or other appropriate facilities on Earth after landing, while maintaining scientific integrity of the samples */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-G-202 L' :> UseCase {
        doc /* Delivery of collected samples to curation facilities or other appropriate facilities on Earth, while maintaining scientific integrity of the samples */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-G-301 L' :> UseCase {
        doc /* Provision of advanced geology training, integrated geology and EVA ops training, as well as detailed objective-specific training to astronauts for science activities */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-H-101 L' :> UseCase {
        doc /* Crew habitation of assets on the lunar surface for short-durations (days to weeks) */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-H-102 L' :> UseCase {
        doc /* Crew habitation of assets on the lunar surface for mid-durations (month+) */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-H-105 L' :> UseCase {
        doc /* Reuse of habitation system(s) on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-H-201 L' :> UseCase {
        doc /* Monitoring of system performance and failures during crewed and uncrewed increments in habitats on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-X-101 L' :> UseCase {
        doc /* Medical capabilities on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-X-103 L' :> UseCase {
        doc /* Crew countermeasure capabilities to support the crew for mid-durations (month+) on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-X-201 L' :> UseCase {
        doc /* In-situ crew training on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-X-203 L' :> UseCase {
        doc /* Provision of in-situ training to astronauts for science tasks during mission(s) on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-L-201 L' :> UseCase {
        doc /* Resupply of cargo and management of waste to/from habitable assets on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-L-202 L' :> UseCase {
        doc /* Resupply of cargo and management of waste to/from habitable assets in cislunar space */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-P-101 L' :> UseCase {
        doc /* Power generation and energy storage at south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-P-102 L' :> UseCase {
        doc /* Power generation and energy storage at multiple distributed locations outside of the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-P-301 L' :> UseCase {
        doc /* Power distribution around power generation and energy storage system(s) in the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-P-302 L' :> UseCase {
        doc /* Power distribution from power generation and energy storage system(s) at multiple distributed locations outside of the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-P-501 L' :> UseCase {
        doc /* Continuous power provision to assets during mission critical activities */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-P-502 L' :> UseCase {
        doc /* Continuous power provision to assets in off-nominal conditions */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-M-101 L' :> UseCase {
        doc /* Conduct of crew extravehicular operations on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-M-103 L' :> UseCase {
        doc /* Crew use of tools to assist in performing extravehicular activities, sample collection and suit cleaning */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-M-301 L' :> UseCase {
        doc /* Conduct of crew excursions to locations in sunlit areas and non-PSRs at distributed locations outside of the south pole region around landing site */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-M-302 L' :> UseCase {
        doc /* Conduct of crew excursions to locations around landing site in sunlit areas and non-PSRs in the south pole region */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-M-303 L' :> UseCase {
        doc /* Conduct of crew excursions in PSRs around landing site at the south pole region */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-M-401 L' :> UseCase {
        doc /* Unloading of large cargo on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-M-402 L' :> UseCase {
        doc /* Unloading of small cargo on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-M-601 L' :> UseCase {
        doc /* Demonstration of uncrewed relocation of exploration assets to sites around the lunar south pole region */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-M-602 L' :> UseCase {
        doc /* Demonstration of uncrewed relocation of exploration assets to sites at distributed locations outside of the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-C-101 L' :> UseCase {
        doc /* Communications and data exchange with high bandwidth and high availability between assets on the lunar surface and the Earth */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-C-102 L' :> UseCase {
        doc /* Communications and data exchange with high bandwidth and high availability between assets at a variety of different locations on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-C-103 L' :> UseCase {
        doc /* Communications and data exchange with high bandwidth and high availability between assets in cislunar space and the Earth */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-C-104 L' :> UseCase {
        doc /* Communications and data exchange with high bandwidth and high availability between assets in cislunar space and the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-C-201 L' :> UseCase {
        doc /* Determination of position, navigation, and timing by crew and assets in cislunar space */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-C-202 L' :> UseCase {
        doc /* Determination of position, navigation, and timing by crew and assets at the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-C-203 L' :> UseCase {
        doc /* Crew or robotics utilization of position, navigation, and timing for accurate sample tracking at the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-C-204 L' :> UseCase {
        doc /* Determination of position, navigation, and timing by crew and assets at distributed sites on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-C-205 L' :> UseCase {
        doc /* Crew or robotics utilization of position, navigation, and timing for accurate sample tracking at distributed sites on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-C-206 L' :> UseCase {
        doc /* Determination of position, navigation, and timing by crew and assets at the far side of the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-C-207 L' :> UseCase {
        doc /* Crew or robotics utilization of position, navigation, and timing for accurate sample tracking at the far side on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-D-101 L' :> UseCase {
        doc /* Aggregation and storage of data on the lunar surface until it is able to be transmitted and confirmed received */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-D-201 L' :> UseCase {
        doc /* Storage and local processing of space weather data */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-A-101 L' :> UseCase {
        doc /* Robotic assistance of crew exploration, site surveying, sample and resource locating, documentation, and sample retrieval from PSRs */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-A-103 L' :> UseCase {
        doc /* Robotic support of logistic operations on the lunar surface as necessary */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-A-104 L' :> UseCase {
        doc /* Robotic assistance of crew exploration, site surveying, sample and resource locating, documentation, and sample retrieval from sunlit areas and non-PSRs */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-A-105 L' :> UseCase {
        doc /* Maintenance and repair operations using robotic system(s) on the lunar surface as appropriate */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-A-106 L' :> UseCase {
        doc /* Robotic surveillance of PSRs near potential crewed landing and exploration sites to identify locations of interest */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-A-201 L' :> UseCase {
        doc /* Remote management of robotic system(s) during surface operation as necessary */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-A-301 L' :> UseCase {
        doc /* Safe and effective interaction between crew and autonomous asset(s) */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-A-401 L' :> UseCase {
        doc /* Operation of transportation assets(s) in cislunar space from Earth during uncrewed segments */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-A-402 L' :> UseCase {
        doc /* Operation of transportation assets(s) on the lunar surface from Earth during uncrewed segments */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-I-101 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of ISRU on the lunar surface with long-term remote operation */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-I-102 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of oxygen recovery from lunar regolith */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-I-103 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of water recovery from the lunar regolith in the polar regions */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-I-104 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of water transfer from ISRU production assets to other exploration assets */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-I-105 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of gas transfer from ISRU production assets to other exploration assets */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-I-106 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of operational techniques to recover and refine metals from the lunar regolith */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-I-201 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to autonomous construction demonstration utilization payload(s) on the lunar surface with long-term remote operation */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-I-202 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of autonomous construction techniques, e.g., collection of regolith, processing regolith into feedstock, and regolith construction */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-I-203 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of regolith based additive/subtractive manufacturing techniques */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-I-204 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to advanced manufacturing demonstration on the lunar surface with long-term remote operation */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-101 L' :> UseCase {
        doc /* Orbital survey(s) of lunar surface before, during, and after crew mission */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-102 L' :> UseCase {
        doc /* Robotic surveillance of potential crewed landing and exploration sites in sunlit areas and non-PSRs in the south pole region on the lunar surface to identify locations of interest */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-103 L' :> UseCase {
        doc /* Crew identification of surface samples in sunlit areas and non-PSRs in the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-104 L' :> UseCase {
        doc /* Crew identification of surface samples in PSRs */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-105 L' :> UseCase {
        doc /* Robotic surveillance of potential crewed landing and exploration sites in sunlit areas and non-PSRs in distributed sites on the lunar surface to identify locations of interest */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-106 L' :> UseCase {
        doc /* Robotic surveillance of potential crewed landing and exploration sites in sunlit areas and non-PSRs on the far side on the lunar surface to identify locations of interest */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-107 L' :> UseCase {
        doc /* Crew identification of surface samples in sunlit areas and non-PSRs in distributed sites on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-108 L' :> UseCase {
        doc /* Crew identification of surface samples in sunlit areas and non-PSRs in the far side on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-201 L' :> UseCase {
        doc /* Intravehicular science and utilization activities on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-204 L' :> UseCase {
        doc /* Setup of utilization payload(s) and/or equipment on the lunar surface with long-term remote operation */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-301 L' :> UseCase {
        doc /* Collection, documentation, and packaging of surface and/or shallow subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and sunlit areas in the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-302 L' :> UseCase {
        doc /* Collection, recovery, and packaging of deep subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and other sunlit areas in the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-303 L' :> UseCase {
        doc /* Collection, recovery, and packaging of surface and/or shallow subsurface samples, maintaining scientific integrity of the samples, from PSRs on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-304 L' :> UseCase {
        doc /* Collection, recovery, and packaging of deep subsurface samples, maintaining scientific integrity of the samples, from PSRs on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-305 L' :> UseCase {
        doc /* Collection, documentation, and packaging of surface and/or shallow subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and sunlit areas in distributed locations on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-306 L' :> UseCase {
        doc /* Collection, documentation, and packaging of surface and/or shallow subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and sunlit areas in the far side on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-307 L' :> UseCase {
        doc /* Collection, recovery, and packaging of deep subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and other sunlit areas in distributed sites on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-308 L' :> UseCase {
        doc /* Collection, recovery, and packaging of deep subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and other sunlit areas in the far side on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-501 L' :> UseCase {
        doc /* Deployment and operation of exploration assets, including utilization payload(s) and/or equipment, related to demonstration of operational techniques to transfer fluid and/or propellant on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-503 L' :> UseCase {
        doc /* Deployment and operation of exploration assets, including utilization payload(s) and/or equipment, related to demonstration of propellant storage for long-durations (year+) in space */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-504 L' :> UseCase {
        doc /* Deployment and operation of exploration assets, including utilization payload(s) and/or equipment, related to demonstration of propellant storage for long-durations (year+) on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-602 L' :> UseCase {
        doc /* Crew conduct of biological science and human research activities on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-603 L' :> UseCase {
        doc /* Crew conduct of biological science and human research activities during crew transit between Earth and cislunar space */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-701 L' :> UseCase {
        doc /* Deployment and operation of utilization payloads and/or equipment related to Impact Chronology on the lunar surface with long-term remote operation */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-702 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to Geologic Processes on the lunar surface with long-term remote operation */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-703 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to Solar System Volatiles on the lunar surface at the south pole region with long-term remote operation */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-704 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to Solar System Volatiles at distributed locations on the lunar surface with long-term remote operation */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-705 L' :> UseCase {
        doc /* Deployment and operation of Heliophysics utilization payload(s) and/or equipment on the lunar surface with long-term remote operation */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-709 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to Magnetotail and Solar Wind on the lunar surface with long-term remote operation */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-710 L' :> UseCase {
        doc /* Deployment and operation of plasma utilization payload(s) on the lunar surface with long-term remote operation */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-711 L' :> UseCase {
        doc /* Deployment and operation of astrophysics and fundamental physics utilization payload(s) and/or equipment on the far side of the lunar surface with long-term remote operation */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-712 L' :> UseCase {
        doc /* Conduct of fundamental physics and astrophysics experiments on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-714 L' :> UseCase {
        doc /* Crew conduct of fundamental physics and astrophysics experiments during crew transit between Earth and cislunar space */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-716 L' :> UseCase {
        doc /* Deployment and operation of physical systems and fundamental physics utilization payload(s) and/or equipment on the lunar surface with long-term remote operation */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-717 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to available resources on the lunar surface at the south pole region with long-term remote operation */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-718 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to available resources at distributed locations on the lunar surface with long-term remote operation */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-719 L' :> UseCase {
        doc /* Monitoring, characterization, and advance warning for natural environmental threats on the lunar surface, e.g., high energy debris, natural radiation level, thermal conditions, plasma environments, and electrostatic charges */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-720 L' :> UseCase {
        doc /* Monitoring, characterization, and advance warning for induced environmental threats on the lunar surface, e.g., induced radiation level, thermal conditions, high-energy debris, contamination, electrostatic, and acoustics */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-723 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to bio-regenerative oxygen and water recovery at assets on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-724 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to reduced gravity materials and processes science experiments, other extreme environments-related research, and associated modeling to support technologies related to support bioregenerative ECLSS */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-725 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to plant growth at assets on the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-726 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of maintenance and repair of asset(s) */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-727 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of equipment recovery from surface asset(s) */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-728 L' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of recovery of excess propellant from surface asset(s) */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-801 L' :> UseCase {
        doc /* Preservation of lunar far side environment to ensure scientific data integrity */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-802 L' :> UseCase {
        doc /* Reduction of blast ejecta to limit the migration of ejecta across the lunar surface */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-803 L' :> UseCase {
        doc /* Reduction of path erosion, dust lofting, and sample contamination */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-804 L' :> UseCase {
        doc /* Limitation of the spread of dust raised by lunar surface operations */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-805 L' :> UseCase {
        doc /* Landing of exploration missions at sites removed from sites of historic significance */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-806 L' :> UseCase {
        doc /* Repurposing of hardware and materials brought to the surface for subsequent missions */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-807 L' :> UseCase {
        doc /* Conduct of end-of-life operations */
        attribute :>> source = "Decomposition workbook: Use Cases CLEAN";
    }
    use case def 'UC-U-723' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to bio-regenerative oxygen and water recovery at assets on the lunar surface */
        attribute :>> source = "Decomposition workbook: Full Decomp";
    }

    // OperationalScenario (1)
    use case def 'CONOPS-ARTEMIS' :> OperationalScenario {
        doc /* Nominal Artemis mission: four crew launch on Orion/SLS, two descend in HLS to the lunar South Pole, return to Earth aboard Orion. */
        attribute :>> title = "Nominal Artemis Mission";
        attribute :>> source = "Vol 01 Operational Vision";
    }

    // ScenarioStep (7)
    action def 'CONOPS-ARTEMIS-1' :> ScenarioStep {
        attribute :>> title = "Launch four crew to Earth orbit aboard Orion atop SLS";
        attribute :>> source = "Vol 01 Operational Vision";
        attribute :>> order = 1;
    }
    action def 'CONOPS-ARTEMIS-2' :> ScenarioStep {
        attribute :>> title = "Rendezvous Orion with the Human Landing System";
        attribute :>> source = "Vol 01 Operational Vision";
        attribute :>> order = 2;
    }
    action def 'CONOPS-ARTEMIS-3' :> ScenarioStep {
        attribute :>> title = "Descend two crew in HLS to a lunar South Pole site";
        attribute :>> source = "Vol 01 Operational Vision";
        attribute :>> order = 3;
    }
    action def 'CONOPS-ARTEMIS-4' :> ScenarioStep {
        attribute :>> title = "Conduct surface EVAs for science, technology, and inspiration";
        attribute :>> source = "Vol 01 Operational Vision";
        attribute :>> order = 4;
    }
    action def 'CONOPS-ARTEMIS-5' :> ScenarioStep {
        attribute :>> title = "Ascend in HLS to lunar orbit and rendezvous with Orion";
        attribute :>> source = "Vol 01 Operational Vision";
        attribute :>> order = 5;
    }
    action def 'CONOPS-ARTEMIS-6' :> ScenarioStep {
        attribute :>> title = "Return crew to Earth aboard Orion";
        attribute :>> source = "Vol 01 Operational Vision";
        attribute :>> order = 6;
    }
    action def 'CONOPS-ARTEMIS-7' :> ScenarioStep {
        attribute :>> title = "Recover crew, samples, and the Orion crew module after splashdown";
        attribute :>> source = "Vol 01 Operational Vision";
        attribute :>> order = 7;
    }

}
