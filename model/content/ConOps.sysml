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
    private import Judgments::*;
    private import Traces::*;
    private import Campaigns::*;
    private import OperationalVision::*;
    private import Strategy::*;

    use case def <'UC-T-101 L'> 'Transportation of crew from Earth to cislunar space' :> UseCase {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'TH-01 L';
        perform action : 'FN-T-101 L';
        perform action : 'FN-T-107 L';
        perform action : 'FN-T-112 L';
        perform action : 'FN-G-101 L';
        perform action : 'FN-G-102 L';
        perform action : 'FN-G-103 L';
        perform action : 'FN-G-104 L';
        perform action : 'FN-G-105 L';
    }
    use case def <'UC-T-102 L'> 'Staging of crewed lunar surface missions from cislunar space' :> UseCase {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'TH-01 L';
        perform action : 'FN-T-106 L';
        perform action : 'FN-H-103 L';
        perform action : 'FN-C-204 L';
        satisfy 'TH-04 LM';
    }
    use case def <'UC-T-105 L'> 'Transportation of crew between cislunar and south pole sites' :> UseCase {
        doc /* Transportation of crew between cislunar space and lunar south pole region landing sites */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-01 LM';
        perform action : 'FN-T-102 L';
        perform action : 'FN-T-104 L';
        perform action : 'FN-T-108 L';
        perform action : 'FN-T-110 L';
        perform action : 'FN-T-113 L';
        satisfy 'LPS-02 LM';
        satisfy 'LPS-03 LM';
        satisfy 'HS-02 LM';
        satisfy 'HBS-01 LM';
        satisfy 'HBS-02 LM';
        satisfy 'HBS-03 LM';
        satisfy 'SE-04 LM';
        satisfy 'SE-06 LM';
        satisfy 'AS-03 LM';
        satisfy 'LI-06 L';
        satisfy 'TH-01 L';
        satisfy 'OP-01 L';
        satisfy 'OP-03 LM';
        satisfy 'OP-06 L';
        satisfy 'MBO-1A';
        satisfy 'MBO-2A';
    }
    use case def <'UC-T-106 L'> 'Transportation of crew from cislunar to distributed sites' :> UseCase {
        doc /* Transportation of crew from cislunar space to distributed landing sites outside of the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-01 LM';
        perform action : 'FN-T-103 L';
        perform action : 'FN-T-109 L';
        perform action : 'FN-T-113 L';
        satisfy 'LPS-02 LM';
        satisfy 'LPS-03 LM';
        satisfy 'HS-02 LM';
        satisfy 'HBS-01 LM';
        satisfy 'SE-04 LM';
        satisfy 'SE-06 LM';
        satisfy 'AS-03 LM';
        satisfy 'LI-06 L';
        satisfy 'OP-03 LM';
        satisfy 'OP-06 L';
    }
    use case def <'UC-T-107 L'> 'Transportation of crew from lunar surface to cislunar space' :> UseCase {
        doc /* Transportation of crew from the lunar surface to cislunar space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'TH-01 L';
        perform action : 'FN-T-104 L';
        perform action : 'FN-T-110 L';
    }
    use case def <'UC-T-108 L'> 'Transportation of crew from cislunar space to Earth' :> UseCase {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'TH-01 L';
        perform action : 'FN-T-105 L';
        perform action : 'FN-T-111 L';
        perform action : 'FN-G-201 L';
    }
    use case def <'UC-T-201 L'> 'Transportation of small cargo to distributed lunar sites' :> UseCase {
        doc /* Transportation of small cargo from Earth to distributed locations outside of the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-05 L';
        perform action : 'FN-T-203 L';
        perform action : 'FN-T-204 L';
        perform action : 'FN-T-402 L';
        perform action : 'FN-T-403 L';
        satisfy 'TH-02 L';
        satisfy 'MBO-1A';
        satisfy 'MBO-1C';
        satisfy 'MBO-2A';
    }
    use case def <'UC-T-202 L'> 'Transportation of large cargo from Earth to lunar surface' :> UseCase {
        doc /* Transportation of large cargo from Earth to the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-05 L';
        perform action : 'FN-T-206 L';
        perform action : 'FN-T-402 L';
        perform action : 'FN-T-403 L';
        satisfy 'TH-02 L';
        satisfy 'MBO-1A';
        satisfy 'MBO-1C';
    }
    use case def <'UC-T-203 L'> 'Transportation of cargo from cislunar space to Earth' :> UseCase {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'TH-11 L';
        perform action : 'FN-T-211 L';
        perform action : 'FN-T-212 L';
        perform action : 'FN-G-202 L';
    }
    use case def <'UC-T-204 L'> 'Transportation of cargo from lunar surface to cislunar space' :> UseCase {
        doc /* Transportation of cargo from the lunar surface to cislunar space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'TH-11 L';
        perform action : 'FN-T-209 L';
        perform action : 'FN-T-210 L';
    }
    use case def <'UC-T-301 L'> 'Small-batch return of unconditioned lunar surface samples' :> UseCase {
        doc /* Return of a small amount of unconditioned samples and containers (10s of kg) from the lunar surface to Earth with the samples in sealed sample containers */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-01 LM';
        perform action : 'FN-T-207 L';
        perform action : 'FN-T-209 L';
        perform action : 'FN-T-211 L';
        perform action : 'FN-G-203 L';
        perform action : 'FN-M-504 L';
        perform action : 'FN-U-401 L';
        satisfy 'LPS-02 LM';
        satisfy 'HS-02 LM';
        satisfy 'HS-03 LM';
        satisfy 'HBS-01 LM';
        satisfy 'HBS-02 LM';
        satisfy 'HBS-03 LM';
        satisfy 'PPS-02 LM';
        satisfy 'SE-04 LM';
        satisfy 'AS-03 LM';
        satisfy 'TH-11 L';
        satisfy 'OP-03 LM';
    }
    use case def <'UC-T-302 L'> 'Large-batch return of unconditioned lunar surface samples' :> UseCase {
        doc /* Return of a large amount of unconditioned samples and containers (100s of kg) from the lunar surface to Earth with the samples in sealed sample containers */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-01 LM';
        perform action : 'FN-T-208 L';
        perform action : 'FN-T-210 L';
        perform action : 'FN-T-212 L';
        perform action : 'FN-G-203 L';
        perform action : 'FN-M-505 L';
        perform action : 'FN-U-401 L';
        satisfy 'LPS-02 LM';
        satisfy 'HS-02 LM';
        satisfy 'HS-03 LM';
        satisfy 'HBS-01 LM';
        satisfy 'HBS-02 LM';
        satisfy 'HBS-03 LM';
        satisfy 'SE-04 LM';
        satisfy 'AS-03 LM';
        satisfy 'TH-11 L';
        satisfy 'OP-03 LM';
    }
    use case def <'UC-T-303 L'> 'Small-batch return of refrigerated lunar surface samples' :> UseCase {
        doc /* Return of a small amount of refrigerated samples and containers (10s of kg) from the lunar surface to Earth with the samples in sealed conditioned sample containers */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'HBS-01 LM';
        perform action : 'FN-T-207 L';
        perform action : 'FN-T-209 L';
        perform action : 'FN-T-211 L';
        perform action : 'FN-T-301 L';
        perform action : 'FN-T-304 L';
        perform action : 'FN-T-307 L';
        perform action : 'FN-G-203 L';
        perform action : 'FN-M-506 L';
        perform action : 'FN-U-402 L';
        perform action : 'FN-U-405 L';
        perform action : 'FN-U-408 L';
        perform action : 'FN-U-411 L';
        perform action : 'FN-U-414 L';
        satisfy 'HBS-02 LM';
        satisfy 'HBS-03 LM';
        satisfy 'TH-11 L';
    }
    use case def <'UC-T-304 L'> 'Large-batch return of refrigerated lunar surface samples' :> UseCase {
        doc /* Return of a large amount of refrigerated samples and containers (100s of kg) from the lunar surface to Earth with the samples in sealed conditioned sample containers */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'HBS-01 LM';
        perform action : 'FN-T-208 L';
        perform action : 'FN-T-210 L';
        perform action : 'FN-T-212 L';
        perform action : 'FN-T-301 L';
        perform action : 'FN-T-304 L';
        perform action : 'FN-T-307 L';
        perform action : 'FN-G-203 L';
        perform action : 'FN-M-507 L';
        perform action : 'FN-U-402 L';
        perform action : 'FN-U-405 L';
        perform action : 'FN-U-408 L';
        perform action : 'FN-U-411 L';
        perform action : 'FN-U-414 L';
        satisfy 'HBS-02 LM';
        satisfy 'HBS-03 LM';
        satisfy 'TH-11 L';
    }
    use case def <'UC-T-305 L'> 'Small-batch return of frozen lunar surface samples' :> UseCase {
        doc /* Return of a small amount of frozen samples and containers (10s of kg) from the lunar surface to Earth with the samples in sealed conditioned sample containers */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-03 LM';
        perform action : 'FN-T-207 L';
        perform action : 'FN-T-209 L';
        perform action : 'FN-T-211 L';
        perform action : 'FN-T-302 L';
        perform action : 'FN-T-305 L';
        perform action : 'FN-T-308 L';
        perform action : 'FN-G-203 L';
        perform action : 'FN-M-508 L';
        perform action : 'FN-U-403 L';
        perform action : 'FN-U-406 L';
        perform action : 'FN-U-409 L';
        perform action : 'FN-U-412 L';
        perform action : 'FN-U-415 L';
        satisfy 'HBS-01 LM';
        satisfy 'HBS-02 LM';
        satisfy 'HBS-03 LM';
        satisfy 'SE-04 LM';
        satisfy 'AS-03 LM';
        satisfy 'TH-11 L';
        satisfy 'OP-03 LM';
    }
    use case def <'UC-T-306 L'> 'Large-batch return of frozen lunar surface samples' :> UseCase {
        doc /* Return of a large amount of frozen samples and containers (100s of kg) from the lunar surface to Earth with the samples in sealed conditioned sample containers */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-03 LM';
        perform action : 'FN-T-208 L';
        perform action : 'FN-T-210 L';
        perform action : 'FN-T-212 L';
        perform action : 'FN-T-302 L';
        perform action : 'FN-T-305 L';
        perform action : 'FN-T-308 L';
        perform action : 'FN-G-203 L';
        perform action : 'FN-M-509 L';
        perform action : 'FN-U-403 L';
        perform action : 'FN-U-406 L';
        perform action : 'FN-U-409 L';
        perform action : 'FN-U-412 L';
        perform action : 'FN-U-415 L';
        satisfy 'HBS-01 LM';
        satisfy 'HBS-02 LM';
        satisfy 'HBS-03 LM';
        satisfy 'SE-04 LM';
        satisfy 'AS-03 LM';
        satisfy 'TH-11 L';
        satisfy 'OP-03 LM';
    }
    use case def <'UC-T-307 L'> 'Large-batch return of cryogenic lunar surface samples' :> UseCase {
        doc /* Return of a large amount of cryogenic samples and containers (100s of kg) from the lunar surface to Earth with the samples in sealed conditioned sample containers */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-03 LM';
        perform action : 'FN-T-208 L';
        perform action : 'FN-T-210 L';
        perform action : 'FN-T-212 L';
        perform action : 'FN-T-303 L';
        perform action : 'FN-T-306 L';
        perform action : 'FN-T-309 L';
        perform action : 'FN-G-203 L';
        perform action : 'FN-M-510 L';
        perform action : 'FN-U-404 L';
        perform action : 'FN-U-407 L';
        perform action : 'FN-U-410 L';
        perform action : 'FN-U-413 L';
        perform action : 'FN-U-416 L';
        satisfy 'SE-03 LM';
        satisfy 'SE-04 LM';
        satisfy 'TH-11 L';
    }
    use case def <'UC-T-308 L'> 'Small-batch return of unconditioned cislunar samples' :> UseCase {
        doc /* Return of a small amount of unconditioned samples and containers (10s of kg) from cislunar space to Earth with the samples in sealed sample containers */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'HBS-01 LM';
        perform action : 'FN-T-211 L';
        perform action : 'FN-G-203 L';
        satisfy 'HBS-02 LM';
        satisfy 'HBS-03 LM';
        satisfy 'PPS-02 LM';
    }
    use case def <'UC-T-310 L'> 'Small-batch return of refrigerated cislunar samples' :> UseCase {
        doc /* Return of a small amount of refrigerated samples and containers (10s of kg) from cislunar space to Earth with the samples in sealed conditioned sample containers */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'HBS-01 LM';
        perform action : 'FN-T-211 L';
        perform action : 'FN-T-307 L';
        perform action : 'FN-G-203 L';
        perform action : 'FN-U-408 L';
        satisfy 'HBS-02 LM';
        satisfy 'HBS-03 LM';
    }
    use case def <'UC-T-401 L'> 'Landing of crew landers at pre-defined locations' :> UseCase {
        doc /* Landing of crew lander(s) at specific pre-defined locations */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-05 L';
        perform action : 'FN-T-401 L';
        perform action : 'FN-T-403 L';
        satisfy 'LI-06 L';
        satisfy 'TH-01 L';
        satisfy 'MBO-1A';
        satisfy 'MBO-2A';
    }
    use case def <'UC-T-402 L'> 'Landing of cargo landers at pre-defined locations' :> UseCase {
        doc /* Landing of cargo lander(s) at specific pre-defined locations */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-05 L';
        perform action : 'FN-T-402 L';
        perform action : 'FN-T-403 L';
        satisfy 'MBO-1A';
        satisfy 'MBO-1C';
        satisfy 'MBO-2A';
    }
    use case def <'UC-T-501 L'> 'Testing and contingency planning of in-space systems' :> UseCase {
        doc /* Testing, contingency planning, and edge-case analyses of in-space systems */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'OP-02 LM';
        satisfy 'MBO-1D';
        satisfy 'MBO-2D';
    }
    use case def <'UC-G-101 L'> 'Ground support for the launch of large nuclear assets' :> UseCase {
        doc /* Ground support on Earth for the launch of large nuclear assets */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-01 L';
        perform action : 'FN-G-106 L';
        perform action : 'FN-G-107 L';
    }
    use case def <'UC-G-201 L'> 'Delivery of conditioned cargo to curation facilities' :> UseCase {
        doc /* Delivery of conditioned cargo to curation facilities or other appropriate facilities on Earth after landing, while maintaining scientific integrity of the samples */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-03 LM';
        satisfy 'HBS-01 LM';
        satisfy 'HBS-02 LM';
        satisfy 'HBS-03 LM';
        satisfy 'SE-03 LM';
        satisfy 'SE-04 LM';
        satisfy 'AS-03 LM';
        satisfy 'TH-11 L';
        satisfy 'OP-03 LM';
    }
    use case def <'UC-G-202 L'> 'Delivery of collected samples to curation facilities' :> UseCase {
        doc /* Delivery of collected samples to curation facilities or other appropriate facilities on Earth, while maintaining scientific integrity of the samples */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-01 LM';
        perform action : 'FN-G-204 L';
        perform action : 'FN-G-205 L';
        perform action : 'FN-G-206 L';
        perform action : 'FN-G-207 L';
        satisfy 'LPS-02 LM';
        satisfy 'HS-02 LM';
        satisfy 'HS-03 LM';
        satisfy 'HBS-01 LM';
        satisfy 'HBS-02 LM';
        satisfy 'HBS-03 LM';
        satisfy 'PPS-02 LM';
        satisfy 'SE-04 LM';
        satisfy 'AS-03 LM';
        satisfy 'TH-11 L';
        satisfy 'OP-03 LM';
    }
    use case def <'UC-G-301 L'> 'Provision of advanced geology training to astronauts' :> UseCase {
        doc /* Provision of advanced geology training, integrated geology and EVA ops training, as well as detailed objective-specific training to astronauts for science activities */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'SE-01 LM';
    }
    use case def <'UC-H-101 L'> 'Crew habitation on the lunar surface for short durations' :> UseCase {
        doc /* Crew habitation of assets on the lunar surface for short-durations (days to weeks) */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'HBS-01 LM';
        perform action : 'FN-H-101 L';
        perform action : 'FN-H-201 L';
        perform action : 'FN-L-301 L';
        satisfy 'HBS-02 LM';
        satisfy 'HBS-03 LM';
        satisfy 'TH-03 L';
        satisfy 'TH-04 LM';
        satisfy 'OP-01 L';
        satisfy 'OP-06 L';
        satisfy 'MBO-2A';
        satisfy 'MBO-2C';
    }
    use case def <'UC-H-102 L'> 'Crew habitation on the lunar surface for mid-durations' :> UseCase {
        doc /* Crew habitation of assets on the lunar surface for mid-durations (month+) */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'HBS-01 LM';
        perform action : 'FN-H-102 L';
        perform action : 'FN-H-201 L';
        perform action : 'FN-L-301 L';
        satisfy 'HBS-02 LM';
        satisfy 'HBS-03 LM';
        satisfy 'TH-03 L';
        satisfy 'TH-04 LM';
        satisfy 'OP-01 L';
        satisfy 'OP-06 L';
    }
    use case def <'UC-H-105 L'> 'Reuse of habitation systems on the lunar surface' :> UseCase {
        doc /* Reuse of habitation system(s) on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'HBS-01 LM';
        perform action : 'FN-H-201 L';
        satisfy 'HBS-02 LM';
        satisfy 'HBS-03 LM';
        satisfy 'TH-03 L';
        satisfy 'TH-04 LM';
        satisfy 'OP-01 L';
        satisfy 'OP-06 L';
    }
    use case def <'UC-H-201 L'> 'Monitoring of system performance and failures in habitats' :> UseCase {
        doc /* Monitoring of system performance and failures during crewed and uncrewed increments in habitats on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'OP-01 L';
        satisfy 'OP-07 LM';
        satisfy 'MBO-1D';
        satisfy 'MBO-2C';
    }
    use case def <'UC-X-101 L'> 'Medical capabilities on the lunar surface' :> UseCase {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'TH-08 LM';
        perform action : 'FN-X-101 L';
        perform action : 'FN-D-105 L';
        satisfy 'OP-07 LM';
        satisfy 'MBO-2C';
    }
    use case def <'UC-X-103 L'> 'Crew countermeasure capabilities for mid-durations' :> UseCase {
        doc /* Crew countermeasure capabilities to support the crew for mid-durations (month+) on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'TH-08 LM';
        perform action : 'FN-X-103 L';
        satisfy 'OP-07 LM';
    }
    use case def <'UC-X-201 L'> 'In-situ crew training on the lunar surface' :> UseCase {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'OP-02 LM';
        perform action : 'FN-X-201 L';
        satisfy 'MBO-2C';
    }
    use case def <'UC-X-203 L'> 'Provision of in-situ science training to astronauts' :> UseCase {
        doc /* Provision of in-situ training to astronauts for science tasks during mission(s) on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'SE-01 LM';
        perform action : 'FN-X-201 L';
        perform action : 'FN-C-105 L';
    }
    use case def <'UC-L-201 L'> 'Resupply and waste management on the lunar surface' :> UseCase {
        doc /* Resupply of cargo and management of waste to/from habitable assets on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'HBS-01 LM';
        perform action : 'FN-T-201 L';
        perform action : 'FN-T-202 L';
        perform action : 'FN-L-101 L';
        perform action : 'FN-L-201 L';
        perform action : 'FN-L-203 L';
        perform action : 'FN-L-205 L';
        perform action : 'FN-L-301 L';
        perform action : 'FN-L-401 L';
        perform action : 'FN-L-402 L';
        perform action : 'FN-L-403 L';
        perform action : 'FN-M-401 L';
        perform action : 'FN-M-402 L';
        perform action : 'FN-M-501 L';
        perform action : 'FN-M-503 L';
        satisfy 'HBS-02 LM';
        satisfy 'HBS-03 LM';
        satisfy 'LI-09 L';
        satisfy 'TH-03 L';
        satisfy 'TH-04 LM';
        satisfy 'OP-01 L';
        satisfy 'OP-06 L';
        satisfy 'MBO-2C';
    }
    use case def <'UC-L-202 L'> 'Resupply and waste management in cislunar space' :> UseCase {
        doc /* Resupply of cargo and management of waste to/from habitable assets in cislunar space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'HBS-01 LM';
        perform action : 'FN-T-106 L';
        perform action : 'FN-L-202 L';
        satisfy 'HBS-02 LM';
        satisfy 'HBS-03 LM';
        satisfy 'TH-03 L';
        satisfy 'TH-04 LM';
        satisfy 'OP-01 L';
        satisfy 'OP-06 L';
    }
    use case def <'UC-P-101 L'> 'Power generation and energy storage at the south pole' :> UseCase {
        doc /* Power generation and energy storage at south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-01 L';
        perform action : 'FN-P-101 L';
        perform action : 'FN-P-202 L';
        satisfy 'TH-03 L';
        satisfy 'TH-04 LM';
        satisfy 'MBO-1C';
        satisfy 'MBO-2B';
    }
    use case def <'UC-P-102 L'> 'Power generation and energy storage at distributed locations' :> UseCase {
        doc /* Power generation and energy storage at multiple distributed locations outside of the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-01 L';
        perform action : 'FN-P-102 L';
        perform action : 'FN-P-201 L';
        satisfy 'TH-03 L';
        satisfy 'TH-04 LM';
        satisfy 'MBO-1C';
    }
    use case def <'UC-P-301 L'> 'Power distribution in the south pole region' :> UseCase {
        doc /* Power distribution around power generation and energy storage system(s) in the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-01 L';
        perform action : 'FN-P-301 L';
        perform action : 'FN-P-305 L';
        satisfy 'TH-03 L';
        satisfy 'TH-04 LM';
        satisfy 'MBO-1C';
        satisfy 'MBO-2B';
    }
    use case def <'UC-P-302 L'> 'Power distribution at distributed locations' :> UseCase {
        doc /* Power distribution from power generation and energy storage system(s) at multiple distributed locations outside of the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-01 L';
        perform action : 'FN-P-302 L';
        perform action : 'FN-P-305 L';
        satisfy 'TH-03 L';
        satisfy 'TH-04 LM';
        satisfy 'MBO-1C';
    }
    use case def <'UC-P-501 L'> 'Continuous power provision during critical activities' :> UseCase {
        doc /* Continuous power provision to assets during mission critical activities */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-01 L';
    }
    use case def <'UC-P-502 L'> 'Continuous power provision in off-nominal conditions' :> UseCase {
        doc /* Continuous power provision to assets in off-nominal conditions */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-01 L';
    }
    use case def <'UC-M-101 L'> 'Conduct of crew EVA operations on the lunar surface' :> UseCase {
        doc /* Conduct of crew extravehicular operations on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'AS-03 LM';
        perform action : 'FN-M-101 L';
        perform action : 'FN-M-102 L';
        perform action : 'FN-M-202 L';
        perform action : 'FN-M-203 L';
        satisfy 'LI-06 L';
        satisfy 'TH-03 L';
        satisfy 'OP-05 LM';
        satisfy 'MBO-1A';
        satisfy 'MBO-2A';
        satisfy 'MBO-2C';
    }
    use case def <'UC-M-103 L'> 'Crew use of tools for EVA and sample collection' :> UseCase {
        doc /* Crew use of tools to assist in performing extravehicular activities, sample collection and suit cleaning */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'OP-05 LM';
        perform action : 'FN-M-201 L';
        perform action : 'FN-U-301 L';
        perform action : 'FN-U-302 L';
        perform action : 'FN-U-303 L';
        perform action : 'FN-U-304 L';
        perform action : 'FN-U-305 L';
        perform action : 'FN-U-306 L';
        satisfy 'MBO-2C';
    }
    use case def <'UC-M-301 L'> 'Conduct of crew excursions at sunlit distributed locations' :> UseCase {
        doc /* Conduct of crew excursions to locations in sunlit areas and non-PSRs at distributed locations outside of the south pole region around landing site */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-01 LM';
        perform action : 'FN-M-101 L';
        perform action : 'FN-M-303 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-C-103 L';
        perform action : 'FN-C-202 L';
        perform action : 'FN-C-205 L';
        satisfy 'LPS-02 LM';
        satisfy 'LPS-03 LM';
        satisfy 'HS-02 LM';
        satisfy 'HS-03 LM';
        satisfy 'SE-04 LM';
        satisfy 'AS-03 LM';
        satisfy 'LI-06 L';
        satisfy 'OP-03 LM';
        satisfy 'OP-05 LM';
    }
    use case def <'UC-M-302 L'> 'Conduct of crew excursions in sunlit south pole areas' :> UseCase {
        doc /* Conduct of crew excursions to locations around landing site in sunlit areas and non-PSRs in the south pole region */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'AS-03 LM';
        perform action : 'FN-M-101 L';
        perform action : 'FN-M-302 L';
        perform action : 'FN-M-305 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-C-103 L';
        perform action : 'FN-C-201 L';
        perform action : 'FN-C-205 L';
        satisfy 'LI-06 L';
        satisfy 'OP-05 LM';
        satisfy 'MBO-1A';
        satisfy 'MBO-2C';
    }
    use case def <'UC-M-303 L'> 'Conduct of crew excursions in south pole PSRs' :> UseCase {
        doc /* Conduct of crew excursions in PSRs around landing site at the south pole region */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-03 LM';
        perform action : 'FN-M-102 L';
        perform action : 'FN-M-304 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-C-103 L';
        perform action : 'FN-C-201 L';
        perform action : 'FN-C-205 L';
        satisfy 'SE-03 LM';
        satisfy 'SE-04 LM';
        satisfy 'AS-03 LM';
        satisfy 'OP-03 LM';
    }
    use case def <'UC-M-401 L'> 'Unloading of large cargo on the lunar surface' :> UseCase {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'TH-02 L';
        perform action : 'FN-M-403 L';
        satisfy 'MBO-2C';
    }
    use case def <'UC-M-402 L'> 'Unloading of small cargo on the lunar surface' :> UseCase {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'TH-02 L';
        perform action : 'FN-M-401 L';
        perform action : 'FN-M-402 L';
        satisfy 'MBO-1C';
        satisfy 'MBO-2C';
    }
    use case def <'UC-M-601 L'> 'Demonstration of uncrewed relocation to south pole sites' :> UseCase {
        doc /* Demonstration of uncrewed relocation of exploration assets to sites around the lunar south pole region */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-06 L';
        perform action : 'FN-M-601 L';
        perform action : 'FN-M-701 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-C-201 L';
        perform action : 'FN-C-205 L';
        satisfy 'MBO-1C';
    }
    use case def <'UC-M-602 L'> 'Demonstration of uncrewed relocation to distributed sites' :> UseCase {
        doc /* Demonstration of uncrewed relocation of exploration assets to sites at distributed locations outside of the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-06 L';
        perform action : 'FN-M-602 L';
        perform action : 'FN-M-701 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-C-202 L';
        perform action : 'FN-C-205 L';
    }
    use case def <'UC-C-101 L'> 'Communications between lunar surface assets and Earth' :> UseCase {
        doc /* Communications and data exchange with high bandwidth and high availability between assets on the lunar surface and the Earth */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-01 LM';
        satisfy 'LPS-02 LM';
        perform action : 'FN-C-105 L';
        satisfy 'LPS-03 LM';
        satisfy 'SE-02 LM';
        satisfy 'LI-02 L';
        satisfy 'MBO-2B';
    }
    use case def <'UC-C-102 L'> 'Communications between assets across the lunar surface' :> UseCase {
        doc /* Communications and data exchange with high bandwidth and high availability between assets at a variety of different locations on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-02 L';
        perform action : 'FN-C-107 L';
        satisfy 'MBO-2B';
    }
    use case def <'UC-C-103 L'> 'Communications between cislunar assets and Earth' :> UseCase {
        doc /* Communications and data exchange with high bandwidth and high availability between assets in cislunar space and the Earth */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'SE-02 LM';
        perform action : 'FN-C-106 L';
        satisfy 'LI-02 L';
    }
    use case def <'UC-C-104 L'> 'Communications between cislunar assets and the lunar surface' :> UseCase {
        doc /* Communications and data exchange with high bandwidth and high availability between assets in cislunar space and the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-02 L';
        perform action : 'FN-C-108 L';
    }
    use case def <'UC-C-201 L'> 'Determination of PNT in cislunar space' :> UseCase {
        doc /* Determination of position, navigation, and timing by crew and assets in cislunar space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-03 L';
        perform action : 'FN-C-204 L';
    }
    use case def <'UC-C-202 L'> 'Determination of PNT in the south pole region' :> UseCase {
        doc /* Determination of position, navigation, and timing by crew and assets at the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-03 L';
        perform action : 'FN-C-201 L';
        perform action : 'FN-C-205 L';
        satisfy 'LI-05 L';
        satisfy 'MBO-2B';
    }
    use case def <'UC-C-203 L'> 'Use of PNT for sample tracking in the south pole region' :> UseCase {
        doc /* Crew or robotics utilization of position, navigation, and timing for accurate sample tracking at the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-03 L';
        perform action : 'FN-C-201 L';
        perform action : 'FN-C-205 L';
    }
    use case def <'UC-C-204 L'> 'Determination of PNT at distributed sites' :> UseCase {
        doc /* Determination of position, navigation, and timing by crew and assets at distributed sites on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-03 L';
        perform action : 'FN-C-202 L';
        perform action : 'FN-C-205 L';
        satisfy 'LI-05 L';
    }
    use case def <'UC-C-205 L'> 'Use of PNT for sample tracking at distributed sites' :> UseCase {
        doc /* Crew or robotics utilization of position, navigation, and timing for accurate sample tracking at distributed sites on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-03 L';
        perform action : 'FN-C-202 L';
        perform action : 'FN-C-205 L';
    }
    use case def <'UC-C-206 L'> 'Determination of PNT on the lunar far side' :> UseCase {
        doc /* Determination of position, navigation, and timing by crew and assets at the far side of the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-03 L';
        perform action : 'FN-C-203 L';
        perform action : 'FN-C-205 L';
        satisfy 'LI-05 L';
    }
    use case def <'UC-C-207 L'> 'Use of PNT for sample tracking on the lunar far side' :> UseCase {
        doc /* Crew or robotics utilization of position, navigation, and timing for accurate sample tracking at the far side on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-03 L';
        perform action : 'FN-C-203 L';
        perform action : 'FN-C-205 L';
    }
    use case def <'UC-D-101 L'> 'Aggregation and storage of data on the lunar surface' :> UseCase {
        doc /* Aggregation and storage of data on the lunar surface until it is able to be transmitted and confirmed received */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'SE-02 LM';
        perform action : 'FN-D-101 L';
        perform action : 'FN-D-201 L';
        satisfy 'LI-02 L';
        satisfy 'OP-04 LM';
    }
    use case def <'UC-D-201 L'> 'Storage and local processing of space weather data' :> UseCase {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'HS-01 LM';
        perform action : 'FN-D-103 L';
        perform action : 'FN-D-203 L';
        satisfy 'AS-01 LM';
    }
    use case def <'UC-A-101 L'> 'Robotic assistance of crew exploration in PSRs' :> UseCase {
        doc /* Robotic assistance of crew exploration, site surveying, sample and resource locating, documentation, and sample retrieval from PSRs */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'SE-05 LM';
        perform action : 'FN-C-101 L';
        perform action : 'FN-A-102 L';
        perform action : 'FN-A-202 L';
        satisfy 'TH-09 L';
        satisfy 'OP-09 LM';
    }
    use case def <'UC-A-103 L'> 'Robotic support of logistic operations on the lunar surface' :> UseCase {
        doc /* Robotic support of logistic operations on the lunar surface as necessary */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'OP-09 LM';
        perform action : 'FN-A-104 L';
        perform action : 'FN-A-105 L';
        perform action : 'FN-A-201 L';
        satisfy 'MBO-2C';
    }
    use case def <'UC-A-104 L'> 'Robotic assistance of crew exploration in sunlit areas' :> UseCase {
        doc /* Robotic assistance of crew exploration, site surveying, sample and resource locating, documentation, and sample retrieval from sunlit areas and non-PSRs */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'SE-05 LM';
        perform action : 'FN-C-101 L';
        perform action : 'FN-A-101 L';
        perform action : 'FN-A-104 L';
        perform action : 'FN-A-201 L';
        satisfy 'TH-09 L';
        satisfy 'OP-09 LM';
        satisfy 'MBO-1C';
        satisfy 'MBO-2D';
    }
    use case def <'UC-A-105 L'> 'Maintenance and repair operations using robotic systems' :> UseCase {
        doc /* Maintenance and repair operations using robotic system(s) on the lunar surface as appropriate */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'OP-09 LM';
        perform action : 'FN-A-201 L';
    }
    use case def <'UC-A-106 L'> 'Robotic surveillance of PSRs near potential landing sites' :> UseCase {
        doc /* Robotic surveillance of PSRs near potential crewed landing and exploration sites to identify locations of interest */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-03 LM';
        perform action : 'FN-C-101 L';
        perform action : 'FN-A-202 L';
        satisfy 'SE-03 LM';
        satisfy 'SE-04 LM';
        satisfy 'SE-05 LM';
        satisfy 'AS-03 LM';
        satisfy 'LI-07 L';
        satisfy 'TH-09 L';
        satisfy 'OP-03 LM';
        satisfy 'OP-09 LM';
    }
    use case def <'UC-A-201 L'> 'Remote management of robotic systems' :> UseCase {
        doc /* Remote management of robotic system(s) during surface operation as necessary */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'SE-05 LM';
        perform action : 'FN-A-201 L';
        perform action : 'FN-A-202 L';
        perform action : 'FN-A-301 L';
        satisfy 'MBO-1C';
        satisfy 'MBO-1D';
        satisfy 'MBO-2D';
    }
    use case def <'UC-A-301 L'> 'Safe interaction between crew and autonomous assets' :> UseCase {
        doc /* Safe and effective interaction between crew and autonomous asset(s) */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'OP-02 LM';
        perform action : 'FN-A-302 L';
        satisfy 'MBO-1C';
        satisfy 'MBO-1D';
        satisfy 'MBO-2D';
    }
    use case def <'UC-A-401 L'> 'Operation of cislunar transportation assets from Earth' :> UseCase {
        doc /* Operation of transportation assets(s) in cislunar space from Earth during uncrewed segments */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'TH-01 L';
        perform action : 'FN-A-402 L';
        perform action : 'FN-A-404 L';
    }
    use case def <'UC-A-402 L'> 'Operation of lunar surface transportation assets from Earth' :> UseCase {
        doc /* Operation of transportation assets(s) on the lunar surface from Earth during uncrewed segments */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'TH-01 L';
        perform action : 'FN-A-401 L';
        perform action : 'FN-A-403 L';
        satisfy 'MBO-1C';
        satisfy 'MBO-1D';
        satisfy 'MBO-2D';
    }
    use case def <'UC-I-101 L'> 'ISRU demonstration with long-term remote operation' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of ISRU on the lunar surface with long-term remote operation */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-07 L';
        perform action : 'FN-T-202 L';
        perform action : 'FN-P-402 L';
        perform action : 'FN-M-101 L';
        perform action : 'FN-M-402 L';
        perform action : 'FN-M-503 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-I-104 L';
        perform action : 'FN-U-103 L';
    }
    use case def <'UC-I-102 L'> 'Demonstration of oxygen recovery from lunar regolith' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of oxygen recovery from lunar regolith */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-07 L';
        perform action : 'FN-T-202 L';
        perform action : 'FN-P-401 L';
        perform action : 'FN-M-101 L';
        perform action : 'FN-M-402 L';
        perform action : 'FN-M-503 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-I-102 L';
        perform action : 'FN-I-105 L';
        perform action : 'FN-I-107 L';
        perform action : 'FN-I-201 L';
        perform action : 'FN-I-203 L';
        perform action : 'FN-U-103 L';
        satisfy 'OP-11 LM';
    }
    use case def <'UC-I-103 L'> 'Demonstration of water recovery from polar regolith' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of water recovery from the lunar regolith in the polar regions */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-07 L';
        perform action : 'FN-T-202 L';
        perform action : 'FN-P-401 L';
        perform action : 'FN-M-101 L';
        perform action : 'FN-M-402 L';
        perform action : 'FN-M-503 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-I-101 L';
        perform action : 'FN-I-103 L';
        perform action : 'FN-I-106 L';
        perform action : 'FN-I-108 L';
        perform action : 'FN-U-103 L';
        satisfy 'OP-11 LM';
    }
    use case def <'UC-I-104 L'> 'Demonstration of water transfer from ISRU assets' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of water transfer from ISRU production assets to other exploration assets */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-07 L';
        perform action : 'FN-T-202 L';
        perform action : 'FN-L-203 L';
        satisfy 'OP-11 LM';
    }
    use case def <'UC-I-105 L'> 'Demonstration of gas transfer from ISRU assets' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of gas transfer from ISRU production assets to other exploration assets */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-07 L';
        perform action : 'FN-T-202 L';
        perform action : 'FN-L-205 L';
        satisfy 'OP-11 LM';
    }
    use case def <'UC-I-106 L'> 'Demonstration of metal recovery and refining from regolith' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of operational techniques to recover and refine metals from the lunar regolith */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-07 L';
        perform action : 'FN-T-202 L';
        perform action : 'FN-P-401 L';
        perform action : 'FN-M-101 L';
        perform action : 'FN-M-402 L';
        perform action : 'FN-M-503 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-I-201 L';
        perform action : 'FN-I-202 L';
        perform action : 'FN-I-204 L';
        perform action : 'FN-U-103 L';
        satisfy 'OP-11 LM';
    }
    use case def <'UC-I-201 L'> 'Autonomous construction demonstration with remote operation' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to autonomous construction demonstration utilization payload(s) on the lunar surface with long-term remote operation */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-04 L';
        perform action : 'FN-T-202 L';
        perform action : 'FN-P-402 L';
        perform action : 'FN-M-402 L';
        perform action : 'FN-M-503 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-I-204 L';
        perform action : 'FN-I-205 L';
    }
    use case def <'UC-I-202 L'> 'Demonstration of autonomous construction techniques' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of autonomous construction techniques, e.g., collection of regolith, processing regolith into feedstock, and regolith construction */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-08 L';
        perform action : 'FN-T-202 L';
        perform action : 'FN-P-401 L';
        perform action : 'FN-M-402 L';
        perform action : 'FN-M-503 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-I-201 L';
        perform action : 'FN-I-204 L';
        perform action : 'FN-I-205 L';
        satisfy 'OP-11 LM';
    }
    use case def <'UC-I-203 L'> 'Demonstration of regolith-based manufacturing techniques' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of regolith based additive/subtractive manufacturing techniques */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-08 L';
        perform action : 'FN-T-201 L';
        perform action : 'FN-P-401 L';
        perform action : 'FN-M-401 L';
        perform action : 'FN-M-501 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-I-201 L';
        perform action : 'FN-I-204 L';
        perform action : 'FN-I-207 L';
        satisfy 'OP-11 LM';
    }
    use case def <'UC-I-204 L'> 'Advanced manufacturing demonstration with remote operation' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to advanced manufacturing demonstration on the lunar surface with long-term remote operation */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-04 L';
        perform action : 'FN-T-201 L';
        perform action : 'FN-P-402 L';
        perform action : 'FN-M-401 L';
        perform action : 'FN-M-501 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-I-206 L';
    }
    use case def <'UC-U-101 L'> 'Orbital surveys of the lunar surface' :> UseCase {
        doc /* Orbital survey(s) of lunar surface before, during, and after crew mission */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'TH-01 L';
        perform action : 'FN-U-101 L';
        satisfy 'MBO-1B';
    }
    use case def <'UC-U-102 L'> 'Robotic surveillance of sunlit south pole sites' :> UseCase {
        doc /* Robotic surveillance of potential crewed landing and exploration sites in sunlit areas and non-PSRs in the south pole region on the lunar surface to identify locations of interest */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-01 LM';
        perform action : 'FN-C-101 L';
        perform action : 'FN-C-201 L';
        perform action : 'FN-C-205 L';
        perform action : 'FN-A-103 L';
        perform action : 'FN-A-201 L';
        satisfy 'LPS-02 LM';
        satisfy 'LPS-03 LM';
        satisfy 'HS-02 LM';
        satisfy 'HS-03 LM';
        satisfy 'SE-04 LM';
        satisfy 'SE-05 LM';
        satisfy 'AS-03 LM';
        satisfy 'LI-07 L';
        satisfy 'TH-09 L';
        satisfy 'OP-03 LM';
        satisfy 'OP-09 LM';
        satisfy 'MBO-1B';
    }
    use case def <'UC-U-103 L'> 'Crew identification of samples in sunlit south pole areas' :> UseCase {
        doc /* Crew identification of surface samples in sunlit areas and non-PSRs in the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-01 LM';
        perform action : 'FN-M-101 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-C-201 L';
        perform action : 'FN-C-205 L';
        perform action : 'FN-U-102 L';
        satisfy 'LPS-02 LM';
        satisfy 'LPS-03 LM';
        satisfy 'HS-02 LM';
        satisfy 'HS-03 LM';
        satisfy 'SE-04 LM';
        satisfy 'AS-03 LM';
        satisfy 'OP-03 LM';
        satisfy 'MBO-1A';
    }
    use case def <'UC-U-104 L'> 'Crew identification of samples in PSRs' :> UseCase {
        doc /* Crew identification of surface samples in PSRs */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-03 LM';
        perform action : 'FN-M-102 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-C-201 L';
        perform action : 'FN-C-205 L';
        perform action : 'FN-U-102 L';
        satisfy 'SE-03 LM';
        satisfy 'SE-04 LM';
        satisfy 'AS-03 LM';
        satisfy 'OP-03 LM';
    }
    use case def <'UC-U-105 L'> 'Robotic surveillance of sunlit distributed sites' :> UseCase {
        doc /* Robotic surveillance of potential crewed landing and exploration sites in sunlit areas and non-PSRs in distributed sites on the lunar surface to identify locations of interest */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-01 LM';
        perform action : 'FN-C-101 L';
        perform action : 'FN-C-202 L';
        perform action : 'FN-C-205 L';
        perform action : 'FN-A-103 L';
        perform action : 'FN-A-201 L';
        satisfy 'LPS-02 LM';
        satisfy 'LPS-03 LM';
        satisfy 'HS-02 LM';
        satisfy 'HS-03 LM';
        satisfy 'SE-03 LM';
        satisfy 'SE-04 LM';
        satisfy 'SE-05 LM';
        satisfy 'AS-03 LM';
        satisfy 'LI-07 L';
        satisfy 'TH-09 L';
        satisfy 'OP-03 LM';
        satisfy 'OP-09 LM';
        satisfy 'MBO-1B';
    }
    use case def <'UC-U-106 L'> 'Robotic surveillance of sunlit far side sites' :> UseCase {
        doc /* Robotic surveillance of potential crewed landing and exploration sites in sunlit areas and non-PSRs on the far side on the lunar surface to identify locations of interest */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-01 LM';
        perform action : 'FN-C-101 L';
        perform action : 'FN-C-203 L';
        perform action : 'FN-C-205 L';
        perform action : 'FN-A-103 L';
        perform action : 'FN-A-201 L';
        satisfy 'LPS-02 LM';
        satisfy 'LPS-03 LM';
        satisfy 'HS-02 LM';
        satisfy 'HS-03 LM';
        satisfy 'SE-03 LM';
        satisfy 'SE-04 LM';
        satisfy 'SE-05 LM';
        satisfy 'AS-03 LM';
        satisfy 'LI-07 L';
        satisfy 'TH-09 L';
        satisfy 'OP-03 LM';
        satisfy 'OP-09 LM';
    }
    use case def <'UC-U-107 L'> 'Crew identification of samples at sunlit distributed sites' :> UseCase {
        doc /* Crew identification of surface samples in sunlit areas and non-PSRs in distributed sites on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-01 LM';
        perform action : 'FN-M-101 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-C-202 L';
        perform action : 'FN-C-205 L';
        perform action : 'FN-U-102 L';
        satisfy 'LPS-02 LM';
        satisfy 'LPS-03 LM';
        satisfy 'HS-02 LM';
        satisfy 'HS-03 LM';
        satisfy 'SE-03 LM';
        satisfy 'SE-04 LM';
        satisfy 'AS-03 LM';
        satisfy 'OP-03 LM';
    }
    use case def <'UC-U-108 L'> 'Crew identification of samples on the sunlit far side' :> UseCase {
        doc /* Crew identification of surface samples in sunlit areas and non-PSRs in the far side on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-01 LM';
        perform action : 'FN-M-101 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-C-203 L';
        perform action : 'FN-C-205 L';
        perform action : 'FN-U-102 L';
        satisfy 'LPS-02 LM';
        satisfy 'LPS-03 LM';
        satisfy 'HS-02 LM';
        satisfy 'HS-03 LM';
        satisfy 'SE-03 LM';
        satisfy 'SE-04 LM';
        satisfy 'AS-03 LM';
        satisfy 'OP-03 LM';
    }
    use case def <'UC-U-201 L'> 'Intravehicular science and utilization activities' :> UseCase {
        doc /* Intravehicular science and utilization activities on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'HBS-01 LM';
        perform action : 'FN-P-301 L';
        perform action : 'FN-P-302 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-C-105 L';
        perform action : 'FN-U-204 L';
        satisfy 'HBS-02 LM';
        satisfy 'HBS-03 LM';
    }
    use case def <'UC-U-204 L'> 'Setup of payloads for long-term remote operation' :> UseCase {
        doc /* Setup of utilization payload(s) and/or equipment on the lunar surface with long-term remote operation */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'SE-06 LM';
        perform action : 'FN-T-201 L';
        perform action : 'FN-T-202 L';
        perform action : 'FN-T-203 L';
        perform action : 'FN-T-204 L';
        perform action : 'FN-P-402 L';
        perform action : 'FN-M-101 L';
        perform action : 'FN-M-401 L';
        perform action : 'FN-M-402 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-C-103 L';
    }
    use case def <'UC-U-301 L'> 'Collection of surface samples from sunlit south pole areas' :> UseCase {
        doc /* Collection, documentation, and packaging of surface and/or shallow subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and sunlit areas in the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-01 LM';
        perform action : 'FN-M-101 L';
        perform action : 'FN-C-201 L';
        perform action : 'FN-C-205 L';
        perform action : 'FN-U-102 L';
        perform action : 'FN-U-303 L';
        satisfy 'LPS-02 LM';
        satisfy 'LPS-03 LM';
        satisfy 'HS-02 LM';
        satisfy 'HS-03 LM';
        satisfy 'SE-04 LM';
        satisfy 'AS-03 LM';
        satisfy 'OP-03 LM';
    }
    use case def <'UC-U-302 L'> 'Collection of deep samples from sunlit south pole areas' :> UseCase {
        doc /* Collection, recovery, and packaging of deep subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and other sunlit areas in the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-03 LM';
        perform action : 'FN-M-101 L';
        perform action : 'FN-C-201 L';
        perform action : 'FN-C-205 L';
        perform action : 'FN-U-102 L';
        perform action : 'FN-U-305 L';
        satisfy 'HS-02 LM';
        satisfy 'AS-03 LM';
        satisfy 'OP-03 LM';
    }
    use case def <'UC-U-303 L'> 'Collection of surface samples from PSRs' :> UseCase {
        doc /* Collection, recovery, and packaging of surface and/or shallow subsurface samples, maintaining scientific integrity of the samples, from PSRs on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-03 LM';
        perform action : 'FN-M-102 L';
        perform action : 'FN-C-201 L';
        perform action : 'FN-C-205 L';
        perform action : 'FN-U-102 L';
        perform action : 'FN-U-304 L';
        satisfy 'SE-04 LM';
        satisfy 'AS-03 LM';
        satisfy 'OP-03 LM';
    }
    use case def <'UC-U-304 L'> 'Collection of deep samples from PSRs' :> UseCase {
        doc /* Collection, recovery, and packaging of deep subsurface samples, maintaining scientific integrity of the samples, from PSRs on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-03 LM';
        perform action : 'FN-M-102 L';
        perform action : 'FN-C-201 L';
        perform action : 'FN-C-205 L';
        perform action : 'FN-U-102 L';
        perform action : 'FN-U-306 L';
        satisfy 'SE-03 LM';
        satisfy 'SE-04 LM';
        satisfy 'AS-03 LM';
        satisfy 'OP-03 LM';
    }
    use case def <'UC-U-305 L'> 'Collection of surface samples from sunlit distributed sites' :> UseCase {
        doc /* Collection, documentation, and packaging of surface and/or shallow subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and sunlit areas in distributed locations on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-01 LM';
        perform action : 'FN-M-101 L';
        perform action : 'FN-C-202 L';
        perform action : 'FN-C-205 L';
        perform action : 'FN-U-102 L';
        perform action : 'FN-U-303 L';
        satisfy 'LPS-02 LM';
        satisfy 'LPS-03 LM';
        satisfy 'HS-02 LM';
        satisfy 'HS-03 LM';
        satisfy 'SE-04 LM';
        satisfy 'AS-03 LM';
        satisfy 'OP-03 LM';
        satisfy 'MBO-1A';
    }
    use case def <'UC-U-306 L'> 'Collection of surface samples from the sunlit far side' :> UseCase {
        doc /* Collection, documentation, and packaging of surface and/or shallow subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and sunlit areas in the far side on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-01 LM';
        perform action : 'FN-M-101 L';
        perform action : 'FN-C-203 L';
        perform action : 'FN-C-205 L';
        perform action : 'FN-U-102 L';
        perform action : 'FN-U-303 L';
        satisfy 'LPS-02 LM';
        satisfy 'LPS-03 LM';
        satisfy 'HS-02 LM';
        satisfy 'HS-03 LM';
        satisfy 'SE-04 LM';
        satisfy 'AS-03 LM';
        satisfy 'OP-03 LM';
    }
    use case def <'UC-U-307 L'> 'Collection of deep samples from sunlit distributed sites' :> UseCase {
        doc /* Collection, recovery, and packaging of deep subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and other sunlit areas in distributed sites on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-03 LM';
        perform action : 'FN-M-101 L';
        perform action : 'FN-C-202 L';
        perform action : 'FN-C-205 L';
        perform action : 'FN-U-102 L';
        perform action : 'FN-U-305 L';
        satisfy 'HS-02 LM';
        satisfy 'AS-03 LM';
        satisfy 'OP-03 LM';
    }
    use case def <'UC-U-308 L'> 'Collection of deep samples from the sunlit far side' :> UseCase {
        doc /* Collection, recovery, and packaging of deep subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and other sunlit areas in the far side on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-03 LM';
        perform action : 'FN-M-101 L';
        perform action : 'FN-C-203 L';
        perform action : 'FN-C-205 L';
        perform action : 'FN-U-102 L';
        perform action : 'FN-U-305 L';
        satisfy 'HS-02 LM';
        satisfy 'AS-03 LM';
        satisfy 'OP-03 LM';
    }
    use case def <'UC-U-501 L'> 'Demonstration of fluid and propellant transfer' :> UseCase {
        doc /* Deployment and operation of exploration assets, including utilization payload(s) and/or equipment, related to demonstration of operational techniques to transfer fluid and/or propellant on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-08 L';
        perform action : 'FN-T-201 L';
        perform action : 'FN-P-401 L';
        perform action : 'FN-M-101 L';
        perform action : 'FN-M-401 L';
        perform action : 'FN-M-501 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-U-507 L';
    }
    use case def <'UC-U-503 L'> 'Demonstration of long-duration propellant storage in space' :> UseCase {
        doc /* Deployment and operation of exploration assets, including utilization payload(s) and/or equipment, related to demonstration of propellant storage for long-durations (year+) in space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-08 L';
        perform action : 'FN-U-504 L';
        perform action : 'FN-U-505 L';
    }
    use case def <'UC-U-504 L'> 'Demonstration of long-duration lunar propellant storage' :> UseCase {
        doc /* Deployment and operation of exploration assets, including utilization payload(s) and/or equipment, related to demonstration of propellant storage for long-durations (year+) on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-08 L';
        perform action : 'FN-T-202 L';
        perform action : 'FN-P-402 L';
        perform action : 'FN-M-402 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-U-503 L';
        perform action : 'FN-U-506 L';
        perform action : 'FN-U-509 L';
    }
    use case def <'UC-U-602 L'> 'Crew biological science and human research on the surface' :> UseCase {
        doc /* Crew conduct of biological science and human research activities on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'HBS-01 LM';
        perform action : 'FN-M-504 L';
        perform action : 'FN-M-506 L';
        perform action : 'FN-M-508 L';
        perform action : 'FN-D-105 L';
        perform action : 'FN-U-203 L';
        perform action : 'FN-U-204 L';
        perform action : 'FN-U-401 L';
        perform action : 'FN-U-411 L';
        perform action : 'FN-U-412 L';
        satisfy 'HBS-02 LM';
        satisfy 'HBS-03 LM';
    }
    use case def <'UC-U-603 L'> 'Crew biological science and human research during transit' :> UseCase {
        doc /* Crew conduct of biological science and human research activities during crew transit between Earth and cislunar space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'HBS-01 LM';
        perform action : 'FN-U-206 L';
        satisfy 'HBS-02 LM';
        satisfy 'HBS-03 LM';
    }
    use case def <'UC-U-701 L'> 'Impact Chronology payload operations on the lunar surface' :> UseCase {
        doc /* Deployment and operation of utilization payloads and/or equipment related to Impact Chronology on the lunar surface with long-term remote operation */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-01 LM';
        perform action : 'FN-T-201 L';
        perform action : 'FN-T-204 L';
        perform action : 'FN-P-402 L';
        perform action : 'FN-M-101 L';
        perform action : 'FN-M-302 L';
        perform action : 'FN-M-303 L';
        perform action : 'FN-M-401 L';
        perform action : 'FN-M-402 L';
        perform action : 'FN-M-501 L';
        perform action : 'FN-M-502 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-A-104 L';
    }
    use case def <'UC-U-702 L'> 'Geologic Processes payload operations on the lunar surface' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to Geologic Processes on the lunar surface with long-term remote operation */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-02 LM';
        perform action : 'FN-T-201 L';
        perform action : 'FN-T-204 L';
        perform action : 'FN-P-402 L';
        perform action : 'FN-M-101 L';
        perform action : 'FN-M-302 L';
        perform action : 'FN-M-303 L';
        perform action : 'FN-M-401 L';
        perform action : 'FN-M-402 L';
        perform action : 'FN-M-501 L';
        perform action : 'FN-M-502 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-A-104 L';
        satisfy 'AS-01 LM';
    }
    use case def <'UC-U-703 L'> 'South pole Solar System Volatiles payload operations' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to Solar System Volatiles on the lunar surface at the south pole region with long-term remote operation */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-03 LM';
        perform action : 'FN-T-201 L';
        perform action : 'FN-T-202 L';
        perform action : 'FN-P-402 L';
        perform action : 'FN-M-101 L';
        perform action : 'FN-M-102 L';
        perform action : 'FN-M-302 L';
        perform action : 'FN-M-304 L';
        perform action : 'FN-M-401 L';
        perform action : 'FN-M-402 L';
        perform action : 'FN-M-501 L';
        perform action : 'FN-M-503 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-A-104 L';
    }
    use case def <'UC-U-704 L'> 'Distributed Solar System Volatiles payload operations' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to Solar System Volatiles at distributed locations on the lunar surface with long-term remote operation */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LPS-03 LM';
        perform action : 'FN-T-203 L';
        perform action : 'FN-T-204 L';
        perform action : 'FN-P-402 L';
        perform action : 'FN-M-101 L';
        perform action : 'FN-M-303 L';
        perform action : 'FN-M-402 L';
        perform action : 'FN-M-502 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-A-104 L';
    }
    use case def <'UC-U-705 L'> 'Heliophysics payload operations on the lunar surface' :> UseCase {
        doc /* Deployment and operation of Heliophysics utilization payload(s) and/or equipment on the lunar surface with long-term remote operation */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'HS-01 LM';
        perform action : 'FN-T-202 L';
        perform action : 'FN-T-204 L';
        perform action : 'FN-P-402 L';
        perform action : 'FN-M-101 L';
        perform action : 'FN-M-402 L';
        perform action : 'FN-C-105 L';
        perform action : 'FN-A-104 L';
        perform action : 'FN-A-201 L';
        satisfy 'AS-01 LM';
    }
    use case def <'UC-U-709 L'> 'Magnetotail and Solar Wind payload operations' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to Magnetotail and Solar Wind on the lunar surface with long-term remote operation */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'HS-04 LM';
        perform action : 'FN-T-201 L';
        perform action : 'FN-T-203 L';
        perform action : 'FN-P-402 L';
        perform action : 'FN-M-101 L';
        perform action : 'FN-M-401 L';
        perform action : 'FN-M-501 L';
        perform action : 'FN-M-502 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-A-104 L';
    }
    use case def <'UC-U-710 L'> 'Plasma payload operations on the lunar surface' :> UseCase {
        doc /* Deployment and operation of plasma utilization payload(s) on the lunar surface with long-term remote operation */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'HS-03 LM';
        perform action : 'FN-T-201 L';
        perform action : 'FN-P-402 L';
        perform action : 'FN-M-101 L';
        perform action : 'FN-M-401 L';
        perform action : 'FN-M-501 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-A-104 L';
    }
    use case def <'UC-U-711 L'> 'Far side astrophysics and fundamental physics payloads' :> UseCase {
        doc /* Deployment and operation of astrophysics and fundamental physics utilization payload(s) and/or equipment on the far side of the lunar surface with long-term remote operation */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'PPS-01 L';
        perform action : 'FN-T-205 L';
        perform action : 'FN-P-402 L';
        perform action : 'FN-M-103 L';
        perform action : 'FN-M-401 L';
        perform action : 'FN-M-501 L';
        perform action : 'FN-C-101 L';
    }
    use case def <'UC-U-712 L'> 'Conduct of fundamental physics and astrophysics experiments' :> UseCase {
        doc /* Conduct of fundamental physics and astrophysics experiments on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'PPS-02 LM';
        perform action : 'FN-T-201 L';
        perform action : 'FN-T-203 L';
        perform action : 'FN-M-101 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-A-104 L';
        perform action : 'FN-U-203 L';
    }
    use case def <'UC-U-714 L'> 'Crew physics and astrophysics experiments during transit' :> UseCase {
        doc /* Crew conduct of fundamental physics and astrophysics experiments during crew transit between Earth and cislunar space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'PPS-02 LM';
        perform action : 'FN-U-206 L';
    }
    use case def <'UC-U-716 L'> 'Physical systems and fundamental physics payload operations' :> UseCase {
        doc /* Deployment and operation of physical systems and fundamental physics utilization payload(s) and/or equipment on the lunar surface with long-term remote operation */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'PPS-02 LM';
        perform action : 'FN-T-203 L';
        perform action : 'FN-P-402 L';
        perform action : 'FN-M-101 L';
        perform action : 'FN-M-102 L';
        perform action : 'FN-M-401 L';
        perform action : 'FN-M-501 L';
        perform action : 'FN-C-101 L';
        satisfy 'AS-06 LM';
    }
    use case def <'UC-U-717 L'> 'Available resources payload operations at the south pole' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to available resources on the lunar surface at the south pole region with long-term remote operation */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'AS-03 LM';
        perform action : 'FN-T-201 L';
        perform action : 'FN-T-202 L';
        perform action : 'FN-P-402 L';
        perform action : 'FN-M-101 L';
        perform action : 'FN-M-102 L';
        perform action : 'FN-M-302 L';
        perform action : 'FN-M-304 L';
        perform action : 'FN-M-401 L';
        perform action : 'FN-M-402 L';
        perform action : 'FN-M-501 L';
        perform action : 'FN-M-503 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-A-104 L';
        perform action : 'FN-U-103 L';
        satisfy 'OP-03 LM';
    }
    use case def <'UC-U-718 L'> 'Available resources payload operations at distributed sites' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to available resources at distributed locations on the lunar surface with long-term remote operation */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'AS-03 LM';
        perform action : 'FN-T-203 L';
        perform action : 'FN-T-204 L';
        perform action : 'FN-P-402 L';
        perform action : 'FN-M-101 L';
        perform action : 'FN-M-303 L';
        perform action : 'FN-M-402 L';
        perform action : 'FN-M-502 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-A-104 L';
        perform action : 'FN-U-103 L';
        satisfy 'OP-03 LM';
    }
    use case def <'UC-U-719 L'> 'Monitoring and warning of natural environmental threats' :> UseCase {
        doc /* Monitoring, characterization, and advance warning for natural environmental threats on the lunar surface, e.g., high energy debris, natural radiation level, thermal conditions, plasma environments, and electrostatic charges */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'HBS-01 LM';
        perform action : 'FN-T-201 L';
        perform action : 'FN-T-203 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-A-104 L';
        perform action : 'FN-U-203 L';
        satisfy 'HBS-02 LM';
        satisfy 'HBS-03 LM';
        satisfy 'AS-01 LM';
        satisfy 'LI-09 L';
        satisfy 'TH-08 LM';
        satisfy 'MBO-1B';
    }
    use case def <'UC-U-720 L'> 'Monitoring and warning of induced environmental threats' :> UseCase {
        doc /* Monitoring, characterization, and advance warning for induced environmental threats on the lunar surface, e.g., induced radiation level, thermal conditions, high-energy debris, contamination, electrostatic, and acoustics */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'HBS-01 LM';
        perform action : 'FN-T-201 L';
        perform action : 'FN-T-203 L';
        perform action : 'FN-M-101 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-A-104 L';
        perform action : 'FN-U-203 L';
        satisfy 'HBS-02 LM';
        satisfy 'HBS-03 LM';
        satisfy 'AS-01 LM';
        satisfy 'LI-09 L';
        satisfy 'MBO-1B';
    }
    use case def <'UC-U-723 L'> 'Bio-regenerative oxygen and water recovery payloads' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to bio-regenerative oxygen and water recovery at assets on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'AS-04 LM';
        perform action : 'FN-T-201 L';
        perform action : 'FN-P-401 L';
        perform action : 'FN-U-204 L';
        perform action : 'FN-U-601 L';
    }
    use case def <'UC-U-724 L'> 'Reduced gravity materials and processes science payloads' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to reduced gravity materials and processes science experiments, other extreme environments-related research, and associated modeling to support technologies related to support bioregenerative ECLSS */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'AS-04 LM';
        perform action : 'FN-T-201 L';
        perform action : 'FN-P-401 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-U-204 L';
    }
    use case def <'UC-U-725 L'> 'Plant growth payload operations on the lunar surface' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to plant growth at assets on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'AS-05 LM';
        perform action : 'FN-T-201 L';
        perform action : 'FN-P-401 L';
        perform action : 'FN-C-101 L';
        perform action : 'FN-U-204 L';
        perform action : 'FN-U-602 L';
    }
    use case def <'UC-U-726 L'> 'Demonstration of maintenance and repair of assets' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of maintenance and repair of asset(s) */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'LI-09 L';
        satisfy 'OP-08 LM';
    }
    use case def <'UC-U-727 L'> 'Demonstration of equipment recovery from surface assets' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of equipment recovery from surface asset(s) */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'OP-08 LM';
        satisfy 'OP-12 LM';
    }
    use case def <'UC-U-728 L'> 'Demonstration of recovery of excess propellant' :> UseCase {
        doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of recovery of excess propellant from surface asset(s) */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'OP-12 LM';
        perform action : 'FN-T-201 L';
        perform action : 'FN-P-401 L';
        perform action : 'FN-M-401 L';
        perform action : 'FN-M-501 L';
        perform action : 'FN-U-501 L';
        perform action : 'FN-U-502 L';
    }
    use case def <'UC-U-801 L'> 'Preservation of lunar far side environment' :> UseCase {
        doc /* Preservation of lunar far side environment to ensure scientific data integrity */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'PPS-01 L';
        satisfy 'SE-07 LM';
        satisfy 'OP-12 LM';
    }
    use case def <'UC-U-802 L'> 'Reduction of blast ejecta' :> UseCase {
        doc /* Reduction of blast ejecta to limit the migration of ejecta across the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'SE-07 LM';
        satisfy 'LI-07 L';
        satisfy 'OP-12 LM';
    }
    use case def <'UC-U-803 L'> 'Reduction of path erosion and dust lofting' :> UseCase {
        doc /* Reduction of path erosion, dust lofting, and sample contamination */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'SE-07 LM';
        satisfy 'LI-07 L';
        satisfy 'OP-12 LM';
    }
    use case def <'UC-U-804 L'> 'Limitation of the spread of dust from surface operations' :> UseCase {
        doc /* Limitation of the spread of dust raised by lunar surface operations */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'SE-07 LM';
        satisfy 'LI-07 L';
        satisfy 'OP-12 LM';
    }
    use case def <'UC-U-805 L'> 'Landing of exploration missions away from historic sites' :> UseCase {
        doc /* Landing of exploration missions at sites removed from sites of historic significance */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'SE-07 LM';
    }
    use case def <'UC-U-806 L'> 'Repurposing of hardware and materials' :> UseCase {
        doc /* Repurposing of hardware and materials brought to the surface for subsequent missions */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'OP-12 LM';
    }
    use case def <'UC-U-807 L'> 'Conduct of end-of-life operations' :> UseCase {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Use Cases"; }
        satisfy 'TH-02 L';
    }

    use case def <'CONOPS-ARTEMIS'> 'Nominal Artemis Mission' :> OperationalScenario {
        doc /* Nominal Artemis mission: four crew launch on Orion/SLS, two descend in HLS to the lunar South Pole, return to Earth aboard Orion. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Operational Vision"; }
        action <'CONOPS-ARTEMIS-1'> 'Launch four crew to Earth orbit aboard Orion atop SLS' : ScenarioStep {
            @Source { document = "ADD Volume 01 - Artemis"; section = "Operational Vision"; }
            attribute :>> order = 1;
        }
        action <'CONOPS-ARTEMIS-2'> 'Rendezvous Orion with the Human Landing System' : ScenarioStep {
            @Source { document = "ADD Volume 01 - Artemis"; section = "Operational Vision"; }
            attribute :>> order = 2;
        }
        action <'CONOPS-ARTEMIS-3'> 'Descend two crew in HLS to a lunar South Pole site' : ScenarioStep {
            @Source { document = "ADD Volume 01 - Artemis"; section = "Operational Vision"; }
            attribute :>> order = 3;
        }
        action <'CONOPS-ARTEMIS-4'> 'Conduct surface EVAs' : ScenarioStep {
            doc /* Conduct surface EVAs for science, technology, and inspiration. */
            @Source { document = "ADD Volume 01 - Artemis"; section = "Operational Vision"; }
            attribute :>> order = 4;
        }
        action <'CONOPS-ARTEMIS-5'> 'Ascend in HLS to lunar orbit and rendezvous with Orion' : ScenarioStep {
            @Source { document = "ADD Volume 01 - Artemis"; section = "Operational Vision"; }
            attribute :>> order = 5;
        }
        action <'CONOPS-ARTEMIS-6'> 'Return crew to Earth aboard Orion' : ScenarioStep {
            @Source { document = "ADD Volume 01 - Artemis"; section = "Operational Vision"; }
            attribute :>> order = 6;
        }
        action <'CONOPS-ARTEMIS-7'> 'Recover crew and samples after splashdown' : ScenarioStep {
            doc /* Recover crew, samples, and the Orion crew module after splashdown. */
            @Source { document = "ADD Volume 01 - Artemis"; section = "Operational Vision"; }
            attribute :>> order = 7;
        }
        first 'CONOPS-ARTEMIS-1' then 'CONOPS-ARTEMIS-2';
        first 'CONOPS-ARTEMIS-2' then 'CONOPS-ARTEMIS-3';
        first 'CONOPS-ARTEMIS-3' then 'CONOPS-ARTEMIS-4';
        first 'CONOPS-ARTEMIS-4' then 'CONOPS-ARTEMIS-5';
        first 'CONOPS-ARTEMIS-5' then 'CONOPS-ARTEMIS-6';
        first 'CONOPS-ARTEMIS-6' then 'CONOPS-ARTEMIS-7';
    }

}
