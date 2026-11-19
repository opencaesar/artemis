library package SEMethod {
    doc /* Concepts from the NASA Systems Engineering Handbook (SP-2016-6105 Rev2). */
    private import ScalarValues::*;

    // --- Stakeholder Expectations Definition ---
    requirement def Need {
        doc /* SEHB 4.1.1.2.3: Single statement of the problem the system is to solve. */
        @SEProcess { process = "Stakeholder Expectations Definition"; section = "4.1.1.2.3"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }
    requirement def Goal {
        doc /* SEHB 4.1.1.2.3: Elaboration of the need; a set of expectations for the system. */
        @SEProcess { process = "Stakeholder Expectations Definition"; section = "4.1.1.2.3"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }
    requirement def Objective {
        doc /* SEHB 4.1.1.2.3: Specific target level of outputs; relates to a goal; not a requirement. */
        @SEProcess { process = "Stakeholder Expectations Definition"; section = "4.1.1.2.3"; }
        attribute isBinding : Boolean = false;  // objectives are not requirements (SEHB 4.1.1.2.3)
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }
    part def Stakeholder {
        doc /* SEHB 4.1.1.2.1: Group or individual affected by or with a stake in the product. */
        @SEProcess { process = "Stakeholder Expectations Definition"; section = "4.1.1.2.1"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }
    concern def Concern {
        doc /* SEHB 4.1.1.2.2: Stakeholder expectation, constraint, or guiding principle. */
        @SEProcess { process = "Stakeholder Expectations Definition"; section = "4.1.1.2.2"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }
    requirement def MissionSuccessCriterion {
        doc /* SEHB 4.1.1.2.6: What the mission must accomplish to be successful (MOE). */
        @SEProcess { process = "Stakeholder Expectations Definition"; section = "4.1.1.2.6"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }
    use case def Scenario {
        doc /* SEHB 4.1.1.2.4: Use case / Design Reference Mission / ConOps operational scenario. */
        @SEProcess { process = "Stakeholder Expectations Definition"; section = "4.1.1.2.4"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }
    occurrence def MissionPhase {
        doc /* SEHB 4.1.1.2.4: Major phase of operations described in the ConOps. */
        @SEProcess { process = "Stakeholder Expectations Definition"; section = "4.1.1.2.4"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }

    // --- Technical Requirements Definition ---
    requirement def TechnicalRequirement {
        doc /* SEHB 4.2: Binding "shall" statement derived from expectations. */
        @SEProcess { process = "Technical Requirements Definition"; section = "4.2"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }
    requirement def KPP {
        doc /* SEHB Glossary: Key Performance Parameter: capability critical to mission success. */
        @SEProcess { process = "Technical Requirements Definition"; section = "Glossary"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }
    requirement def MOP {
        doc /* SEHB 4.2.1.2.5: Measure of Performance derived from an MOE. */
        @SEProcess { process = "Technical Requirements Definition"; section = "4.2.1.2.5"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }
    requirement def TPM {
        doc /* SEHB 4.2.1.2.5: Technical Performance Measure tracked against planned values. */
        @SEProcess { process = "Technical Requirements Definition"; section = "4.2.1.2.5"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }

    // --- Logical Decomposition ---
    action def Function {
        doc /* SEHB 4.3.1.2.2: Action the system performs; has inputs, outputs, and failure modes. */
        @SEProcess { process = "Logical Decomposition"; section = "4.3.1.2.2"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }
    part def LogicalElement {
        doc /* SEHB 4.3.1.2.1: Functional element of the system architecture. */
        @SEProcess { process = "Logical Decomposition"; section = "4.3.1.2.1"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }
    view def View {
        doc /* SEHB 4.3.1.2.1: Cross-cutting perspective on the architecture. */
        @SEProcess { process = "Logical Decomposition"; section = "4.3.1.2.1"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }

    // --- Interface Management ---
    abstract interface def Interface {
        doc /* SEHB 6.3: Functional or physical interface between elements. */
        @SEProcess { process = "Interface Management"; section = "6.3"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }

    // --- Design Solution Definition ---
    part def ProductElement {
        doc /* SEHB 4.4: Element of the product breakdown structure. */
        @SEProcess { process = "Design Solution Definition"; section = "4.4"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }
    part def DesignAlternative {
        doc /* SEHB 4.4.1.2: Alternative design concept for a product element. */
        @SEProcess { process = "Design Solution Definition"; section = "4.4.1.2"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }

    // --- Technical Assessment ---
    requirement def TechnologyNeed {
        doc /* SEHB App. G: Capability needing technology beyond the state of the art (TRL/AD2). */
        @SEProcess { process = "Technical Assessment"; section = "App. G"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }
    occurrence def Discrepancy {
        doc /* SEHB 5.3 / 6.7: Recorded discrepancy, reported for follow-up action and closure. */
        @SEProcess { process = "Technical Assessment"; section = "5.3 / 6.7"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }

    // --- Technical Risk Management ---
    concern def Risk {
        doc /* SEHB 6.4: Potential shortfall in achieving objectives. */
        @SEProcess { process = "Technical Risk Management"; section = "6.4"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }

    // --- Decision Analysis ---
    occurrence def Decision {
        doc /* SEHB 6.8: Recorded decision with alternatives, criteria, and rationale. */
        @SEProcess { process = "Decision Analysis"; section = "6.8"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }
    analysis def TradeStudy {
        doc /* SEHB 6.8: Evaluation of alternatives against weighted criteria. */
        @SEProcess { process = "Decision Analysis"; section = "6.8"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }

    // --- Configuration Management ---
    occurrence def Baseline {
        doc /* SEHB 6.5: Agreed-to set placed under change control. */
        @SEProcess { process = "Configuration Management"; section = "6.5"; }
        attribute title : String[0..1];
        attribute source : String[0..1];
        attribute rationale : String[0..1];
        attribute owner : String[0..1];
    }

    // --- Annotations ---
    metadata def SEProcess { attribute process : String; attribute section : String; }
    metadata def ModelerAsserted { doc /* A link asserted by the modeler, not stated in the sources. */ }
    metadata def Inferred { doc /* A link inferred from identifiers, not published in the sources. */ }

    // --- Relationship kinds (applied as metadata on dependencies) ---
    metadata def ActiveIn;
    metadata def Addresses;
    metadata def AllocatedTo;
    metadata def CategorizedBy;
    metadata def ConcernOf;
    metadata def DeclaredUnallocated;
    metadata def Enables;
    metadata def Informs;
    metadata def Measures;
    metadata def Motivates;
    metadata def NeededIn;
    metadata def ObjectiveOf;
    metadata def PartOf;
    metadata def Performs;
    metadata def PrimarySubArchitecture;
    metadata def Realizes;
    metadata def Refines;
    metadata def Satisfies;
    metadata def StepOf;
    metadata def Succeeds;
    metadata def Supports;
}
