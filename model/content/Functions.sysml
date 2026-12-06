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
    private import Judgments::*;
    private import Traces::*;
    private import Campaigns::*;
    private import OperationalVision::*;
    private import Strategy::*;

    action def <'FN-T-101 L'> 'Transport crew from Earth to cislunar space' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-102 L'> 'Transport crew from cislunar space to south pole sites' :> ArchFunction {
        doc /* Transport crew from cislunar space to lunar surface sites in the south pole region */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-103 L'> 'Transport crew from cislunar space to distributed sites' :> ArchFunction {
        doc /* Transport crew from cislunar space to distributed sites outside of the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-104 L'> 'Transport crew from the lunar surface to cislunar space' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-105 L'> 'Transport crew from cislunar space to Earth' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-106 L'> 'Rendezvous and mate assets in cislunar space' :> ArchFunction {
        doc /* Rendezvous, proximity operations, mating and unmating of assets in cislunar space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-107 L'> 'Enable crew habitation from Earth to cislunar space' :> ArchFunction {
        doc /* Enable crew habitation during transit from Earth to cislunar space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-108 L'> 'Enable crew habitation in transit to south pole sites' :> ArchFunction {
        doc /* Enable crew habitation during transit from cislunar space to lunar surface sites in the south pole region */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-109 L'> 'Enable crew habitation in transit to distributed sites' :> ArchFunction {
        doc /* Enable crew habitation during transit from cislunar space to distributed sites outside of the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-110 L'> 'Enable crew habitation from lunar surface to cislunar space' :> ArchFunction {
        doc /* Enable crew habitation during transit from the lunar surface to cislunar space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-111 L'> 'Enable crew habitation from cislunar space to Earth' :> ArchFunction {
        doc /* Enable crew habitation during transit from cislunar space to Earth */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-112 L'> 'Enable aborts to safety' :> ArchFunction {
        doc /* Enable abort(s) to safety */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-113 L'> 'Conduct performance aggregation for crewed lunar landing' :> ArchFunction {
        doc /* Conduct performance aggregation sequence necessary for crewed landing on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-201 L'> 'Transport limited cargo from Earth to south pole sites' :> ArchFunction {
        doc /* Transport a limited amount of cargo (100s of kg) from Earth to south pole region sites on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-202 L'> 'Transport moderate cargo from Earth to south pole sites' :> ArchFunction {
        doc /* Transport a moderate amount of cargo (1000s of kg) from Earth to south pole region sites on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-203 L'> 'Transport limited cargo from Earth to distributed sites' :> ArchFunction {
        doc /* Transport a limited amount of cargo (100s of kg) from Earth to distributed sites outside of the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-204 L'> 'Transport moderate cargo from Earth to distributed sites' :> ArchFunction {
        doc /* Transport a moderate amount of cargo (1000s of kg) from Earth to distributed sites outside of the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-205 L'> 'Transport limited cargo from Earth to the lunar far side' :> ArchFunction {
        doc /* Transport a limited amount of cargo (100s of kg) from Earth to the far side of the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-206 L'> 'Transport large assets from Earth to the lunar surface' :> ArchFunction {
        doc /* Transport large asset(s) from Earth to the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-207 L'> 'Transport small cargo from lunar surface to Earth' :> ArchFunction {
        doc /* Transport a small amount of cargo (10s of kg) from the lunar surface to Earth */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-208 L'> 'Transport large cargo from lunar surface to Earth' :> ArchFunction {
        doc /* Transport a large amount of cargo (100s of kg) from the lunar surface to Earth */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-209 L'> 'Transport small cargo from lunar surface to cislunar space' :> ArchFunction {
        doc /* Transport a small amount of cargo (10s of kg) from the lunar surface to cislunar space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-210 L'> 'Transport large cargo from lunar surface to cislunar space' :> ArchFunction {
        doc /* Transport a large amount of cargo (100s of kg) from the lunar surface to cislunar space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-211 L'> 'Transport small cargo from cislunar space to Earth' :> ArchFunction {
        doc /* Transport a small amount of cargo (10s of kg) from cislunar space to Earth */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-212 L'> 'Transport large cargo from cislunar space to Earth' :> ArchFunction {
        doc /* Transport a large amount of cargo (100s of kg) from cislunar space to Earth */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-301 L'> 'Condition refrigerated samples from lunar surface to Earth' :> ArchFunction {
        doc /* Provide resources to condition refrigerated sample containers during transit from the lunar surface to Earth */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-302 L'> 'Condition frozen samples from lunar surface to Earth' :> ArchFunction {
        doc /* Provide resources to condition frozen sample containers during transit from the lunar surface to Earth */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-303 L'> 'Condition cryogenic samples from lunar surface to Earth' :> ArchFunction {
        doc /* Provide resources to condition cryogenic sample containers during transit from the lunar surface to Earth */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-304 L'> 'Condition refrigerated samples in transit to cislunar space' :> ArchFunction {
        doc /* Provide resources to condition refrigerated sample containers during transit from the lunar surface to cislunar space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-305 L'> 'Condition frozen samples in transit to cislunar space' :> ArchFunction {
        doc /* Provide resources to condition frozen sample containers during transit from the lunar surface to cislunar space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-306 L'> 'Condition cryogenic samples in transit to cislunar space' :> ArchFunction {
        doc /* Provide resources to condition cryogenic sample containers during transit from the lunar surface to cislunar space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-307 L'> 'Condition refrigerated samples from cislunar space to Earth' :> ArchFunction {
        doc /* Provide resources to condition refrigerated sample containers during transit from cislunar space to Earth */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-308 L'> 'Condition frozen samples from cislunar space to Earth' :> ArchFunction {
        doc /* Provide resources to condition frozen sample containers during transit from cislunar space to Earth */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-309 L'> 'Condition cryogenic samples from cislunar space to Earth' :> ArchFunction {
        doc /* Provide resources to condition cryogenic sample containers during transit from cislunar space to Earth */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-401 L'> 'Provide precision landing for crew transport' :> ArchFunction {
        doc /* Provide precision landing for crew transport to the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-402 L'> 'Provide precision landing for cargo transport' :> ArchFunction {
        doc /* Provide precision landing for cargo transport to the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-T-403 L'> 'Enable lunar landing under all lighting conditions' :> ArchFunction {
        doc /* Enable landing on the lunar surface under all lighting conditions */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-G-101 L'> 'Provide ground services on Earth' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-G-102 L'> 'Stack and integrate systems on Earth' :> ArchFunction {
        doc /* Stack and integrate system(s) on Earth */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-G-103 L'> 'Manage consumables and propellant' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-G-104 L'> 'Enable vehicle launches' :> ArchFunction {
        doc /* Enable vehicle launch(es) */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-G-105 L'> 'Enable multiple launch attempts for vehicles' :> ArchFunction {
        doc /* Enable multiple launch attempts for vehicle(s) */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-G-106 L'> 'Provide ground services for large nuclear assets' :> ArchFunction {
        doc /* Provide ground services on Earth to support large nuclear assets */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-G-107 L'> 'Enable vehicle launches for large nuclear assets' :> ArchFunction {
        doc /* Enable vehicle launch(es) to support large nuclear assets */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-G-201 L'> 'Recover crew after Earth landing' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-G-202 L'> 'Recover cargo after Earth landing' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-G-203 L'> 'Recover and stow scientific samples after Earth landing' :> ArchFunction {
        doc /* Recover scientific samples and containers promptly after Earth landing and temporarily stow locally to maintain scientific integrity of the samples */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-G-204 L'> 'Transport unconditioned samples to curation facilities' :> ArchFunction {
        doc /* Transport unconditioned scientific samples in airtight sample containers from the recovery vessel to curation or laboratory facilities, minimizing contamination to/from Earth environment */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-G-205 L'> 'Transport refrigerated samples to curation facilities' :> ArchFunction {
        doc /* Transport refrigerated scientific samples in airtight conditioned sample containers from the recovery vessel to curation or laboratory facilities, minimizing contamination to/from Earth environment */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-G-206 L'> 'Transport frozen samples to curation facilities' :> ArchFunction {
        doc /* Transport frozen sceintific samples in vacuum-sealed conditioned sample containers from the recovery vessel to curation or laboratory facilities, minimizing contamination to/from Earth environment */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-G-207 L'> 'Transport cryogenic samples to curation facilities' :> ArchFunction {
        doc /* Transport cryogenic scientific samples in vacuum-sealed conditioned sample containers from the recovery vessel to curation or laboratory facilities, minimizing contamination to/from Earth environment */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-H-101 L'> 'Enable short-duration habitation on the lunar surface' :> ArchFunction {
        doc /* Enable a pressurized, habitable environment on the lunar surface for short durations (days to weeks) */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-H-102 L'> 'Enable mid-duration habitation on the lunar surface' :> ArchFunction {
        doc /* Enable a pressurized, habitable environment on the lunar surface for mid-duration (month+) use */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-H-103 L'> 'Enable a pressurized habitable environment in cislunar space' :> ArchFunction {
        doc /* Enable a pressurized, habitable environment in cislunar space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-H-201 L'> 'Operate lunar habitation systems in uncrewed mode' :> ArchFunction {
        doc /* Operate habitation system(s) in uncrewed mode between crewed missions on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-X-101 L'> 'Provide hardware for crew medical care on the lunar surface' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-X-103 L'> 'Provide crew countermeasure systems for mid-durations' :> ArchFunction {
        doc /* Provide crew countermeasure system(s) to support the crew for mid-durations (month+) on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-X-201 L'> 'Provide in-mission crew training on the lunar surface' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-L-101 L'> 'Provide mating between pressurized lunar surface assets' :> ArchFunction {
        doc /* Provide mating between pressurized assets on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-L-201 L'> 'Transfer pressurized cargo on the lunar surface' :> ArchFunction {
        doc /* Transfer pressurized cargo into habitable assets on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-L-202 L'> 'Transfer pressurized cargo in cislunar space' :> ArchFunction {
        doc /* Transfer pressurized cargo into habitable assets in cislunar space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-L-203 L'> 'Transfer water to habitable assets on the lunar surface' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-L-205 L'> 'Transfer gases to habitable assets on the lunar surface' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-L-301 L'> 'Manage waste from habitable assets on the lunar surface' :> ArchFunction {
        doc /* Manage waste from habitable asset(s) on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-L-401 L'> 'Store pressurized cargo on the lunar surface' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-L-402 L'> 'Store water on the lunar surface' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-L-403 L'> 'Store pressurized gases on the lunar surface' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-P-101 L'> 'Generate power in the south pole region' :> ArchFunction {
        doc /* Generate power in the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-P-102 L'> 'Generate power at distributed locations' :> ArchFunction {
        doc /* Generate power at multiple distributed locations outside of the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-P-201 L'> 'Store energy at distributed locations' :> ArchFunction {
        doc /* Store energy at multiple distributed locations outside of the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-P-202 L'> 'Store energy in the south pole region' :> ArchFunction {
        doc /* Store energy in the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-P-301 L'> 'Distribute power in the south pole region' :> ArchFunction {
        doc /* Distribute power in the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-P-302 L'> 'Distribute power at distributed locations' :> ArchFunction {
        doc /* Distribute power at multiple distributed locations outside of the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-P-305 L'> 'Provide bi-directional power exchange capability' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-P-401 L'> 'Provide power for deployed surface utilization payloads' :> ArchFunction {
        doc /* Provide power for deployed surface utilization payloads(s) and/or equipment */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-P-402 L'> 'Provide long-duration power for external surface payloads' :> ArchFunction {
        doc /* Provide power for deployed external surface utilization payloads(s) and/or equipment for mid- (month+) to long-durations (year+) */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-101 L'> 'Enable crew lunar EVA in sunlit areas and non-PSRs' :> ArchFunction {
        doc /* Enable crew lunar surface extravehicular activity in sunlit areas and non-PSRs */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-102 L'> 'Enable crew lunar EVA in PSRs' :> ArchFunction {
        doc /* Enable crew lunar surface extravehicular activity in PSRs */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-103 L'> 'Enable crew lunar EVA in the far side region' :> ArchFunction {
        doc /* Enable crew lunar surface extravehicular activities at the lunar far side region */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-201 L'> 'Enable the cleaning of EVA equipment and tools' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-202 L'> 'Enable maintaining and servicing of the EVA system' :> ArchFunction {
        doc /* Enable maintaining and servicing of the EVA system in a habitable environment */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-203 L'> 'Ingress and egress between habitable assets and vacuum' :> ArchFunction {
        doc /* Ingress/egress from habitable asset(s) to lunar surface vacuum */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-302 L'> 'Enable unpressurized mobility in sunlit south pole areas' :> ArchFunction {
        doc /* Enable local unpressurized surface mobility in sunlit areas and non-PSRs in the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-303 L'> 'Enable unpressurized mobility in sunlit distributed sites' :> ArchFunction {
        doc /* Enable local unpressurized surface mobility in sunlit areas and non-PSRs at distributed sites on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-304 L'> 'Enable unpressurized mobility in south pole PSRs' :> ArchFunction {
        doc /* Enable local unpressurized surface mobility in PSRs at the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-305 L'> 'Enable pressurized mobility in sunlit areas and non-PSRs' :> ArchFunction {
        doc /* Enable pressurized surface mobility in sunlit areas and non-PSRs */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-401 L'> 'Unload limited cargo on the lunar surface' :> ArchFunction {
        doc /* Unload a limited amount of cargo (100s of kg) on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-402 L'> 'Unload moderate cargo on the lunar surface' :> ArchFunction {
        doc /* Unload a moderate amount of cargo (1000s of kg) on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-403 L'> 'Unload large assets on the lunar surface' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-501 L'> 'Reposition limited cargo in the south pole region' :> ArchFunction {
        doc /* Reposition a limited amount of cargo (100s of kg) in the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-502 L'> 'Reposition limited cargo at distributed sites' :> ArchFunction {
        doc /* Reposition a limited amount of cargo (100s of kg) at distributed sites on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-503 L'> 'Reposition moderate cargo in the south pole region' :> ArchFunction {
        doc /* Reposition a moderate amount of cargo (1000s of kg) at the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-504 L'> 'Reposition small amounts of unconditioned samples' :> ArchFunction {
        doc /* Reposition a small amount of unconditioned samples and containers (10s of kg) on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-505 L'> 'Reposition large amounts of unconditioned samples' :> ArchFunction {
        doc /* Reposition a large amount of unconditioned samples and containers (100s of kg) on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-506 L'> 'Reposition small amounts of refrigerated samples' :> ArchFunction {
        doc /* Reposition a small amount of refrigerated samples and containers (10s of kg) on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-507 L'> 'Reposition large amounts of refrigerated samples' :> ArchFunction {
        doc /* Reposition a large amount of refrigerated samples and containers (100s of kg) on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-508 L'> 'Reposition small amounts of frozen samples' :> ArchFunction {
        doc /* Reposition a small amount of frozen samples and containers (10s of kg) on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-509 L'> 'Reposition large amounts of frozen samples' :> ArchFunction {
        doc /* Reposition a large amount of frozen samples and containers (100s of kg) on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-510 L'> 'Reposition large amounts of cryogenic samples' :> ArchFunction {
        doc /* Reposition a large amount of cryogenic samples and containers (100s of kg) on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-601 L'> 'Relocate exploration assets in the south pole region' :> ArchFunction {
        doc /* Relocate exploration assets at the south pole region of the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-602 L'> 'Relocate exploration assets at distributed locations' :> ArchFunction {
        doc /* Relocate exploration assets at distributed locations outside of the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-M-701 L'> 'Operate mobility systems in uncrewed mode between missions' :> ArchFunction {
        doc /* Operate mobility system(s) in uncrewed mode between crew surface missions */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-C-101 L'> 'Provide communications between the lunar surface and Earth' :> ArchFunction {
        doc /* Provide communications and data exchange between the lunar surface and Earth */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-C-103 L'> 'Provide communications between assets on the lunar surface' :> ArchFunction {
        doc /* Provide communications and data exchange between assets on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-C-105 L'> 'Provide high bandwidth surface to Earth communications' :> ArchFunction {
        doc /* Provide high bandwidth, high availability communications and data exchange between the lunar surface and Earth */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-C-106 L'> 'Provide high bandwidth cislunar to Earth communications' :> ArchFunction {
        doc /* Provide high bandwidth, high availability communications and data exchange between cislunar space and the Earth */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-C-107 L'> 'Provide high bandwidth communications between surface assets' :> ArchFunction {
        doc /* Provide high bandwidth, high availability communications and data exchange between assets on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-C-108 L'> 'Provide high bandwidth cislunar to surface communications' :> ArchFunction {
        doc /* Provide high bandwidth, high availability communications and data exchange between cislunar space and the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-C-201 L'> 'Provide PNT services in the south pole region' :> ArchFunction {
        doc /* Provide position, navigation, and timing services at the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-C-202 L'> 'Provide PNT services at distributed near side sites' :> ArchFunction {
        doc /* Provide position, navigation, and timing services at distributed sites on the near side and outside of the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-C-203 L'> 'Provide PNT services on the lunar far side' :> ArchFunction {
        doc /* Provide position, navigation, and timing services at the far side and outside the south pole region on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-C-204 L'> 'Provide PNT services in cislunar space' :> ArchFunction {
        doc /* Provide position, navigation, and timing services in cislunar space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-C-205 L'> 'Provide a coordinated lunar time scale' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-D-101 L'> 'Collect and distribute data on the lunar surface' :> ArchFunction {
        doc /* Collect, store, and locally distribute data on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-D-103 L'> 'Collect and distribute large volumes of surface data' :> ArchFunction {
        doc /* Collect, store, and locally distribute large volumes of data on the lunar surface sufficient to perform real time analysis for in situ decision making */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-D-105 L'> 'Provide data capabilities for crew medical care' :> ArchFunction {
        doc /* Provide data capabilities, including protection for communication, and interface to support crew medical care on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-D-201 L'> 'Process data locally on the lunar surface' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-D-203 L'> 'Process large data volumes locally for real time analysis' :> ArchFunction {
        doc /* Process large volumes of data locally on the lunar surface sufficient to perform real time analysis for in situ decision making */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-A-101 L'> 'Provide robotic systems to assist crew in sunlit areas' :> ArchFunction {
        doc /* Provide robotic systems to assist crew in sunlit areas and non-PSRs on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-A-102 L'> 'Provide robotic systems to assist crew in PSRs' :> ArchFunction {
        doc /* Provide robotic systems to assist crew in PSRs on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-A-103 L'> 'Provide a robotic system for reconnaissance' :> ArchFunction {
        doc /* Provide a robotic system capable of conducting reconnaissance */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-A-104 L'> 'Perform robotic manipulation of payloads and equipment' :> ArchFunction {
        doc /* Perform robotic manipulation of payloads, logistics, and/or equipment on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-A-105 L'> 'Interface robotic systems with logistics carriers' :> ArchFunction {
        doc /* Interface robotic system(s) with logistics carriers on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-A-201 L'> 'Control robotic systems in sunlit areas and non-PSRs' :> ArchFunction {
        doc /* Control robotic system(s) in sunlit areas and non-PSRs on the lunar surface from Earth and/or cislunar space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-A-202 L'> 'Control robotic systems in PSRs' :> ArchFunction {
        doc /* Control robotic system(s) in PSRs on the lunar surface from Earth and/or cislunar space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-A-301 L'> 'Monitor robotic system performance and health' :> ArchFunction {
        doc /* Monitor robotic system(s) performance and health */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-A-302 L'> 'Provide safeguards for automated assets operating near crew' :> ArchFunction {
        doc /* Provide safeguards for automated asset(s) operating near crew */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-A-401 L'> 'Command and control lunar surface assets from Earth' :> ArchFunction {
        doc /* Command and control asset(s) from Earth on the lunar surface during uncrewed periods */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-A-402 L'> 'Command and control cislunar assets from Earth' :> ArchFunction {
        doc /* Command and control asset(s) from Earth in cislunar space during uncrewed periods */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-A-403 L'> 'Transition surface assets between crewed and uncrewed mode' :> ArchFunction {
        doc /* Transition assets between crewed and uncrewed mode on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-A-404 L'> 'Transition cislunar assets between crewed and uncrewed mode' :> ArchFunction {
        doc /* Transition assets between crewed and uncrewed mode in cislunar space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-I-101 L'> 'Collect water and ice from the south pole region' :> ArchFunction {
        doc /* Collect water/ice from the south pole region of the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-I-102 L'> 'Produce scalable quantities of oxygen from lunar regolith' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-I-103 L'> 'Produce scalable quantities of water from in-situ materials' :> ArchFunction {
        doc /* Produce scalable quantities of water from in-situ materials on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-I-104 L'> 'Conduct ISRU utilization payload operations' :> ArchFunction {
        doc /* Conduct ISRU utilization payload and/or equipment operations on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-I-105 L'> 'Store locally produced oxygen on the lunar surface' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-I-106 L'> 'Store collected water and ice on the lunar surface' :> ArchFunction {
        doc /* Store collected water/ice on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-I-107 L'> 'Transport produced oxygen to exploration elements' :> ArchFunction {
        doc /* Transport scalable quantities of oxygen produced to exploration elements */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-I-108 L'> 'Transport produced water to exploration elements' :> ArchFunction {
        doc /* Transport scalable quantities of water produced to exploration elements */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-I-201 L'> 'Collect regolith at sub-scale for demonstration' :> ArchFunction {
        doc /* Collect regolith at sub-scale to support demonstration using scalable capability */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-I-202 L'> 'Conduct regolith recovery demonstration payload operations' :> ArchFunction {
        doc /* Conduct regolith recovery demonstration utilization payload and/or equipment operations on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-I-203 L'> 'Provide storage for collected regolith' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-I-204 L'> 'Process and refine in-situ feedstock resources' :> ArchFunction {
        doc /* Process and refine scalable quantities of in-situ feedstock resources on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-I-205 L'> 'Conduct autonomous construction payload operations' :> ArchFunction {
        doc /* Conduct autonomous construction utilization payload and/or equipment operations on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-I-206 L'> 'Conduct advanced manufacturing payload operations' :> ArchFunction {
        doc /* Conduct advanced manufacturing utilization payload and/or equipment operations on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-I-207 L'> 'Conduct regolith-based manufacturing payload operations' :> ArchFunction {
        doc /* Conduct regolith-based additive/subtractive manufacturing utilization payload and/or equipment operations on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-101 L'> 'Observe and sense the lunar surface from lunar orbit' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-102 L'> 'Capture imagery on the lunar surface' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-103 L'> 'Conduct resource identification payload operations' :> ArchFunction {
        doc /* Conduct resource identification utilization payload and/or equipment operations on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-203 L'> 'Provide extravehicular utilization accommodation' :> ArchFunction {
        doc /* Provide extravehicular utilization accommodation, interfaces, and resources, operable during crewed and uncrewed increments, on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-204 L'> 'Provide intravehicular activity facilities and resources' :> ArchFunction {
        doc /* Provide intravehicular activity facilities, utilization accommodation, and resources, operable during crewed and uncrewed increments, on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-206 L'> 'Provide intravehicular utilization accommodation in transit' :> ArchFunction {
        doc /* Provide intravehicular utilization accommodation and resources during crew transit between Earth and cislunar space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-301 L'> 'Recover and package subsurface samples from sunlit regions' :> ArchFunction {
        doc /* Provide capability to recover and package subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and sunlit regions on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-302 L'> 'Recover and package subsurface samples from PSRs' :> ArchFunction {
        doc /* Provide capability to recover and package subsurface samples, maintaining scientific integrity of the samples, from PSRs on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-303 L'> 'Recover and package surface samples from sunlit regions' :> ArchFunction {
        doc /* Provide capability to recover and package surface and/or shallow subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and sunlit regions on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-304 L'> 'Recover and package surface samples from PSRs' :> ArchFunction {
        doc /* Provide capability to recover and package surface and/or shallow subsurface samples, maintaining scientific integrity of the samples, from PSRs on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-305 L'> 'Recover and package deep samples from sunlit regions' :> ArchFunction {
        doc /* Provide capability to recover and package deep subsurface samples, including drill cores, maintaining scientific integrity of the samples, from non-PSRs and sunlit regions on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-306 L'> 'Recover and package deep samples from PSRs' :> ArchFunction {
        doc /* Provide capability to recover and package deep subsurface samples, including drill cores, maintaining scientific integrity of the samples, from PSRs on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-401 L'> 'Stow collected unconditioned samples on the lunar surface' :> ArchFunction {
        doc /* Stow collected unconditioned samples on exploration assets while on the lunar surface, while maintaining scientific integrity of the samples */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-402 L'> 'Stow refrigerated samples from lunar surface to Earth' :> ArchFunction {
        doc /* Stow refrigerated samples during transport from the Lunar Surface to Earth, while maintaining scientific integrity of samples */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-403 L'> 'Stow frozen samples from lunar surface to Earth' :> ArchFunction {
        doc /* Stow frozen samples during transport from the Lunar Surface to Earth, while maintaining scientific integrity of samples */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-404 L'> 'Stow cryogenic samples from lunar surface to Earth' :> ArchFunction {
        doc /* Stow cryogenic samples during transport from the Lunar Surface to Earth, while maintaining scientific integrity of samples */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-405 L'> 'Stow refrigerated samples from surface to cislunar space' :> ArchFunction {
        doc /* Stow refrigerated samples during transport from the Lunar Surface to cislunar space, while maintaining scientific integrity of samples */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-406 L'> 'Stow frozen samples from surface to cislunar space' :> ArchFunction {
        doc /* Stow frozen samples during transport from the Lunar Surface to cislunar space, while maintaining scientific integrity of samples */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-407 L'> 'Stow cryogenic samples from surface to cislunar space' :> ArchFunction {
        doc /* Stow cryogenic samples during transport from the Lunar Surface to cislunar space, while maintaining scientific integrity of samples */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-408 L'> 'Stow refrigerated samples from cislunar space to Earth' :> ArchFunction {
        doc /* Stow refrigerated samples during transport from cislunar space to Earth, while maintaining scientific integrity of samples */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-409 L'> 'Stow frozen samples from cislunar space to Earth' :> ArchFunction {
        doc /* Stow frozen samples during transport from cislunar space to Earth, while maintaining scientific integrity of samples */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-410 L'> 'Stow cryogenic samples from cislunar space to Earth' :> ArchFunction {
        doc /* Stow cryogenic samples during transport from cislunar space to Earth, while maintaining scientific integrity of samples */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-411 L'> 'Stow collected refrigerated samples on the lunar surface' :> ArchFunction {
        doc /* Stow collected refrigerated samples on exploration assets while on the lunar surface, while maintaining scientific integrity of the samples */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-412 L'> 'Stow collected frozen samples on the lunar surface' :> ArchFunction {
        doc /* Stow collected frozen samples on exploration assets while on the lunar surface, while maintaining scientific integrity of the samples */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-413 L'> 'Stow collected cryogenic samples on the lunar surface' :> ArchFunction {
        doc /* Stow collected cryogenic samples on exploration assets while on the lunar surface, while maintaining scientific integrity of the samples */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-414 L'> 'Condition refrigerated samples on the lunar surface' :> ArchFunction {
        doc /* Provide resources to condition refrigerated sample containers on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-415 L'> 'Condition frozen samples on the lunar surface' :> ArchFunction {
        doc /* Provide resources to condition frozen sample containers on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-416 L'> 'Condition cryogenic samples on the lunar surface' :> ArchFunction {
        doc /* Provide resources to condition cryogenic sample containers on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-501 L'> 'Access residual propellant from surface assets' :> ArchFunction {
        doc /* Provide capability to access residual propellant from surface assets */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-502 L'> 'Transfer propellant between assets on the lunar surface' :> ArchFunction {
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-503 L'> 'Store cryogenic propellant on the lunar surface' :> ArchFunction {
        doc /* Provide storage of cryogenic propellant on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-504 L'> 'Store cryogenic propellant in space' :> ArchFunction {
        doc /* Provide storage of cryogenic propellant in space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-505 L'> 'Store non-cryogenic propellant in space' :> ArchFunction {
        doc /* Provide storage of non-cryogenic propellant in space */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-506 L'> 'Store non-cryogenic propellant on the lunar surface' :> ArchFunction {
        doc /* Provide storage of non-cryogenic propellant on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-507 L'> 'Conduct fluid and propellant transfer payload operations' :> ArchFunction {
        doc /* Conduct fluid and propellant transfer utilization payload and/or equipment operations on the lunar surface */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-509 L'> 'Provide propellant management in partial gravity' :> ArchFunction {
        doc /* Provide propellant management system(s) in partial gravity environment */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-601 L'> 'Conduct bioregenerative ECLSS payload operations' :> ArchFunction {
        doc /* Conduct bioregenerative ECLSS utilization payload and/or equipment operations */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }
    action def <'FN-U-602 L'> 'Conduct plant growth payload operations' :> ArchFunction {
        doc /* Conduct plant growth utilization payload and/or equipment operations */
        @Source { document = "Lunar Objective Decomposition (2026)"; section = "Functions"; }
        attribute :>> destinations = ("Moon");
    }

}
