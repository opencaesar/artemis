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
    private import Traces::*;
    private import FunctionAllocations::*;

    // SourceDiscrepancy (35)
    occurrence 'FD-001' : SourceDiscrepancy {
        doc /* Goal "Lunar Infrastructure" abbreviated (LS) but its objectives use LI- */
        attribute :>> title = "Goal \"Lunar Infrastructure\" abbreviated (LS) but its objectives use LI-";
        attribute :>> source = "Model build";
        attribute :>> category = "Naming";
    }
    occurrence 'FD-002' : SourceDiscrepancy {
        doc /* FN-L-401 L uses functional area FA-L-400 which is not defined in the Key sheet */
        attribute :>> title = "FN-L-401 L uses functional area FA-L-400 which is not defined in the Key sheet";
        attribute :>> source = "Model build";
        attribute :>> category = "Taxonomy";
    }
    occurrence 'FD-003' : SourceDiscrepancy {
        doc /* FN-L-402 L uses functional area FA-L-400 which is not defined in the Key sheet */
        attribute :>> title = "FN-L-402 L uses functional area FA-L-400 which is not defined in the Key sheet";
        attribute :>> source = "Model build";
        attribute :>> category = "Taxonomy";
    }
    occurrence 'FD-004' : SourceDiscrepancy {
        doc /* FN-L-403 L uses functional area FA-L-400 which is not defined in the Key sheet */
        attribute :>> title = "FN-L-403 L uses functional area FA-L-400 which is not defined in the Key sheet";
        attribute :>> source = "Model build";
        attribute :>> category = "Taxonomy";
    }
    occurrence 'FD-005' : SourceDiscrepancy {
        doc /* FN-M-701 L uses functional area FA-M-700 which is not defined in the Key sheet */
        attribute :>> title = "FN-M-701 L uses functional area FA-M-700 which is not defined in the Key sheet";
        attribute :>> source = "Model build";
        attribute :>> category = "Taxonomy";
    }
    occurrence 'FD-006' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-C-101 L */
        attribute :>> title = "Full Decomp lists a placeholder function \"BLANK\" under UC-C-101 L";
        attribute :>> source = "Model build";
        attribute :>> category = "Traceability";
    }
    occurrence 'FD-007' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-G-201 L */
        attribute :>> title = "Full Decomp lists a placeholder function \"BLANK\" under UC-G-201 L";
        attribute :>> source = "Model build";
        attribute :>> category = "Traceability";
    }
    occurrence 'FD-008' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-U-801 L */
        attribute :>> title = "Full Decomp lists a placeholder function \"BLANK\" under UC-U-801 L";
        attribute :>> source = "Model build";
        attribute :>> category = "Traceability";
    }
    occurrence 'FD-009' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-G-301 L */
        attribute :>> title = "Full Decomp lists a placeholder function \"BLANK\" under UC-G-301 L";
        attribute :>> source = "Model build";
        attribute :>> category = "Traceability";
    }
    occurrence 'FD-010' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-U-802 L */
        attribute :>> title = "Full Decomp lists a placeholder function \"BLANK\" under UC-U-802 L";
        attribute :>> source = "Model build";
        attribute :>> category = "Traceability";
    }
    occurrence 'FD-011' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-U-803 L */
        attribute :>> title = "Full Decomp lists a placeholder function \"BLANK\" under UC-U-803 L";
        attribute :>> source = "Model build";
        attribute :>> category = "Traceability";
    }
    occurrence 'FD-012' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-U-804 L */
        attribute :>> title = "Full Decomp lists a placeholder function \"BLANK\" under UC-U-804 L";
        attribute :>> source = "Model build";
        attribute :>> category = "Traceability";
    }
    occurrence 'FD-013' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-U-805 L */
        attribute :>> title = "Full Decomp lists a placeholder function \"BLANK\" under UC-U-805 L";
        attribute :>> source = "Model build";
        attribute :>> category = "Traceability";
    }
    occurrence 'FD-014' : SourceDiscrepancy {
        doc /* Use case UC-U-723 appears in Full Decomp but not in Use Cases CLEAN */
        attribute :>> title = "Use case UC-U-723 appears in Full Decomp but not in Use Cases CLEAN";
        attribute :>> source = "Model build";
        attribute :>> category = "Traceability";
    }
    occurrence 'FD-015' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-P-501 L */
        attribute :>> title = "Full Decomp lists a placeholder function \"BLANK\" under UC-P-501 L";
        attribute :>> source = "Model build";
        attribute :>> category = "Traceability";
    }
    occurrence 'FD-016' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-P-502 L */
        attribute :>> title = "Full Decomp lists a placeholder function \"BLANK\" under UC-P-502 L";
        attribute :>> source = "Model build";
        attribute :>> category = "Traceability";
    }
    occurrence 'FD-017' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-U-726 L */
        attribute :>> title = "Full Decomp lists a placeholder function \"BLANK\" under UC-U-726 L";
        attribute :>> source = "Model build";
        attribute :>> category = "Traceability";
    }
    occurrence 'FD-018' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-U-807 L */
        attribute :>> title = "Full Decomp lists a placeholder function \"BLANK\" under UC-U-807 L";
        attribute :>> source = "Model build";
        attribute :>> category = "Traceability";
    }
    occurrence 'FD-019' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-H-201 L */
        attribute :>> title = "Full Decomp lists a placeholder function \"BLANK\" under UC-H-201 L";
        attribute :>> source = "Model build";
        attribute :>> category = "Traceability";
    }
    occurrence 'FD-020' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-T-501 L */
        attribute :>> title = "Full Decomp lists a placeholder function \"BLANK\" under UC-T-501 L";
        attribute :>> source = "Model build";
        attribute :>> category = "Traceability";
    }
    occurrence 'FD-021' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-U-727 L */
        attribute :>> title = "Full Decomp lists a placeholder function \"BLANK\" under UC-U-727 L";
        attribute :>> source = "Model build";
        attribute :>> category = "Traceability";
    }
    occurrence 'FD-022' : SourceDiscrepancy {
        doc /* Full Decomp contains a placeholder use case "BLANK" */
        attribute :>> title = "Full Decomp contains a placeholder use case \"BLANK\"";
        attribute :>> source = "Model build";
        attribute :>> category = "Traceability";
    }
    occurrence 'FD-023' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under a BLANK use case */
        attribute :>> title = "Full Decomp lists a placeholder function \"BLANK\" under a BLANK use case";
        attribute :>> source = "Model build";
        attribute :>> category = "Traceability";
    }
    occurrence 'FD-024' : SourceDiscrepancy {
        doc /* Full Decomp lists a placeholder function "BLANK" under UC-U-806 L */
        attribute :>> title = "Full Decomp lists a placeholder function \"BLANK\" under UC-U-806 L";
        attribute :>> source = "Model build";
        attribute :>> category = "Traceability";
    }
    occurrence 'FD-025' : SourceDiscrepancy {
        doc /* UC-T-201 L text in Vol 02 (MBO-2A) differs from workbook */
        attribute :>> title = "UC-T-201 L text in Vol 02 (MBO-2A) differs from workbook";
        attribute :>> source = "Model build";
        attribute :>> category = "Consistency";
    }
    occurrence 'FD-026' : SourceDiscrepancy {
        doc /* UC-M-101 L text in Vol 02 (MBO-2C) differs from workbook */
        attribute :>> title = "UC-M-101 L text in Vol 02 (MBO-2C) differs from workbook";
        attribute :>> source = "Model build";
        attribute :>> category = "Consistency";
    }
    occurrence 'FD-027' : SourceDiscrepancy {
        doc /* DN-034 L (Objectives Enabled) cites AS-01 L but Vol 00 defines AS-01 LM */
        attribute :>> title = "DN-034 L (Objectives Enabled) cites AS-01 L but Vol 00 defines AS-01 LM";
        attribute :>> source = "Model build";
        attribute :>> category = "Consistency";
    }
    occurrence 'FD-028' : SourceDiscrepancy {
        doc /* DN-035 L (Objectives Enabled) cites AS-01 L but Vol 00 defines AS-01 LM */
        attribute :>> title = "DN-035 L (Objectives Enabled) cites AS-01 L but Vol 00 defines AS-01 LM";
        attribute :>> source = "Model build";
        attribute :>> category = "Consistency";
    }
    occurrence 'FD-029' : SourceDiscrepancy {
        doc /* DN-038 LM (Objectives Enabled) cites OP-6 LM but Vol 00 defines OP-06 L */
        attribute :>> title = "DN-038 LM (Objectives Enabled) cites OP-6 LM but Vol 00 defines OP-06 L";
        attribute :>> source = "Model build";
        attribute :>> category = "Consistency";
    }
    occurrence 'FD-030' : SourceDiscrepancy {
        doc /* DN-038 LM (Objectives Supported) cites OP-7 L but Vol 00 defines OP-07 LM */
        attribute :>> title = "DN-038 LM (Objectives Supported) cites OP-7 L but Vol 00 defines OP-07 LM";
        attribute :>> source = "Model build";
        attribute :>> category = "Consistency";
    }
    occurrence 'FD-031' : SourceDiscrepancy {
        doc /* DN-059 M (Objectives Enabled) cites LPS-04 M but Vol 00 defines LPS-04 LM */
        attribute :>> title = "DN-059 M (Objectives Enabled) cites LPS-04 M but Vol 00 defines LPS-04 LM";
        attribute :>> source = "Model build";
        attribute :>> category = "Consistency";
    }
    occurrence 'FD-032' : SourceDiscrepancy {
        doc /* DN-060 M (Objectives Enabled) cites LPS-04 M but Vol 00 defines LPS-04 LM */
        attribute :>> title = "DN-060 M (Objectives Enabled) cites LPS-04 M but Vol 00 defines LPS-04 LM";
        attribute :>> source = "Model build";
        attribute :>> category = "Consistency";
    }
    occurrence 'FD-033' : SourceDiscrepancy {
        doc /* Characteristics & Needs (Vol 00 methodology) are not captured in the decomposition workbook */
        attribute :>> title = "Characteristics & Needs (Vol 00 methodology) are not captured in the decomposition workbook";
        attribute :>> source = "Model build";
        attribute :>> category = "Completeness";
    }
    occurrence 'FD-034' : SourceDiscrepancy {
        doc /* No off-nominal ConOps scenarios are described (SEHB 4.1.1.2.4 expects them) */
        attribute :>> title = "No off-nominal ConOps scenarios are described (SEHB 4.1.1.2.4 expects them)";
        attribute :>> source = "Model build";
        attribute :>> category = "Completeness";
    }
    occurrence 'FD-035' : SourceDiscrepancy {
        doc /* The technology gap detail spreadsheet (state of the art, targets, scores, traces) is not in docs/ */
        attribute :>> title = "The technology gap detail spreadsheet (state of the art, targets, scores, traces) is not in docs/";
        attribute :>> source = "Model build";
        attribute :>> category = "Completeness";
    }

}
