package Decisions {
    private import SEMethod::*;
    private import ADDTailoring::*;
    private import StakeholderExpectations::*;
    private import Taxonomy::*;
    private import ConOps::*;
    private import Functions::*;
    private import Elements::*;
    private import Gaps::*;
    private import Discrepancies::*;
    private import Judgments::*;
    private import Traces::*;
    private import Campaigns::*;
    private import OperationalVision::*;
    private import Strategy::*;

    occurrence <'MD-02'> 'Initial Human Mars Segment Target State' : DefinitionTask {
        doc /* At the 2025 Architecture Concept Review, the agency completed a down-select for the initial Humans to Mars segment target state that outlines a vision for the segment and will guide future architecture definition tasks. The architecture options for the Mars target state at this stage included various combinations of three primary parameters: number of crewed surface missions, surface mission duration, and number of sites visited. Based on various factors of benefit, risk, and cost, a trade space down-select removed all single-mission scenarios and the most expensive scenario, leaving three remaining target state options: multiple short-duration missions that return to the same site, multiple long-duration missions that return to the same site, and multiple short-duration missions to different sites. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Definition Task Outcomes"; }
        attribute :>> decided = 2025;
        attribute :>> review = "Architecture Concept Review";
        analysis 'Target state down-select' : TradeStudies::TradeStudy {
            part 'Multiple short-duration missions to the same site';
            part 'Multiple long-duration missions to the same site';
            part 'Multiple short-duration missions to different sites';
            subject :>> studyAlternatives = ('Multiple short-duration missions to the same site', 'Multiple long-duration missions to the same site', 'Multiple short-duration missions to different sites');
            @ModelingMetadata::Rationale { text = "A down-select by benefit and risk and cost removed all single-mission scenarios and the most expensive one."; }
        }
    }
    occurrence <'MD-04'> 'Mars Architecture Loss of Crew Risk Methodology' : DefinitionTask {
        doc /* At the 2025 Architecture Concept Review, the agency approved a risk methodology that leverages agency experience with risk assessments and mission modeling to ensure risk-informed decision-making is incorporated in architecture definition tasks. The risk methodology outlines a combination of both quantitative and qualitative assessment to evaluate loss-of-crew risk at the architecture level. The risk assessment methodology is expected to be applied to future key definition tasks, architecture trade studies, and an annual architecture risk assessment update. This methodology is expected to be continually improved over time, in particular with the subsequent MD-08: Mars Architecture Loss of Mission Risk Methodology definition task. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Definition Task Outcomes"; }
        attribute :>> decided = 2025;
        attribute :>> review = "Architecture Concept Review";
    }
    occurrence <'MD-05'> 'Number of Crew to Mars Surface' : DefinitionTask {
        doc /* The Moon to Mars Architecture’s initial Humans to Mars segment will target no fewer than four (4) crew to the surface, with consideration for no fewer than six (6) crew to enhance mission capability and/or provide risk reduction. NASA found that crew health and performance and mission and operational risk were the main drivers for this decision. There is stakeholder community consensus that fewer than four crew would present unacceptable crew risk. A minimum of six crew — while providing crew task redundancy and mission and utilization opportunity — will increase challenge to architecture feasibility */
        @Source { document = "ADD Volume 03 - Mars"; section = "Definition Task Outcomes"; }
        analysis 'Crew size trade' : TradeStudies::TradeStudy {
            part 'Crew of four';
            part 'Crew of six';
            subject :>> studyAlternatives = ('Crew of four', 'Crew of six');
            @ModelingMetadata::Rationale { text = "Crew health and performance and mission and operational risk drove the decision: fewer than four crew is an unacceptable crew risk; six adds redundancy and opportunity but challenges feasibility."; }
        }
    }
    occurrence <'MD-07'> 'Mars Primary Surface Power Generation Technology' : DefinitionTask {
        doc /* At the 2024 Architecture Concept Review, the agency selected nuclear power technology (specifically, fission power) over non-nuclear power technology (in particular, photovoltaic arrays with energy storage) to be baselined as the primary surface power generation technology in the initial Humans to Mars architecture segment. Mitigating loss-of-mission risk was the primary driver for this selection: although solar power may have a lower per unit cost, fission power is more robust to Martian environmental and atmospheric conditions, providing consistent power generation across a wide range of potential landing sites, around the clock, and during global dust storms, and a landed mass and volume advantage at the power levels needed for human Mars exploration. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Definition Task Outcomes"; }
        attribute :>> decided = 2024;
        attribute :>> review = "Architecture Concept Review";
        analysis 'Surface power trade' : TradeStudies::TradeStudy {
            part 'Fission power';
            part 'Photovoltaic arrays with energy storage';
            subject :>> studyAlternatives = ('Fission power', 'Photovoltaic arrays with energy storage');
            objective :>> tradeStudyObjective { subject :>> selectedAlternative = 'Fission power'; }
            @ModelingMetadata::Rationale { text = "Mitigating loss-of-mission risk: fission is robust to Martian environmental and atmospheric conditions and gives consistent power across landing sites and around the clock and through global dust storms."; }
        }
    }
    occurrence <'MD-08'> 'Mars Architecture Loss of Mission Risk Methodology' : DefinitionTask {
        doc /* At the 2026 Architecture Concept Review, the agency approved a loss of mission risk methodology that leverages agency experience with risk assessments and mission modeling to ensure risk-informed decision-making is incorporated in architecture definition tasks. The loss of mission risk methodology outlines a combination of both quantitative and qualitative assessment to evaluate loss of mission risk at the architecture level. In the near term, the quantitative assessment focuses on risk during the crewed phase of the mission, and the qualitative assessment will look at both uncrewed and crewed phases of the mission. The risk assessment methodology is expected to be applied to future key definition tasks, architecture trade studies, and an annual architecture risk assessment update. This methodology is an extension of the loss of crew risk methodology and is expected to be continually improved over time. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Definition Task Outcomes"; }
        attribute :>> decided = 2026;
        attribute :>> review = "Architecture Concept Review";
    }
    occurrence <'MD-12'> 'Maximum Allowable Crew Communications Disruption' : DefinitionTask {
        doc /* In 2026, the agency formally decided that the architecture shall provide systems that enable two-way communication between the crew and Earth during nominal operations, including periods during which line-of-sight to Earth is obscured (such as during a solar conjunction event). This recommendation is supported by analysis on the expected frequency and duration of communication blackout periods during crewed missions to Mars, an evaluation of crew workload and skill retention, and a risk assessment. If communication blackouts caused by planetary conjunctions are not mitigated, then there is an increased risk of loss of mission or loss of crew due to a failure occurring during the communication outage that requires MCC response support. A communication relay is one potential mitigation option to circumvent the planetary conjunction event. Additionally, providing the crew with on-board autonomous systems remains an essential enabling capability. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Definition Task Outcomes"; }
        attribute :>> decided = 2026;
    }
    occurrence <'MD-01'> 'Initial Human Mars Segment Science Objectives Priorities' : DefinitionTask {
        doc /* Key Mars definition task to which the NASA-commissioned National Academies report contributes. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Introduction > Revision Updates"; quote = "contributing to key definition task MD-01: Initial Human Mars Segment Science Objectives Priorities"; }
    }
}
