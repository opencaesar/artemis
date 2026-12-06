library package ADDTailoring {
    doc /* ADD-specific kinds, each specializing a SE Handbook concept. */
    private import SEMethod::*;

    requirement def ExplorationNeed :> Need {
        doc /* Top-level need of the human exploration architecture. */
    }
    concern def ValuePillar :> Concern {
        doc /* Pillar of the exploration value proposition. */
    }
    concern def RecurringTenet :> Concern {
        doc /* Cross-cutting tenet guiding how objectives are pursued. */
    }
    part def ArchStakeholder :> Stakeholder {
        doc /* Party engaging with the architecture. */
    }
    requirement def ObjectiveGoal :> Goal {
        doc /* Goal grouping exploration objectives (e.g. LPS). */
        attribute category : ScalarValues::String[0..1];
    }
    requirement def ExplorationObjective :> Objective {
        doc /* Agency human exploration objective. */
        attribute destinations : ScalarValues::String[0..*];
    }
    requirement def PhaseObjective :> Objective {
        doc /* Moon Base phase objective. */
        attribute label : ScalarValues::String[0..1];
    }
    requirement def SuccessCriterion :> MissionSuccessCriterion {
        doc /* Success criteria of a phase objective. */
    }
    use case def UseCase :> Scenario {
        doc /* Operation executed to produce characteristics/needs. */
    }
    use case def OperationalScenario :> Scenario {
        doc /* Time-sequenced ConOps scenario. */
    }
    action def ScenarioStep :> Function {
        doc /* Step of an operational scenario. */
        attribute order : ScalarValues::Integer[0..1];
    }
    action def ArchFunction :> Function {
        doc /* Action the architecture performs to complete use cases. */
        attribute destinations : ScalarValues::String[0..*];
    }
    viewpoint def SubArchitectureViewpoint {
        doc /* The concerns a sub-architecture addresses. */
    }
    view def SubArchitecture :> View {
        doc /* Tightly coupled group of elements, functions, capabilities. */
        attribute letter : ScalarValues::String[0..1];
        viewpoint vp : SubArchitectureViewpoint;
    }
    view def FunctionalArea :> View {
        doc /* Functional area within a sub-architecture. */
    }
    occurrence def Segment :> MissionPhase {
        doc /* Portion of the architecture of increasing complexity. */
        attribute order : ScalarValues::Integer[0..1];
    }
    part def MoonBasePhase :> MissionPhase {
        doc /* Moon Base implementation phase. */
        attribute order : ScalarValues::Integer[0..1];
    }
    part def ElementClass :> LogicalElement {
        doc /* Group of elements sharing common functional capabilities. */
    }
    part def Element :> ProductElement {
        doc /* Exploration system enabling a high-level functional allocation. */
    }
    part def ElementConfiguration :> ProductElement {
        doc /* Phase-specific configuration of an element. */
    }
    part def DesignImplementation :> DesignAlternative {
        doc /* Vendor/partner design concept for an element. */
        attribute vendor : ScalarValues::String[0..1];
    }
    requirement def DomainKPP :> KPP {
        doc /* Key performance parameter of an operational domain. */
    }
    viewpoint def OperationalDomainViewpoint {
        doc /* The concerns an operational domain addresses. */
    }
    view def OperationalDomain :> View {
        doc /* Integrated operational capability area of the Moon Base. */
        attribute order : ScalarValues::Integer[0..1];
        viewpoint vp : OperationalDomainViewpoint;
    }
    concern def TechnologyGap :> TechnologyNeed {
        doc /* Capability exceeding current state of the art.

Its other fields:
Prioritization: Four priority metrics (criticality, urgency, breadth, depth) are weighted and combined to determine an overall prioritization rating. The relative weightings were determined through comparison of each metric's importance to the architecture; NASA weighted the metrics in descending order: criticality, urgency, breadth, and depth. Overall ratings fall into distinct groupings called priority bins; all gaps, even in the lowest bin, are highly driven by architectural need. Implementation-specific metrics such as cost are not considered.
Gap ID No: A four-digit unique identifier; the first two digits are determined by the gap’s most relevant sub-architecture
Gap Title: Summary of the needed capability in the human exploration architecture
Gap Description: Description of the gap between the current state of the art and the human exploration architecture’s needed capabilities/performance targets
Architecture Impacts and Benefits: High-level summary of positive benefits to the human exploration architecture if the gap is closed or negative impacts to the human exploration architecture if the gap is not closed
Architecture-Driven Child Gaps: List of the titles of the child gaps related to this technology gap, which are also architecture-driven; the * symbol denotes a child gap with multiple parents
Architecture Traceability: Use Cases & Functions: List of the use cases and functions from which the needed human exploration architecture capability was derived
Segments and Phases: The architecture segment(s) or phase(s) for which the gap’s capability (i.e., a capability beyond the state of the art) is needed. A gap's urgency score is partly based on the first phase or segment for which the capability is needed.
Sub-Architectures: List of sub-architecture(s) to which the gap is mapped, matching or encompassing the gap’s content and scope */
        attribute priority : ScalarValues::Integer[0..1] { doc /* Overall Prioritization Rating — The gap's location in the prioritized list of gaps, indicating architecture preference of gap closure based upon the weighted combination of the four priority metrics */ }
        attribute bin : ScalarValues::Integer[0..1] { doc /* Priority Bin — Distinct groupings of architecture preference of gap closure based upon prioritized list to show relative priority */ }
        attribute priorityLists : ScalarValues::String[0..*];
        attribute stateOfTheArt : ScalarValues::String[0..1] { doc /* Metrics: Current State of the Art — Description of the current state-of-the-art capabilities, including relevant capabilities that have flown or that are in development */ }
        attribute performanceTarget : ScalarValues::String[0..1] { doc /* Metrics: Performance Target — Description of the human exploration architecture’s needed capabilities/performance targets. Intermediate targets are included where available */ }
        attribute criticality : ScalarValues::Real[0..1] { doc /* Criticality — Criticality measures the degree to which closing the technology gap would enable or enhance the architecture. Scored based upon architecture trade studies and alignment with the use case and function decomposition. */ }
        attribute urgency : ScalarValues::Real[0..1] { doc /* Urgency — Urgency measures how soon investment in a technology gap is needed to ensure the capability is available for future missions. Scored by comparing gap closure timelines with estimated technology development timelines to capture long-lead developments. */ }
        attribute breadth : ScalarValues::Real[0..1] { doc /* Breadth — Breadth measures the prevalence of a technology gap's applicability across sub-architectures. Gaps were mapped to sub-architectures; gaps that address cross-cutting capabilities scored higher relative to single-application gaps. */ }
        attribute depth : ScalarValues::Real[0..1] { doc /* Depth — Depth measures the degree to which closing the gap is dependent on future architecture definition tasks. Gaps were scored based upon mapping to definition tasks and how much those outcomes affect the need for the gap's closure. */ }
    }
    concern def DataGap :> Risk {
        doc /* Lack of information affecting achievement of objectives.

Its other fields:
ID: A unique, three-digit identifier
Title: A brief description of the data gap, including keywords/terms
Description: An explanation of the data gap including a clear statement of need
Objectives Enabled: Agency objectives the data gap directly contributes to
Objectives Supported: Agency objectives the data gap indirectly supports
Segment: The segment during which the lack or presence of data would have impacts and benefits, but necessarily when data would be collected
Phase: The Moon Base phase during which the lack or presence of data would have impacts and benefits, but necessarily when data would be collected */
        attribute tier : ScalarValues::Integer[0..1] { doc /* Tier — A categorization of relative impact and urgency to inform users, with tier one being the most impactful. Should not be confused with priority, all data gaps are mapped to specific need driver areas which provide more detail on why each data gap is important to the agency. */ }
        attribute destinations : ScalarValues::String[0..*];
        attribute location : ScalarValues::String[0..*] { doc /* Location — Category of where the data should be collected from (e.g. lunar South Pole, lunar orbit, Mars surface, etc.) */ }
        attribute dataType : ScalarValues::String[0..*] { doc /* Data Type — Category of data (e.g., remote sensing, direct sensing, etc.) */ }
        attribute targetMeasurement : ScalarValues::String[0..1] { doc /* Target Measurement Parameters — A set of measurable goals/metrics to define the criteria for the data gap being successfully fulfilled */ }
        attribute currentState : ScalarValues::String[0..1] { doc /* Current State of Data — A summary of existing data sets and capabilities, with associated risks and insufficiencies */ }
        attribute impactStatement : ScalarValues::String[0..1] { doc /* Impact Statement — An explanation of how the lack of data would be detrimental */ }
        attribute benefitStatement : ScalarValues::String[0..1] { doc /* Benefit Statement — An explanation of how the presence of data would be beneficial */ }
        attribute impactDrivers : ScalarValues::String[0..*] { doc /* Need Driver: Impacts — Areas in which the lack of data described by the gap would lead to negative impacts */ }
        attribute benefitDrivers : ScalarValues::String[0..*] { doc /* Need Driver: Benefits — Areas in which the presence of data described by the gap would lead to positive outcomes */ }
        attribute priorityLists : ScalarValues::String[0..*];
    }
    occurrence def DefinitionTask :> Decision {
        doc /* Architecture definition task outcome. */
        attribute decided : ScalarValues::Integer[0..1];
        attribute review : ScalarValues::String[0..1];
    }
    occurrence def SourceDiscrepancy :> Discrepancy {
        doc /* Discrepancy found in the source documents while building the model. */
        attribute category : ScalarValues::String[0..1];
    }
    occurrence def ModelingJudgment :> Decision {
        doc /* A link suggested by judgment, not stated in the sources: recorded for review, not part of the architecture. */
        attribute relation : ScalarValues::String[0..1];
        attribute linkedFrom : ScalarValues::String[0..1];
        attribute linkedTo : ScalarValues::String[0..1];
        attribute basis : ScalarValues::String[0..1];
    }
    concern def StrategicPrinciple :> Concern {
        doc /* Guiding principle of an architecture strategy. */
    }
    concern def KeyEnabler :> Concern {
        doc /* Key architecture enabler (mass, power, volume). */
    }
    concern def StrategicThrust :> Concern {
        doc /* Strategic thrust, or one of its emphases. */
    }
    concern def StrategicConsideration :> Concern {
        doc /* Strategic consideration of a phase objective. */
    }
    concern def SiteFactor :> Concern {
        doc /* Factor in surface distribution and site planning. */
    }
    concern def ProgrammaticConsideration :> Concern {
        doc /* Programmatic consideration of the architecture. */
    }
    concern def GuidingQuestion :> Concern {
        doc /* Question architecture definition answers. */
    }
    requirement def TargetState :> Goal {
        doc /* Stated target state of a campaign or phase. */
    }
    requirement def SuccessCriterionPart :> MissionSuccessCriterion {
        doc /* One statement of a phase objective's success criteria. */
    }
    concern def DomainConsideration :> Concern {
        doc /* Consideration, feature, need or dependency an operational domain names. */
    }
    use case def OperationalVignette :> Scenario {
        doc /* Operational vignette of a domain. */
    }
    abstract interface def InterfaceStandard :> Interface {
        doc /* Interface standard elements are to meet. */
    }
    part def LogisticsCarrier :> ProductElement {
        doc /* Logistics carrier type. */
    }
    use case def LogisticsScenario :> Scenario {
        doc /* Logistics mission scenario and what it delivers. */
    }
    occurrence def ArtemisMission :> Mission {
        doc /* Artemis mission flown or planned, or mission type. */
    }
    concern def ArchitectureConsideration :> Concern {
        doc /* How operating at the Moon or Mars shapes the architecture. */
    }
    use case def UtilizationActivity :> Scenario {
        doc /* Science investigation, technology demonstration or outreach the architecture serves. */
    }
    occurrence def ArchitectureReview :> TechnicalReview {
        doc /* Architecture Concept Review, at which definition tasks are presented and approved. */
    }
    requirement def MissionObjective :> Objective {
        doc /* Objective of a campaign or segment. */
    }
    requirement def MissionRequirement :> TechnicalRequirement {
        doc /* Requirement a volume or decision states. */
    }
    requirement def SciencePriority :> Objective {
        doc /* Ranked science priority of an external study. */
    }
    concern def MarsForwardArea :> Concern {
        doc /* Area where the Moon Base reduces risk for Mars. */
    }
    item def WhitePaper :> TechnicalData {
        doc /* Published white paper. */
    }
    item def ExternalStudy :> TechnicalData {
        doc /* External study or report the volumes cite. */
    }
}
