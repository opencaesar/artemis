package Functions {
    private import SEMethod::*;
    private import ADDTailoring::*;
    private import StakeholderExpectations::*;
    private import Taxonomy::*;
    private import ConOps::*;
    private import Elements::*;
    private import Gaps::*;
    private import Decisions::*;
    private import Discrepancies::*;
    private import Traces::*;
    private import FunctionAllocations::*;

    // ArchFunction (184)
    action def 'FN-T-101 L' :> ArchFunction {
        doc /* Transport crew from Earth to cislunar space */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-102 L' :> ArchFunction {
        doc /* Transport crew from cislunar space to lunar surface sites in the south pole region */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-103 L' :> ArchFunction {
        doc /* Transport crew from cislunar space to distributed sites outside of the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-104 L' :> ArchFunction {
        doc /* Transport crew from the lunar surface to cislunar space */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-105 L' :> ArchFunction {
        doc /* Transport crew from cislunar space to Earth */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-106 L' :> ArchFunction {
        doc /* Rendezvous, proximity operations, mating and unmating of assets in cislunar space */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-107 L' :> ArchFunction {
        doc /* Enable crew habitation during transit from Earth to cislunar space */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-108 L' :> ArchFunction {
        doc /* Enable crew habitation during transit from cislunar space to lunar surface sites in the south pole region */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-109 L' :> ArchFunction {
        doc /* Enable crew habitation during transit from cislunar space to distributed sites outside of the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-110 L' :> ArchFunction {
        doc /* Enable crew habitation during transit from the lunar surface to cislunar space */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-111 L' :> ArchFunction {
        doc /* Enable crew habitation during transit from cislunar space to Earth */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-112 L' :> ArchFunction {
        doc /* Enable abort(s) to safety */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-113 L' :> ArchFunction {
        doc /* Conduct performance aggregation sequence necessary for crewed landing on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-201 L' :> ArchFunction {
        doc /* Transport a limited amount of cargo (100s of kg) from Earth to south pole region sites on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-202 L' :> ArchFunction {
        doc /* Transport a moderate amount of cargo (1000s of kg) from Earth to south pole region sites on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-203 L' :> ArchFunction {
        doc /* Transport a limited amount of cargo (100s of kg) from Earth to distributed sites outside of the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-204 L' :> ArchFunction {
        doc /* Transport a moderate amount of cargo (1000s of kg) from Earth to distributed sites outside of the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-205 L' :> ArchFunction {
        doc /* Transport a limited amount of cargo (100s of kg) from Earth to the far side of the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-206 L' :> ArchFunction {
        doc /* Transport large asset(s) from Earth to the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-207 L' :> ArchFunction {
        doc /* Transport a small amount of cargo (10s of kg) from the lunar surface to Earth */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-208 L' :> ArchFunction {
        doc /* Transport a large amount of cargo (100s of kg) from the lunar surface to Earth */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-209 L' :> ArchFunction {
        doc /* Transport a small amount of cargo (10s of kg) from the lunar surface to cislunar space */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-210 L' :> ArchFunction {
        doc /* Transport a large amount of cargo (100s of kg) from the lunar surface to cislunar space */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-211 L' :> ArchFunction {
        doc /* Transport a small amount of cargo (10s of kg) from cislunar space to Earth */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-212 L' :> ArchFunction {
        doc /* Transport a large amount of cargo (100s of kg) from cislunar space to Earth */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-301 L' :> ArchFunction {
        doc /* Provide resources to condition refrigerated sample containers during transit from the lunar surface to Earth */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-302 L' :> ArchFunction {
        doc /* Provide resources to condition frozen sample containers during transit from the lunar surface to Earth */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-303 L' :> ArchFunction {
        doc /* Provide resources to condition cryogenic sample containers during transit from the lunar surface to Earth */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-304 L' :> ArchFunction {
        doc /* Provide resources to condition refrigerated sample containers during transit from the lunar surface to cislunar space */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-305 L' :> ArchFunction {
        doc /* Provide resources to condition frozen sample containers during transit from the lunar surface to cislunar space */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-306 L' :> ArchFunction {
        doc /* Provide resources to condition cryogenic sample containers during transit from the lunar surface to cislunar space */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-307 L' :> ArchFunction {
        doc /* Provide resources to condition refrigerated sample containers during transit from cislunar space to Earth */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-308 L' :> ArchFunction {
        doc /* Provide resources to condition frozen sample containers during transit from cislunar space to Earth */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-309 L' :> ArchFunction {
        doc /* Provide resources to condition cryogenic sample containers during transit from cislunar space to Earth */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-401 L' :> ArchFunction {
        doc /* Provide precision landing for crew transport to the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-402 L' :> ArchFunction {
        doc /* Provide precision landing for cargo transport to the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-T-403 L' :> ArchFunction {
        doc /* Enable landing on the lunar surface under all lighting conditions */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-G-101 L' :> ArchFunction {
        doc /* Provide ground services on Earth */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-G-102 L' :> ArchFunction {
        doc /* Stack and integrate system(s) on Earth */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-G-103 L' :> ArchFunction {
        doc /* Manage consumables and propellant */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-G-104 L' :> ArchFunction {
        doc /* Enable vehicle launch(es) */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-G-105 L' :> ArchFunction {
        doc /* Enable multiple launch attempts for vehicle(s) */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-G-106 L' :> ArchFunction {
        doc /* Provide ground services on Earth to support large nuclear assets */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-G-107 L' :> ArchFunction {
        doc /* Enable vehicle launch(es) to support large nuclear assets */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-G-201 L' :> ArchFunction {
        doc /* Recover crew after Earth landing */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-G-202 L' :> ArchFunction {
        doc /* Recover cargo after Earth landing */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-G-203 L' :> ArchFunction {
        doc /* Recover scientific samples and containers promptly after Earth landing and temporarily stow locally to maintain scientific integrity of the samples */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-G-204 L' :> ArchFunction {
        doc /* Transport unconditioned scientific samples in airtight sample containers from the recovery vessel to curation or laboratory facilities, minimizing contamination to/from Earth environment */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-G-205 L' :> ArchFunction {
        doc /* Transport refrigerated scientific samples in airtight conditioned sample containers from the recovery vessel to curation or laboratory facilities, minimizing contamination to/from Earth environment */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-G-206 L' :> ArchFunction {
        doc /* Transport frozen sceintific samples in vacuum-sealed conditioned sample containers from the recovery vessel to curation or laboratory facilities, minimizing contamination to/from Earth environment */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-G-207 L' :> ArchFunction {
        doc /* Transport cryogenic scientific samples in vacuum-sealed conditioned sample containers from the recovery vessel to curation or laboratory facilities, minimizing contamination to/from Earth environment */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-H-101 L' :> ArchFunction {
        doc /* Enable a pressurized, habitable environment on the lunar surface for short durations (days to weeks) */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-H-102 L' :> ArchFunction {
        doc /* Enable a pressurized, habitable environment on the lunar surface for mid-duration (month+) use */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-H-103 L' :> ArchFunction {
        doc /* Enable a pressurized, habitable environment in cislunar space */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-H-201 L' :> ArchFunction {
        doc /* Operate habitation system(s) in uncrewed mode between crewed missions on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-X-101 L' :> ArchFunction {
        doc /* Provide hardware for crew medical care on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-X-103 L' :> ArchFunction {
        doc /* Provide crew countermeasure system(s) to support the crew for mid-durations (month+) on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-X-201 L' :> ArchFunction {
        doc /* Provide in-mission crew training on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-L-101 L' :> ArchFunction {
        doc /* Provide mating between pressurized assets on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-L-201 L' :> ArchFunction {
        doc /* Transfer pressurized cargo into habitable assets on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-L-202 L' :> ArchFunction {
        doc /* Transfer pressurized cargo into habitable assets in cislunar space */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-L-203 L' :> ArchFunction {
        doc /* Transfer water to habitable assets on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-L-205 L' :> ArchFunction {
        doc /* Transfer gases to habitable assets on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-L-301 L' :> ArchFunction {
        doc /* Manage waste from habitable asset(s) on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-L-401 L' :> ArchFunction {
        doc /* Store pressurized cargo on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-L-402 L' :> ArchFunction {
        doc /* Store water on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-L-403 L' :> ArchFunction {
        doc /* Store pressurized gases on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-P-101 L' :> ArchFunction {
        doc /* Generate power in the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-P-102 L' :> ArchFunction {
        doc /* Generate power at multiple distributed locations outside of the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-P-201 L' :> ArchFunction {
        doc /* Store energy at multiple distributed locations outside of the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-P-202 L' :> ArchFunction {
        doc /* Store energy in the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-P-301 L' :> ArchFunction {
        doc /* Distribute power in the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-P-302 L' :> ArchFunction {
        doc /* Distribute power at multiple distributed locations outside of the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-P-305 L' :> ArchFunction {
        doc /* Provide bi-directional power exchange capability */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-P-401 L' :> ArchFunction {
        doc /* Provide power for deployed surface utilization payloads(s) and/or equipment */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-P-402 L' :> ArchFunction {
        doc /* Provide power for deployed external surface utilization payloads(s) and/or equipment for mid- (month+) to long-durations (year+) */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-101 L' :> ArchFunction {
        doc /* Enable crew lunar surface extravehicular activity in sunlit areas and non-PSRs */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-102 L' :> ArchFunction {
        doc /* Enable crew lunar surface extravehicular activity in PSRs */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-103 L' :> ArchFunction {
        doc /* Enable crew lunar surface extravehicular activities at the lunar far side region */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-201 L' :> ArchFunction {
        doc /* Enable the cleaning of EVA equipment and tools */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-202 L' :> ArchFunction {
        doc /* Enable maintaining and servicing of the EVA system in a habitable environment */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-203 L' :> ArchFunction {
        doc /* Ingress/egress from habitable asset(s) to lunar surface vacuum */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-302 L' :> ArchFunction {
        doc /* Enable local unpressurized surface mobility in sunlit areas and non-PSRs in the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-303 L' :> ArchFunction {
        doc /* Enable local unpressurized surface mobility in sunlit areas and non-PSRs at distributed sites on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-304 L' :> ArchFunction {
        doc /* Enable local unpressurized surface mobility in PSRs at the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-305 L' :> ArchFunction {
        doc /* Enable pressurized surface mobility in sunlit areas and non-PSRs */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-401 L' :> ArchFunction {
        doc /* Unload a limited amount of cargo (100s of kg) on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-402 L' :> ArchFunction {
        doc /* Unload a moderate amount of cargo (1000s of kg) on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-403 L' :> ArchFunction {
        doc /* Unload large assets on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-501 L' :> ArchFunction {
        doc /* Reposition a limited amount of cargo (100s of kg) in the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-502 L' :> ArchFunction {
        doc /* Reposition a limited amount of cargo (100s of kg) at distributed sites on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-503 L' :> ArchFunction {
        doc /* Reposition a moderate amount of cargo (1000s of kg) at the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-504 L' :> ArchFunction {
        doc /* Reposition a small amount of unconditioned samples and containers (10s of kg) on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-505 L' :> ArchFunction {
        doc /* Reposition a large amount of unconditioned samples and containers (100s of kg) on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-506 L' :> ArchFunction {
        doc /* Reposition a small amount of refrigerated samples and containers (10s of kg) on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-507 L' :> ArchFunction {
        doc /* Reposition a large amount of refrigerated samples and containers (100s of kg) on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-508 L' :> ArchFunction {
        doc /* Reposition a small amount of frozen samples and containers (10s of kg) on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-509 L' :> ArchFunction {
        doc /* Reposition a large amount of frozen samples and containers (100s of kg) on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-510 L' :> ArchFunction {
        doc /* Reposition a large amount of cryogenic samples and containers (100s of kg) on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-601 L' :> ArchFunction {
        doc /* Relocate exploration assets at the south pole region of the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-602 L' :> ArchFunction {
        doc /* Relocate exploration assets at distributed locations outside of the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-M-701 L' :> ArchFunction {
        doc /* Operate mobility system(s) in uncrewed mode between crew surface missions */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-C-101 L' :> ArchFunction {
        doc /* Provide communications and data exchange between the lunar surface and Earth */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-C-103 L' :> ArchFunction {
        doc /* Provide communications and data exchange between assets on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-C-105 L' :> ArchFunction {
        doc /* Provide high bandwidth, high availability communications and data exchange between the lunar surface and Earth */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-C-106 L' :> ArchFunction {
        doc /* Provide high bandwidth, high availability communications and data exchange between cislunar space and the Earth */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-C-107 L' :> ArchFunction {
        doc /* Provide high bandwidth, high availability communications and data exchange between assets on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-C-108 L' :> ArchFunction {
        doc /* Provide high bandwidth, high availability communications and data exchange between cislunar space and the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-C-201 L' :> ArchFunction {
        doc /* Provide position, navigation, and timing services at the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-C-202 L' :> ArchFunction {
        doc /* Provide position, navigation, and timing services at distributed sites on the near side and outside of the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-C-203 L' :> ArchFunction {
        doc /* Provide position, navigation, and timing services at the far side and outside the south pole region on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-C-204 L' :> ArchFunction {
        doc /* Provide position, navigation, and timing services in cislunar space */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-C-205 L' :> ArchFunction {
        doc /* Provide a coordinated lunar time scale */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-D-101 L' :> ArchFunction {
        doc /* Collect, store, and locally distribute data on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-D-103 L' :> ArchFunction {
        doc /* Collect, store, and locally distribute large volumes of data on the lunar surface sufficient to perform real time analysis for in situ decision making */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-D-105 L' :> ArchFunction {
        doc /* Provide data capabilities, including protection for communication, and interface to support crew medical care on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-D-201 L' :> ArchFunction {
        doc /* Process data locally on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-D-203 L' :> ArchFunction {
        doc /* Process large volumes of data locally on the lunar surface sufficient to perform real time analysis for in situ decision making */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-A-101 L' :> ArchFunction {
        doc /* Provide robotic systems to assist crew in sunlit areas and non-PSRs on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-A-102 L' :> ArchFunction {
        doc /* Provide robotic systems to assist crew in PSRs on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-A-103 L' :> ArchFunction {
        doc /* Provide a robotic system capable of conducting reconnaissance */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-A-104 L' :> ArchFunction {
        doc /* Perform robotic manipulation of payloads, logistics, and/or equipment on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-A-105 L' :> ArchFunction {
        doc /* Interface robotic system(s) with logistics carriers on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-A-201 L' :> ArchFunction {
        doc /* Control robotic system(s) in sunlit areas and non-PSRs on the lunar surface from Earth and/or cislunar space */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-A-202 L' :> ArchFunction {
        doc /* Control robotic system(s) in PSRs on the lunar surface from Earth and/or cislunar space */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-A-301 L' :> ArchFunction {
        doc /* Monitor robotic system(s) performance and health */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-A-302 L' :> ArchFunction {
        doc /* Provide safeguards for automated asset(s) operating near crew */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-A-401 L' :> ArchFunction {
        doc /* Command and control asset(s) from Earth on the lunar surface during uncrewed periods */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-A-402 L' :> ArchFunction {
        doc /* Command and control asset(s) from Earth in cislunar space during uncrewed periods */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-A-403 L' :> ArchFunction {
        doc /* Transition assets between crewed and uncrewed mode on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-A-404 L' :> ArchFunction {
        doc /* Transition assets between crewed and uncrewed mode in cislunar space */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-I-101 L' :> ArchFunction {
        doc /* Collect water/ice from the south pole region of the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-I-102 L' :> ArchFunction {
        doc /* Produce scalable quantities of oxygen from lunar regolith */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-I-103 L' :> ArchFunction {
        doc /* Produce scalable quantities of water from in-situ materials on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-I-104 L' :> ArchFunction {
        doc /* Conduct ISRU utilization payload and/or equipment operations on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-I-105 L' :> ArchFunction {
        doc /* Store locally produced oxygen on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-I-106 L' :> ArchFunction {
        doc /* Store collected water/ice on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-I-107 L' :> ArchFunction {
        doc /* Transport scalable quantities of oxygen produced to exploration elements */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-I-108 L' :> ArchFunction {
        doc /* Transport scalable quantities of water produced to exploration elements */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-I-201 L' :> ArchFunction {
        doc /* Collect regolith at sub-scale to support demonstration using scalable capability */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-I-202 L' :> ArchFunction {
        doc /* Conduct regolith recovery demonstration utilization payload and/or equipment operations on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-I-203 L' :> ArchFunction {
        doc /* Provide storage for collected regolith */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-I-204 L' :> ArchFunction {
        doc /* Process and refine scalable quantities of in-situ feedstock resources on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-I-205 L' :> ArchFunction {
        doc /* Conduct autonomous construction utilization payload and/or equipment operations on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-I-206 L' :> ArchFunction {
        doc /* Conduct advanced manufacturing utilization payload and/or equipment operations on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-I-207 L' :> ArchFunction {
        doc /* Conduct regolith-based additive/subtractive manufacturing utilization payload and/or equipment operations on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-101 L' :> ArchFunction {
        doc /* Observe and sense the lunar surface from lunar orbit */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-102 L' :> ArchFunction {
        doc /* Capture imagery on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-103 L' :> ArchFunction {
        doc /* Conduct resource identification utilization payload and/or equipment operations on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-203 L' :> ArchFunction {
        doc /* Provide extravehicular utilization accommodation, interfaces, and resources, operable during crewed and uncrewed increments, on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-204 L' :> ArchFunction {
        doc /* Provide intravehicular activity facilities, utilization accommodation, and resources, operable during crewed and uncrewed increments, on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-206 L' :> ArchFunction {
        doc /* Provide intravehicular utilization accommodation and resources during crew transit between Earth and cislunar space */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-301 L' :> ArchFunction {
        doc /* Provide capability to recover and package subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and sunlit regions on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-302 L' :> ArchFunction {
        doc /* Provide capability to recover and package subsurface samples, maintaining scientific integrity of the samples, from PSRs on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-303 L' :> ArchFunction {
        doc /* Provide capability to recover and package surface and/or shallow subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and sunlit regions on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-304 L' :> ArchFunction {
        doc /* Provide capability to recover and package surface and/or shallow subsurface samples, maintaining scientific integrity of the samples, from PSRs on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-305 L' :> ArchFunction {
        doc /* Provide capability to recover and package deep subsurface samples, including drill cores, maintaining scientific integrity of the samples, from non-PSRs and sunlit regions on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-306 L' :> ArchFunction {
        doc /* Provide capability to recover and package deep subsurface samples, including drill cores, maintaining scientific integrity of the samples, from PSRs on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-401 L' :> ArchFunction {
        doc /* Stow collected unconditioned samples on exploration assets while on the lunar surface, while maintaining scientific integrity of the samples */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-402 L' :> ArchFunction {
        doc /* Stow refrigerated samples during transport from the Lunar Surface to Earth, while maintaining scientific integrity of samples */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-403 L' :> ArchFunction {
        doc /* Stow frozen samples during transport from the Lunar Surface to Earth, while maintaining scientific integrity of samples */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-404 L' :> ArchFunction {
        doc /* Stow cryogenic samples during transport from the Lunar Surface to Earth, while maintaining scientific integrity of samples */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-405 L' :> ArchFunction {
        doc /* Stow refrigerated samples during transport from the Lunar Surface to cislunar space, while maintaining scientific integrity of samples */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-406 L' :> ArchFunction {
        doc /* Stow frozen samples during transport from the Lunar Surface to cislunar space, while maintaining scientific integrity of samples */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-407 L' :> ArchFunction {
        doc /* Stow cryogenic samples during transport from the Lunar Surface to cislunar space, while maintaining scientific integrity of samples */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-408 L' :> ArchFunction {
        doc /* Stow refrigerated samples during transport from cislunar space to Earth, while maintaining scientific integrity of samples */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-409 L' :> ArchFunction {
        doc /* Stow frozen samples during transport from cislunar space to Earth, while maintaining scientific integrity of samples */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-410 L' :> ArchFunction {
        doc /* Stow cryogenic samples during transport from cislunar space to Earth, while maintaining scientific integrity of samples */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-411 L' :> ArchFunction {
        doc /* Stow collected refrigerated samples on exploration assets while on the lunar surface, while maintaining scientific integrity of the samples */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-412 L' :> ArchFunction {
        doc /* Stow collected frozen samples on exploration assets while on the lunar surface, while maintaining scientific integrity of the samples */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-413 L' :> ArchFunction {
        doc /* Stow collected cryogenic samples on exploration assets while on the lunar surface, while maintaining scientific integrity of the samples */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-414 L' :> ArchFunction {
        doc /* Provide resources to condition refrigerated sample containers on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-415 L' :> ArchFunction {
        doc /* Provide resources to condition frozen sample containers on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-416 L' :> ArchFunction {
        doc /* Provide resources to condition cryogenic sample containers on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-501 L' :> ArchFunction {
        doc /* Provide capability to access residual propellant from surface assets */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-502 L' :> ArchFunction {
        doc /* Transfer propellant between assets on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-503 L' :> ArchFunction {
        doc /* Provide storage of cryogenic propellant on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-504 L' :> ArchFunction {
        doc /* Provide storage of cryogenic propellant in space */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-505 L' :> ArchFunction {
        doc /* Provide storage of non-cryogenic propellant in space */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-506 L' :> ArchFunction {
        doc /* Provide storage of non-cryogenic propellant on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-507 L' :> ArchFunction {
        doc /* Conduct fluid and propellant transfer utilization payload and/or equipment operations on the lunar surface */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-509 L' :> ArchFunction {
        doc /* Provide propellant management system(s) in partial gravity environment */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-601 L' :> ArchFunction {
        doc /* Conduct bioregenerative ECLSS utilization payload and/or equipment operations */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }
    action def 'FN-U-602 L' :> ArchFunction {
        doc /* Conduct plant growth utilization payload and/or equipment operations */
        attribute :>> source = "Decomposition workbook: Functions CLEAN";
        attribute :>> destinations = ("Moon");
    }

}
