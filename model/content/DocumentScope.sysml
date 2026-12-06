package DocumentScope {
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

    package 'Volumes' {
        comment <'N-VOL-00'> 'Volume 00 Foundations' /* Frontmatter that explains the methodologies, taxonomies, and overarching concepts universal to the architecture approach. */
        comment <'N-VOL-01'> 'Volume 01 Artemis' /* Covers Artemis, the transportation systems and missions that take astronauts to the Moon. */
        comment <'N-VOL-02'> 'Volume 02 Moon Base' /* Covers the Moon Base, humanity’s first outpost on the lunar surface and a home for Artemis astronauts. */
        comment <'N-VOL-03'> 'Volume 03 Mars' /* Covers Mars, outlining NASA’s roadmap for human missions to the Red Planet defining NASA’s first exploration elements dedicated to that journey. */
    }
    package 'Supplements' {
        comment <'N-SUP-1'> 'Objective decomposition spreadsheet' /* Decomposes exploration systems and operations from the agency’s broader goals for crewed exploration of deep space; also highlights capability gaps that NASA must close with new agency- or partner-developed systems. */
        comment <'N-SUP-2'> 'Architecture-driven technology gaps spreadsheet' /* Highlights where a needed capability exceeds the current technological state of the art; the gaps represent areas where strategic research and development investments would enable future crewed exploration missions. */
        comment <'N-SUP-3'> 'Architecture-driven data gaps spreadsheet' /* Highlights where a lack of information affects NASA’s ability to achieve human exploration objectives; the gaps represent areas where current or future NASA or partner missions can provide data to support future exploration. */
    }
    package 'Limitations' {
        comment <'N-LIM-0'> 'Limited to architecture development content' /* This document limits itself to content related to human exploration architecture development and associated pre-formulation activities. This document intentionally excludes programmatic, partnership, and procurement information outside of that narrow scope. */
        comment <'N-LIM-1'> 'Not a replacement for existing processes or agreements' /* The document is not a replacement for existing processes or agreements. Existing NASA mechanisms and processes for partnerships, procurements, etc., are unchanged. Existing formal governmental processes remain in effect. The architecture approach supports these processes; architecture products reflect formal process results. */
        comment <'N-LIM-2'> 'Not procurement direction' /* The document is not procurement direction. NASA formally documents and manages procurement processes. The agency defines procurement timing, requirements definition, and contract methods within those processes. This document only informs procurement by articulating needed capabilities. Architecture products communicate needs; they do not presuppose solutions. */
        comment <'N-LIM-3'> 'Not a manifest' /* The document is not a manifest. NASA’s Human Spaceflight Mission Directorate and constituent programs take responsibility for flight manifests, sequences, and mission design in concert with associated partners and/or contracts. The architecture reflects capabilities necessary to achieve objectives; the manifesting of flights to achieve objectives is subject to procurement, development, and implementation processes of implementing programs. */
        comment <'N-LIM-4'> 'Not a budget request' /* This document is not a budget request. NASA may fulfill architecture needs through various means, coordinating through the existing processes, procedures, and budget analysis. Architecture products inform these processes but do not presuppose how the agency allocates resources. */
        comment <'N-LIM-5'> 'Not a policy document' /* This document is not a policy document. The Architecture Definition Document is a technical document that reflects the approved baseline for programs of record, contracts, partnerships, and funding. */
    }
}
