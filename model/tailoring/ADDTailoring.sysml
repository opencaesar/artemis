library package ADDTailoring {
    doc /* ADD-specific kinds, each specializing a SE Handbook concept. */
    private import SEMethod::*;

    requirement def ExplorationNeed :> Need {
        doc /* Top-level need of the human exploration architecture. Source: Vol 00 Introduction. */
    }
    concern def ValuePillar :> Concern {
        doc /* Pillar of the exploration value proposition. Source: Vol 00 Three Pillars. */
    }
    concern def RecurringTenet :> Concern {
        doc /* Cross-cutting tenet guiding how objectives are pursued. Source: Vol 00 Recurring Tenets. */
    }
    part def ArchStakeholder :> Stakeholder {
        doc /* Party engaging with the architecture. Source: Vol 00 Executive Summary / Purpose. */
    }
    requirement def ObjectiveGoal :> Goal {
        doc /* Goal grouping exploration objectives (e.g. LPS). Source: Vol 00 Human Exploration Objectives. */
        attribute category : ScalarValues::String[0..1];
    }
    requirement def ExplorationObjective :> Objective {
        doc /* Agency human exploration objective. Source: Vol 00 Human Exploration Objectives. */
        attribute destinations : ScalarValues::String[0..*];
    }
    requirement def PhaseObjective :> Objective {
        doc /* Moon Base phase objective. Source: Vol 02 Phase Objectives. */
        attribute label : ScalarValues::String[0..1];
    }
    requirement def SuccessCriterion :> MissionSuccessCriterion {
        doc /* Success criteria of a phase objective. Source: Vol 02 Phase Objectives. */
    }
    use case def UseCase :> Scenario {
        doc /* Operation executed to produce characteristics/needs. Source: Decomposition workbook. */
    }
    use case def OperationalScenario :> Scenario {
        doc /* Time-sequenced ConOps scenario. Source: Vol 01 Operational Vision. */
    }
    action def ScenarioStep :> Function {
        doc /* Step of an operational scenario. Source: Vol 01 Operational Vision. */
        attribute order : ScalarValues::Integer[0..1];
    }
    action def ArchFunction :> Function {
        doc /* Action the architecture performs to complete use cases. Source: Decomposition workbook. */
        attribute destinations : ScalarValues::String[0..*];
    }
    viewpoint def SubArchitectureViewpoint {
        doc /* The concerns a sub-architecture addresses. */
    }
    view def SubArchitecture :> View {
        doc /* Tightly coupled group of elements, functions, capabilities. Source: Vol 00 Sub-Architectures. */
        attribute letter : ScalarValues::String[0..1];
        viewpoint vp : SubArchitectureViewpoint;
    }
    view def FunctionalArea :> View {
        doc /* Functional area within a sub-architecture. Source: Decomposition workbook Key. */
    }
    occurrence def Segment :> MissionPhase {
        doc /* Portion of the architecture of increasing complexity. Source: Vol 00 Segments. */
        attribute order : ScalarValues::Integer[0..1];
    }
    part def MoonBasePhase :> MissionPhase {
        doc /* Moon Base implementation phase. Source: Vol 02 Moon Base Phases. */
        attribute order : ScalarValues::Integer[0..1];
    }
    part def ElementClass :> LogicalElement {
        doc /* Group of elements sharing common functional capabilities. Source: Vol 00 Element Classes. */
    }
    part def Element :> ProductElement {
        doc /* Exploration system enabling a high-level functional allocation. Source: Vols 01-03 Elements and Assets. */
        attribute volumes : ScalarValues::String[0..*];
    }
    part def ElementConfiguration :> ProductElement {
        doc /* Phase-specific configuration of an element. Source: Decomposition workbook allocation sheets. */
    }
    part def DesignImplementation :> DesignAlternative {
        doc /* Vendor/partner design concept for an element. Source: Vols 01-02 Design Implementations. */
        attribute vendor : ScalarValues::String[0..1];
    }
    requirement def DomainKPP :> KPP {
        doc /* Key performance parameter of an operational domain. Source: Vol 02 Operational Vision. */
    }
    view def OperationalDomain :> View {
        doc /* Integrated operational capability area of the Moon Base. Source: Vol 02 Operational Domains. */
        attribute order : ScalarValues::Integer[0..1];
    }
    concern def TechnologyGap :> TechnologyNeed {
        doc /* Capability exceeding current state of the art. Source: Vol 00 Technology Gaps. */
        attribute priority : ScalarValues::Integer[0..1];
        attribute bin : ScalarValues::Integer[0..1];
        attribute priorityLists : ScalarValues::String[0..*];
        attribute stateOfTheArt : ScalarValues::String[0..1];
        attribute performanceTarget : ScalarValues::String[0..1];
        attribute trl : ScalarValues::Integer[0..1];
    }
    concern def DataGap :> Risk {
        doc /* Lack of information affecting achievement of objectives. Source: Data gaps workbook. */
        attribute tier : ScalarValues::Integer[0..1];
        attribute destinations : ScalarValues::String[0..*];
        attribute location : ScalarValues::String[0..*];
        attribute dataType : ScalarValues::String[0..*];
        attribute targetMeasurement : ScalarValues::String[0..1];
        attribute currentState : ScalarValues::String[0..1];
        attribute impactStatement : ScalarValues::String[0..1];
        attribute benefitStatement : ScalarValues::String[0..1];
        attribute impactDrivers : ScalarValues::String[0..*];
        attribute benefitDrivers : ScalarValues::String[0..*];
    }
    occurrence def DefinitionTask :> Decision {
        doc /* Architecture definition task outcome. Source: Vol 03 Definition Task Outcomes. */
        attribute decided : ScalarValues::String[0..1];
        attribute review : ScalarValues::String[0..1];
    }
    occurrence def SourceDiscrepancy :> Discrepancy {
        doc /* Discrepancy found in the source documents while building the model. Source: Model build. */
        attribute category : ScalarValues::String[0..1];
    }
}
