package Environment {
    private import ModelingMetadata::*;
    private import SEMethod::*;
    private import ADDTailoring::*;
    private import StakeholderExpectations::*;
    private import Taxonomy::*;
    private import ConOps::*;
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

    attribute <'EF-ROUND-TRIP'> 'Earth-Mars round-trip distance' {
        doc /* A single round-trip journey between Earth and Mars could put about 2 billion kilometers on the odometer, roughly equivalent to 950 round trips to the Moon. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Unique Considerations for Mars"; quote = "A single round-trip journey between Earth and Mars could put about 2 billion kilometers on the odometer"; }
        attribute distance = 2000000000 [SI::km];
        attribute moonRoundTripEquivalent = 950;
    }
    attribute <'EF-CLOSEST'> 'Closest Earth-Mars distance' {
        doc /* At closest, Mars approaches Earth to about 54 million kilometers. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Unique Considerations for Mars"; quote = "At closest Mars ever approaches Earth is about 54 million kilometers"; }
        attribute distance = 54000000 [SI::km];
    }
    attribute <'EF-FARTHEST'> 'Farthest Earth-Mars separation' {
        doc /* The farthest separation of Earth and Mars can exceed 400 million kilometers. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Unique Considerations for Mars"; quote = "their farthest separation can exceed 400 million kilometers"; }
        attribute distance = 400000000 [SI::km] { doc /* more than */ }
    }
    attribute <'EF-LATENCY'> 'One-way Earth-Mars communication latency' {
        doc /* Communications can take between four and 24 minutes in one direction depending on orbital dynamics; opportunities to abort may not be feasible, and planetary dynamics can limit launch opportunities or require energy intensive transit trajectories. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Unique Considerations for Mars"; quote = "communications can take between four and 24 minutes in one direction"; }
        attribute oneWayLatencyMin = 4 [SI::min];
        attribute oneWayLatencyMax = 24 [SI::min];
    }
    attribute <'EF-CONJUNCTION'> 'Solar conjunction obscures Mars from Earth' {
        doc /* Mars is obscured from Earth by the Sun during solar conjunction, rendering direct-with-Earth communications challenging or impossible. Human data needs may far exceed robotic missions, requiring innovative communications (e.g., optical/laser) and networking paradigms (e.g., delay/disruption-tolerant networking). */
        @Source { document = "ADD Volume 03 - Mars"; section = "Elements and Assets > Communications and PNT"; quote = "Mars is obscured from Earth by the Sun during solar conjunction, rendering direct-with-Earth communications challenging or impossible."; }
    }
    attribute <'EF-SP-DARK'> 'South Pole annual darkness' {
        doc /* Only <0.1% of the South Pole region experiences fewer than ~354 hours (14 days) of annual darkness. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Power"; quote = "of the South Pole region experiences fewer than ~354 hours (14 days) of annual darkness"; }
        attribute areaFraction = 0.1 { doc /* less than in percent */ }
        attribute annualDarkness = 354 [SI::h] { doc /* less than */ }
    }
    #About dependency from Environment::'EF-SP-DARK' to 'OD-3';
}
