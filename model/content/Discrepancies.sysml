package Discrepancies {
    private import SEMethod::*;
    private import ADDTailoring::*;
    private import StakeholderExpectations::*;
    private import Taxonomy::*;
    private import ConOps::*;
    private import Functions::*;
    private import Elements::*;
    private import Gaps::*;
    private import Decisions::*;
    private import Judgments::*;
    private import Traces::*;
    private import Campaigns::*;
    private import OperationalVision::*;
    private import Strategy::*;

    occurrence <'FD-001'> 'Goal LS numbers its objectives LI' : SourceDiscrepancy {
        doc /* Goal "Lunar Infrastructure" abbreviated (LS) but its objectives use LI- */
        attribute :>> category = "Naming";
    }
    occurrence <'FD-002'> 'FA-L-400 used by FN-L-401 L is undefined' : SourceDiscrepancy {
        doc /* FN-L-401 L uses functional area FA-L-400 which is not defined in the Key sheet */
        attribute :>> category = "Classification";
    }
    occurrence <'FD-003'> 'FA-L-400 used by FN-L-402 L is undefined' : SourceDiscrepancy {
        doc /* FN-L-402 L uses functional area FA-L-400 which is not defined in the Key sheet */
        attribute :>> category = "Classification";
    }
    occurrence <'FD-004'> 'FA-L-400 used by FN-L-403 L is undefined' : SourceDiscrepancy {
        doc /* FN-L-403 L uses functional area FA-L-400 which is not defined in the Key sheet */
        attribute :>> category = "Classification";
    }
    occurrence <'FD-005'> 'FA-M-700 used by FN-M-701 L is undefined' : SourceDiscrepancy {
        doc /* FN-M-701 L uses functional area FA-M-700 which is not defined in the Key sheet */
        attribute :>> category = "Classification";
    }
    occurrence <'FD-006'> 'Placeholder function under UC-C-101 L' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-C-101 L */
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-007'> 'Placeholder function under UC-G-201 L' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-G-201 L */
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-008'> 'Placeholder function under UC-U-801 L' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-U-801 L */
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-009'> 'Placeholder function under UC-G-301 L' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-G-301 L */
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-010'> 'Placeholder function under UC-U-802 L' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-U-802 L */
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-011'> 'Placeholder function under UC-U-803 L' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-U-803 L */
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-012'> 'Placeholder function under UC-U-804 L' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-U-804 L */
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-013'> 'Placeholder function under UC-U-805 L' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-U-805 L */
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-014'> 'UC-U-723 cited without its suffix' : SourceDiscrepancy {
        doc /* Use case UC-U-723 appears in Full Decomp without its suffix (Use Cases CLEAN has UC-U-723 L) */
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-015'> 'Placeholder function under UC-P-501 L' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-P-501 L */
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-016'> 'Placeholder function under UC-P-502 L' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-P-502 L */
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-017'> 'Placeholder function under UC-U-726 L' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-U-726 L */
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-018'> 'Placeholder function under UC-U-807 L' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-U-807 L */
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-019'> 'Placeholder function under UC-H-201 L' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-H-201 L */
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-020'> 'Placeholder function under UC-T-501 L' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-T-501 L */
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-021'> 'Placeholder function under UC-U-727 L' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-U-727 L */
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-022'> 'Placeholder use case' : SourceDiscrepancy {
        doc /* Full Decomp contains a placeholder use case "BLANK" */
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-023'> 'Placeholder function under a BLANK use case' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under a BLANK use case */
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-024'> 'Placeholder function under UC-U-806 L' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-U-806 L */
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-025'> 'UC-T-201 L text differs between the volume and the workbook' : SourceDiscrepancy {
        doc /* UC-T-201 L text in Vol 02 (MBO-2A) differs from workbook */
        attribute :>> category = "Consistency";
    }
    occurrence <'FD-026'> 'UC-M-101 L text differs between the volume and the workbook' : SourceDiscrepancy {
        doc /* UC-M-101 L text in Vol 02 (MBO-2C) differs from workbook */
        attribute :>> category = "Consistency";
    }
    occurrence <'FD-027'> 'DN-034 L cites AS-01 L for AS-01 LM' : SourceDiscrepancy {
        doc /* DN-034 L (Objectives Enabled) cites AS-01 L but Vol 00 defines AS-01 LM */
        attribute :>> category = "Consistency";
    }
    occurrence <'FD-028'> 'DN-035 L cites AS-01 L for AS-01 LM' : SourceDiscrepancy {
        doc /* DN-035 L (Objectives Enabled) cites AS-01 L but Vol 00 defines AS-01 LM */
        attribute :>> category = "Consistency";
    }
    occurrence <'FD-029'> 'DN-038 LM cites OP-6 LM for OP-06 L' : SourceDiscrepancy {
        doc /* DN-038 LM (Objectives Enabled) cites OP-6 LM but Vol 00 defines OP-06 L */
        attribute :>> category = "Consistency";
    }
    occurrence <'FD-030'> 'DN-038 LM cites OP-7 L for OP-07 LM' : SourceDiscrepancy {
        doc /* DN-038 LM (Objectives Supported) cites OP-7 L but Vol 00 defines OP-07 LM */
        attribute :>> category = "Consistency";
    }
    occurrence <'FD-031'> 'DN-059 M cites LPS-04 M for LPS-04 LM' : SourceDiscrepancy {
        doc /* DN-059 M (Objectives Enabled) cites LPS-04 M but Vol 00 defines LPS-04 LM */
        attribute :>> category = "Consistency";
    }
    occurrence <'FD-032'> 'DN-060 M cites LPS-04 M for LPS-04 LM' : SourceDiscrepancy {
        doc /* DN-060 M (Objectives Enabled) cites LPS-04 M but Vol 00 defines LPS-04 LM */
        attribute :>> category = "Consistency";
    }
    occurrence <'FD-033'> 'Characteristics and needs not in the workbook' : SourceDiscrepancy {
        doc /* Characteristics & Needs (Vol 00 methodology) are not captured in the decomposition workbook */
        attribute :>> category = "Completeness";
    }
    occurrence <'FD-034'> 'No off-nominal scenarios' : SourceDiscrepancy {
        doc /* No off-nominal ConOps scenarios are described (SEHB 4.1.1.2.4 expects them) */
        attribute :>> category = "Completeness";
    }
    occurrence <'FD-035'> 'The technology gap detail spreadsheet (state of the art, targets, scores, traces) is not in docs/' : SourceDiscrepancy {
        attribute :>> category = "Completeness";
    }
    occurrence <'FD-036'> 'Segment in the Phase column of 24 data gaps' : SourceDiscrepancy {
        doc /* 24 data gaps name a segment (not a Moon Base phase) in their Phase column: DN-020 M to DN-060 M */
        attribute :>> category = "Classification";
    }
    occurrence <'FD-037'> 'FN-T-306 L allocated in PH-3 but not needed there' : SourceDiscrepancy {
        doc /* FN-T-306 L is in the PH-3 allocation sheets but Phase Function Mapping A does not mark it needed in PH-3 */
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-038'> 'Guiding question Where do we go is listed twice' : SourceDiscrepancy {
        doc /* The Roadmapping Approach lists six guiding questions, but 'Where do we go?' appears both first and third, so only five are distinct. The third was probably meant to be a different question. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Background > Architecture Definition > Roadmapping Approach"; quote = "Where do we go? Why do we go? Where do we go?"; }
        attribute :>> category = "Duplication";
    }
    occurrence <'FD-039'> 'RT-5 is titled Maintainability And Reuse in the source' : SourceDiscrepancy {
        doc /* The Recurring Tenets table titles RT-5 'Maintainability And Reuse' (split over two cell lines), while the model names RT-5 'Maintainability'; the model title truncates the source title. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Background > Recurring Tenets"; quote = "RT-5: / Maintainability / And Reuse"; }
        attribute :>> category = "Consistency";
    }
    occurrence <'FD-040'> 'Glossary terms Consumables and Logistic Items share one definition' : SourceDiscrepancy {
        doc /* The glossary defines 'Consumables' and 'Logistic Items' with the identical text 'Supplies (not including propellant) that are needed to support mission activities.', and 'Samples/Commodities/Logistics Items' nearly repeats it; the difference between the terms is not stated. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Reference > Glossary of Terms"; quote = "Supplies (not including propellant) that are needed to support mission activities."; }
        attribute :>> category = "Duplication";
    }
    occurrence <'FD-041'> 'Exploration Asset is defined two ways' : SourceDiscrepancy {
        doc /* Methodology > Framework > Key Terms defines Exploration Asset as 'Any item that is in place and being used as part of the exploration architecture, including payloads.'; the glossary omits 'including payloads'. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Introduction > Methodology > Framework > Key Terms"; quote = "Any item that is in place and being used as part of the exploration architecture, including payloads."; }
        attribute :>> category = "Consistency";
    }
    occurrence <'FD-042'> 'Key definition task is glossed as Key Architecture Definition Task' : SourceDiscrepancy {
        doc /* The text and the 'Priority Key Definition Task' entry use the term 'key definition task', but the glossary defines it only as 'Key Architecture Definition Task'. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Reference > Glossary of Terms"; quote = "A key definition task with many flow-down impacts upon subsequent tasks"; }
        attribute :>> category = "Consistency";
    }
    occurrence <'FD-043'> 'Glossary entries out of alphabetical order' : SourceDiscrepancy {
        doc /* The glossary is otherwise alphabetical, but 'Definition Task' and 'Definition Outcome' are placed after 'System', 'Function' precedes 'Frozen Samples', and 'Scalability' follows 'Semi-Autonomous System'. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Reference > Glossary of Terms"; quote = "Definition Task | An examination of a question within the architecture"; }
        attribute :>> category = "Consistency";
    }
    occurrence <'FD-044'> 'Data gap Segment and Phase definitions appear to lack a not' : SourceDiscrepancy {
        doc /* The data gap fields Segment and Phase say the segment or phase is when the lack or presence of data would have impacts and benefits 'but necessarily when data would be collected'; the sense suggests 'but not necessarily'. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Introduction > Gap Definition > Data Gaps > Key Terms"; quote = "would have impacts and benefits, but necessarily when data would be collected"; }
        attribute :>> category = "Naming";
    }
    occurrence <'FD-045'> 'Data gap ID format differs from its field definition' : SourceDiscrepancy {
        doc /* The ID field is defined as 'A unique, three-digit identifier', but the gap list uses IDs such as 'DN-001 L' and 'DN-038 LM' with a DN- prefix and an L, M or LM suffix the volume does not explain. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Introduction > Gap Definition > Data Gaps > Key Terms"; quote = "ID | A unique, three-digit identifier"; }
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-046'> 'Quantity class Exploration Assets differs from Large Exploration Assets' : SourceDiscrepancy {
        doc /* Under 'Repositioning of cargo' the >6 t class is named 'Exploration Assets', while the same class (same description) is named 'Large Exploration Assets' under the transport and unloading contexts. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Reference > Quantity Descriptors"; quote = "Exploration Assets | Assets greater than 6 tons in mass"; }
        attribute :>> category = "Consistency";
    }
    occurrence <'FD-047'> 'Acronyms and Abbreviations section is a placeholder' : SourceDiscrepancy {
        doc /* The Acronyms and Abbreviations section holds no list, only 'To be developed after review cycle'. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Reference > Acronyms and Abbreviations"; quote = "To be developed after review cycle with a goal of minimizing acronym use"; }
        attribute :>> category = "Completeness";
    }
    occurrence <'FD-048'> 'Element class and segment icons are placeholders' : SourceDiscrepancy {
        doc /* The Element Classes table gives 'TBD' as the icon of all 11 element classes; the Segments table's icon column is empty. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Components > Element Classes"; quote = "| TBD | Cargo Transport |"; }
        attribute :>> category = "Completeness";
    }
    occurrence <'FD-049'> 'DN-013 L title repeats composition' : SourceDiscrepancy {
        doc /* The source title of DN-013 L reads 'horizontal and vertical composition, distribution, and abundance, and composition of non-water volatiles', naming composition twice. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Introduction > Gap Definition > Data Gaps > Gap List"; quote = "horizontal and vertical composition, distribution, and abundance, and composition of non-water volatiles"; }
        attribute :>> category = "Naming";
    }
    occurrence <'FD-050'> 'Model shortens 20 source gap titles' : SourceDiscrepancy {
        doc /* These model gap names differ from the Volume 00 gap list titles (mostly to drop commas): TG-0806 'Payload Offloading, Handling, and Manipulation for Surface Assets'; TG-1001 'High-performance Actuators, Sensors, and Interfaces'; TG-0103 'High-bandwidth, High-reliability Surface-to-Surface Communications'; TG-1103 'Mars Entry, Descent, and Landing for Human Exploration'; TG-0303 'Dormancy Recovery for Habitat Water Storage, Distribution, and Reclamation'; TG-1003 'Integrated System Fault/Anomaly Diagnosis, Decision Support, and Response'; TG-0605 'Lunar Regolith Excavation, Manipulation, and Transportation'; TG-0101 'Positioning, Navigation, and Timing for Lunar Surface Extreme Environments'; TG-0701 'Packing, Transport, and Use of Conditioned Supplies and Commodities'; TG-0501 'Robotic Inspection, Maintenance, and Repair'; TG-0104 'Earth-Independent Surface Positioning, Navigation, and Timing for Deep Space Missions'; TG-0102 'High-bandwidth, High-reliability Deep Space Communications'; TG-0502 'In-situ Manufacturing of Spares, Repairs, and New Parts'; DN-001 L 'Sustained, site-specific sub-meter scale imaging of lunar South Pole exploration zones and sites'; DN-002 L 'Comprehensive, high-fidelity digital elevation map (DEM) coverage of lunar South Pole exploration zones and sites'; DN-003 L 'High-resolution, time-resolved thermal mapping of lunar South Pole exploration regions and sites'; DN-007 L 'In-situ measurements of the horizontal and vertical distribution, abundance, and physical structure of shallow bulk water ice'; DN-013 L (see FD-V00-13); DN-020 M 'Geotechnical properties of Mars regolith, rocks, and bedrock at diverse geographic locations'; DN-055 M 'Impact of the Martian environment on plant, animal, and microbial growth, physiology, and reproduction.'. Some shortenings drop content (e.g. TG-0501 drops Inspection; TG-1001 drops Interfaces). */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Introduction > Gap Definition > Technology Gaps > Gap List"; quote = "TG-0806 | Payload Offloading, Handling, and Manipulation for Surface Assets"; }
        attribute :>> category = "Consistency";
    }
    occurrence <'FD-051'> 'Scope sentence is ungrammatical' : SourceDiscrepancy {
        doc /* Scope says 'It does not comprehensive and may not include critical enabling, robotic, or non-NASA systems'; a word such as 'claim to be' is missing. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Introduction > Scope"; quote = "It does not comprehensive and may not include critical enabling, robotic, or non-NASA systems"; }
        attribute :>> category = "Naming";
    }
    occurrence <'FD-052'> 'Small Asset definition is garbled' : SourceDiscrepancy {
        doc /* The glossary defines Small Asset as 'For lunar other, non-utilization assets less than 6t in mass', which reads as a fragment. */
        @Source { document = "ADD Volume 00 - Foundations"; section = "Reference > Glossary of Terms"; quote = "For lunar other, non-utilization assets less than 6t in mass."; }
        attribute :>> category = "Naming";
    }
    occurrence <'FD-053'> 'Unexplained identifier TH-2 in the Artemis missions text' : SourceDiscrepancy {
        doc /* The text cites "(TH-2)" after landing humans on the Moon without explanation; objective IDs elsewhere use the form TH-02 L. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Artemis Objectives > Artemis Missions"; quote = "landing humans on the Moon (TH-2)"; }
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-054'> 'Inconsistent naming of the Exploration Extravehicular Activity System' : SourceDiscrepancy {
        doc /* The same element is called "Exploration Extravehicular Activity (xEVA) System", "Exploration Extravehicular Activity Systems" and "Exploration Extravehicular System" in the same volume. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Elements and Assets > Extravehicular Activities"; quote = "The Exploration Extravehicular System element is a next-generation spacesuit designed to support Artemis mission EVAs."; }
        attribute :>> category = "Naming";
    }
    occurrence <'FD-055'> 'Inconsistent naming of the C&PNT interoperability standards' : SourceDiscrepancy {
        doc /* The interoperability standard is called both "International Communications System Interoperability Standard" and "International Communication System Interoperability Standard(s)"; LunaNet is called both "Interoperability Specification" and "Interoperability Standard". */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Elements and Assets > Communications and PNT > Interoperability Considerations"; quote = "the International Communication System Interoperability Standards, and the LunaNet Interoperability Standard"; }
        attribute :>> category = "Naming";
    }
    occurrence <'FD-056'> 'LCRNS expanded as both Systems and Services' : SourceDiscrepancy {
        doc /* LCRNS is expanded as "Lunar Communications Relay and Navigation Systems" in the text but the evolution figure caption reads "Lunar Communications, Relay, and Navigation Services Evolution". */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Elements and Assets > Communications and PNT > Networks Evolution"; quote = "Lunar Communications, Relay, and Navigation Services Evolution"; }
        attribute :>> category = "Naming";
    }
    occurrence <'FD-057'> 'LCRNS capabilities figure is a graphics placeholder' : SourceDiscrepancy {
        doc /* The LCRNS capabilities overview figure is a placeholder. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Elements and Assets > Communications and PNT > Networks Evolution"; quote = "GRAPHICS PLACEHOLDERUpdated LCRNS Capabilities Overview"; }
        attribute :>> category = "Completeness";
    }
    occurrence <'FD-058'> 'Representative element functions are FN-X-XXX placeholders in Volume 01' : SourceDiscrepancy {
        doc /* Every Representative Element Functions table (SCaN, HLS, Orion, SLS, EGS, xEVA System) holds six FN-X-XXX placeholder rows to be completed from the decomposition spreadsheets. */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Elements and Assets > Representative Element Functions"; quote = "FN-X-XXX | To be completed with content from decomposition spreadsheets after review period."; }
        attribute :>> category = "Completeness";
    }
    occurrence <'FD-059'> 'Garbled sentence about the first Artemis success' : SourceDiscrepancy {
        doc /* The sentence merges two phrasings ("began successfully" and "saw its first success"). */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Artemis Objectives > Artemis Missions"; quote = "The Artemis campaign began successfully saw its first success in 2022"; }
        attribute :>> category = "Naming";
    }
    occurrence <'FD-060'> 'Uncrewed Human-Class Delivery Lander listed under crewed transport' : SourceDiscrepancy {
        doc /* The Crewed Transport section lists the uncrewed Human-Class Delivery Lander among its elements, while the model classes it under Cargo Transport; the HLS section also spells it "Human-class Delivery Landers". */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Elements and Assets > Crewed Transport"; quote = "These currently include the Space Launch System rocket, Orion spacecraft, Human Landing System, and the Human-Class Delivery Lander."; }
        attribute :>> category = "Classification";
    }
    occurrence <'FD-061'> 'Missing sentence break in the operational vision' : SourceDiscrepancy {
        doc /* Two sentences run together without a period after "Human Landing System". */
        @Source { document = "ADD Volume 01 - Artemis"; section = "Target State > Operational Vision"; quote = "Orion will rendezvous with the Human Landing System Two crew members will prepare for descent"; }
        attribute :>> category = "Naming";
    }
    occurrence <'FD-062'> 'Round-trip distance does not match 950 Moon round trips' : SourceDiscrepancy {
        doc /* About 2 billion km is said to be roughly 950 round trips to the Moon, but a lunar round trip is about 770,000 km, so 950 round trips is about 730 million km (2 billion km is about 2,600 round trips). */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Unique Considerations for Mars"; quote = "about 2 billion kilometers on the odometer — roughly equivalent to 950 round trips to the Moon"; }
        attribute :>> category = "Consistency";
    }
    occurrence <'FD-063'> 'Misspelled white paper title Mars Transporatation' : SourceDiscrepancy {
        doc /* The 2022 white paper title is misspelled "Transporatation". */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Unique Considerations for Mars > White Papers"; quote = "2022 | Mars Transporatation"; }
        attribute :>> category = "Naming";
    }
    occurrence <'FD-064'> 'Associated gap tables are TG-XXXX and DN-XXX XX placeholders' : SourceDiscrepancy {
        doc /* The Associated Technology Gaps and Associated Data Gaps tables of SR1, MTN, SCaN and SkyFall each hold three placeholder rows; element functional mappings for Mars are forward work. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Elements and Assets > Associated Technology Gaps"; quote = "TG-XXXX | To be completed with content from decomposition spreadsheets after review period."; }
        attribute :>> category = "Completeness";
    }
    occurrence <'FD-065'> 'Duplicated words in the Mars Telecommunications Network description' : SourceDiscrepancy {
        doc /* "develop the develop the" is repeated. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Elements and Assets > Communications and PNT > Mars Telecommunications Network"; quote = "NASA has selected Blue Origin to develop the develop the Mars Telecommunications Network."; }
        attribute :>> category = "Naming";
    }
    occurrence <'FD-066'> 'Power section cites a Definition Tasks section that is titled differently' : SourceDiscrepancy {
        doc /* The Power section refers to the "Definition Tasks" section, but the heading is "Definition Task Outcomes" under Mars Architecture Definition; the parenthesis is also never closed. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Elements and Assets > Power"; quote = "for more details on rationale, see the “Definition Tasks” section of this volume."; }
        attribute :>> category = "Traceability";
    }
    occurrence <'FD-067'> 'Mars technology gap priorities skip numbers and bins are sparse' : SourceDiscrepancy {
        doc /* The Mars technology gap table's priorities are not contiguous (e.g. 1, 2, 5, 6, 7 ... 11, 13, 15) because shared ranks are omitted without explanation, and the Bin column is filled only on the first row of each bin. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Capability Gaps > Technology Gaps"; quote = "TG-0806 | Payload Offloading, Handling, and Manipulation for Surface Assets | 2 |  |"; }
        attribute :>> category = "Completeness";
    }
    occurrence <'FD-068'> 'MD-12 dated by year while other outcomes cite an Architecture Concept Review' : SourceDiscrepancy {
        doc /* MD-12 is said to be decided "In 2026" with no review named, while MD-02, MD-04, MD-07 and MD-08 cite the Architecture Concept Review where they were adopted; MD-05 gives neither date nor review. */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Mars Architecture Definition > MD-12"; quote = "In 2026, the agency formally decided that the architecture shall provide systems that enable two-way communication"; }
        attribute :>> category = "Completeness";
    }
    occurrence <'FD-069'> 'Garbled sentences in the Mars volume' : SourceDiscrepancy {
        doc /* Several sentences are ungrammatical: "At closest Mars ever approaches Earth is about", "must addressing atmospheric entry", "two Mars new definition task outcomes", "NASA’s designs its human exploration architecture". */
        @Source { document = "ADD Volume 03 - Mars"; section = "Campaign Definition > Unique Considerations for Mars"; quote = "At closest Mars ever approaches Earth is about 54 million kilometers"; }
        attribute :>> category = "Naming";
    }
    occurrence <'FD-070'> 'Duplicated words in remote exploration regions sentence' : SourceDiscrepancy {
        doc /* The source reads 'Remote exploration regions enable regions enable unique scientific and technology development opportunities' with words repeated. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Phased Implementation > Moon Base Phases"; quote = "Remote exploration regions enable regions enable unique scientific"; }
        attribute :>> category = "Naming";
    }
    occurrence <'FD-071'> 'Site distribution graphic is a placeholder' : SourceDiscrepancy {
        doc /* The figure 'Site distribution and infrastructure placement considerations' is a GRAPHIC PLACEHOLDER in the source. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Phased Implementation > Implementation Factors > Strategic Surface Distribution"; quote = "GRAPHIC PLACEHOLDER"; }
        attribute :>> category = "Completeness";
    }
    occurrence <'FD-072'> 'Domain buildup graphic is a placeholder' : SourceDiscrepancy {
        doc /* The figure 'Operational domains and infrastructure buildup order of operations' is a GRAPHIC PLACEHOLDER in the source. */
        @Source { document = "ADD Volume 02 - Moon Base"; section = "Operational Vision > Operational Domains"; quote = "GRAPHIC PLACEHOLDER"; }
        attribute :>> category = "Completeness";
    }
}
