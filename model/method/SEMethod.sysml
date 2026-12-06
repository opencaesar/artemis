library package SEMethod {
    doc /* Concepts from the NASA Systems Engineering Handbook (SP-2016-6105 Rev2). */
    private import ScalarValues::*;

    // --- Stakeholder Expectations Definition ---
    requirement def Need {
        doc /* SEHB 4.1.1.2.3: Single statement of the problem the system is to solve. */
        @SEProcess { process = "Stakeholder Expectations Definition"; section = "4.1.1.2.3"; }
    }
    requirement def Goal {
        doc /* SEHB 4.1.1.2.3: Elaboration of the need; a set of expectations for the system. */
        @SEProcess { process = "Stakeholder Expectations Definition"; section = "4.1.1.2.3"; }
    }
    requirement def Objective {
        doc /* SEHB 4.1.1.2.3: Specific target level of outputs; relates to a goal; not a requirement. */
        @SEProcess { process = "Stakeholder Expectations Definition"; section = "4.1.1.2.3"; }
        attribute isBinding : Boolean = false;  // objectives are not requirements (SEHB 4.1.1.2.3)
    }
    part def Stakeholder {
        doc /* SEHB 4.1.1.2.1: Group or individual affected by or with a stake in the product. */
        @SEProcess { process = "Stakeholder Expectations Definition"; section = "4.1.1.2.1"; }
    }
    concern def Concern {
        doc /* SEHB 4.1.1.2.2: Stakeholder expectation, constraint, or guiding principle. */
        @SEProcess { process = "Stakeholder Expectations Definition"; section = "4.1.1.2.2"; }
    }
    requirement def MissionSuccessCriterion {
        doc /* SEHB 4.1.1.2.6: What the mission must accomplish to be successful (MOE). */
        @SEProcess { process = "Stakeholder Expectations Definition"; section = "4.1.1.2.6"; }
    }
    use case def Scenario {
        doc /* SEHB 4.1.1.2.4: Use case / Design Reference Mission / ConOps operational scenario. */
        @SEProcess { process = "Stakeholder Expectations Definition"; section = "4.1.1.2.4"; }
    }
    occurrence def MissionPhase {
        doc /* SEHB 4.1.1.2.4: Major phase of operations described in the ConOps. */
        @SEProcess { process = "Stakeholder Expectations Definition"; section = "4.1.1.2.4"; }
    }
    occurrence def Mission {
        doc /* SEHB Glossary: A major activity required to accomplish an Agency goal or to pursue an opportunity directly related to one. */
        @SEProcess { process = "Stakeholder Expectations Definition"; section = "Glossary"; }
    }

    // --- Technical Requirements Definition ---
    requirement def TechnicalRequirement {
        doc /* SEHB 4.2: Binding "shall" statement derived from expectations. */
        @SEProcess { process = "Technical Requirements Definition"; section = "4.2"; }
    }
    requirement def KPP {
        doc /* SEHB Glossary: Key Performance Parameter: capability critical to mission success. */
        @SEProcess { process = "Technical Requirements Definition"; section = "Glossary"; }
    }

    // --- Logical Decomposition ---
    action def Function {
        doc /* SEHB 4.3.1.2.2: Action the system performs; has inputs, outputs, and failure modes. */
        @SEProcess { process = "Logical Decomposition"; section = "4.3.1.2.2"; }
    }
    part def LogicalElement {
        doc /* SEHB 4.3.1.2.1: Functional element of the system architecture. */
        @SEProcess { process = "Logical Decomposition"; section = "4.3.1.2.1"; }
    }
    view def View {
        doc /* SEHB 4.3.1.2.1: Cross-cutting perspective on the architecture. */
        @SEProcess { process = "Logical Decomposition"; section = "4.3.1.2.1"; }
    }

    // --- Interface Management ---
    abstract interface def Interface {
        doc /* SEHB 6.3: Functional or physical interface between elements. */
        @SEProcess { process = "Interface Management"; section = "6.3"; }
    }

    // --- Design Solution Definition ---
    part def ProductElement {
        doc /* SEHB 4.4: Element of the product breakdown structure. */
        @SEProcess { process = "Design Solution Definition"; section = "4.4"; }
    }
    part def DesignAlternative {
        doc /* SEHB 4.4.1.2: Alternative design concept for a product element. */
        @SEProcess { process = "Design Solution Definition"; section = "4.4.1.2"; }
    }

    // --- Technical Assessment ---
    concern def TechnologyNeed {
        doc /* SEHB App. G: Capability needing technology beyond the state of the art (TRL/AD2). */
        @SEProcess { process = "Technical Assessment"; section = "App. G"; }
    }
    occurrence def Discrepancy {
        doc /* SEHB 5.3 / 6.7: Recorded discrepancy, reported for follow-up action and closure. */
        @SEProcess { process = "Technical Assessment"; section = "5.3 / 6.7"; }
    }
    occurrence def TechnicalReview {
        doc /* SEHB 6.7: Life-cycle or technical review assessing the technical effort against its success criteria. */
        @SEProcess { process = "Technical Assessment"; section = "6.7"; }
    }

    // --- Technical Risk Management ---
    concern def Risk {
        doc /* SEHB 6.4: Potential shortfall in achieving objectives. */
        @SEProcess { process = "Technical Risk Management"; section = "6.4"; }
    }

    // --- Decision Analysis ---
    occurrence def Decision {
        doc /* SEHB 6.8: Recorded decision with alternatives, criteria, and rationale. */
        @SEProcess { process = "Decision Analysis"; section = "6.8"; }
    }

    // --- Configuration Management ---
    occurrence def Baseline {
        doc /* SEHB 6.5: Agreed-to set placed under change control. */
        @SEProcess { process = "Configuration Management"; section = "6.5"; }
    }

    // --- Technical Data Management ---
    item def TechnicalData {
        doc /* SEHB 6.6: Technical data and documents the architecture draws on. */
        @SEProcess { process = "Technical Data Management"; section = "6.6"; }
    }

    // --- Annotations ---
    metadata def SEProcess { attribute process : String; attribute section : String; }
    metadata def Source {
        doc /* Where a model element comes from: the source document (and sheet), and the ADD volumes it appears in. */
        attribute document : String[0..*];
        attribute section : String[0..1];
        attribute quote : String[0..1];
    }

    // --- Relationship kinds (applied as metadata on dependencies) ---
    metadata def About;
    metadata def DeclaredUnallocated;
    metadata def Enables;
    metadata def Informs;
    metadata def Measures;
    metadata def NeededIn;
    metadata def OccursIn;
    metadata def Supports;
    metadata def Uses;
}
