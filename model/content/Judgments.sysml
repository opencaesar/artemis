package Judgments {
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
    private import Traces::*;
    private import Campaigns::*;
    private import OperationalVision::*;
    private import Strategy::*;

    occurrence <'MJ-001'> 'RT-1 is a concern of SH-INTL' : ModelingJudgment {
        doc /* The ADD names the stakeholders and the tenets but does not say whose concern each tenet is; the modeler matched them from the tenets' text. */
        attribute :>> relation = "is a concern of";
        attribute :>> linkedFrom = "RT-1";
        attribute :>> linkedTo = "SH-INTL";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-002'> 'RT-2 is a concern of SH-IND' : ModelingJudgment {
        doc /* The ADD names the stakeholders and the tenets but does not say whose concern each tenet is; the modeler matched them from the tenets' text. */
        attribute :>> relation = "is a concern of";
        attribute :>> linkedFrom = "RT-2";
        attribute :>> linkedTo = "SH-IND";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-003'> 'RT-3 is a concern of SH-CREW' : ModelingJudgment {
        doc /* The ADD names the stakeholders and the tenets but does not say whose concern each tenet is; the modeler matched them from the tenets' text. */
        attribute :>> relation = "is a concern of";
        attribute :>> linkedFrom = "RT-3";
        attribute :>> linkedTo = "SH-CREW";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-004'> 'RT-4 is a concern of SH-CREW' : ModelingJudgment {
        doc /* The ADD names the stakeholders and the tenets but does not say whose concern each tenet is; the modeler matched them from the tenets' text. */
        attribute :>> relation = "is a concern of";
        attribute :>> linkedFrom = "RT-4";
        attribute :>> linkedTo = "SH-CREW";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-005'> 'RT-4 is a concern of SH-ACAD' : ModelingJudgment {
        doc /* The ADD names the stakeholders and the tenets but does not say whose concern each tenet is; the modeler matched them from the tenets' text. */
        attribute :>> relation = "is a concern of";
        attribute :>> linkedFrom = "RT-4";
        attribute :>> linkedTo = "SH-ACAD";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-006'> 'RT-5 is a concern of SH-PROG' : ModelingJudgment {
        doc /* The ADD names the stakeholders and the tenets but does not say whose concern each tenet is; the modeler matched them from the tenets' text. */
        attribute :>> relation = "is a concern of";
        attribute :>> linkedFrom = "RT-5";
        attribute :>> linkedTo = "SH-PROG";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-007'> 'RT-6 is a concern of SH-USG' : ModelingJudgment {
        doc /* The ADD names the stakeholders and the tenets but does not say whose concern each tenet is; the modeler matched them from the tenets' text. */
        attribute :>> relation = "is a concern of";
        attribute :>> linkedFrom = "RT-6";
        attribute :>> linkedTo = "SH-USG";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-008'> 'RT-6 is a concern of SH-INTL' : ModelingJudgment {
        doc /* The ADD names the stakeholders and the tenets but does not say whose concern each tenet is; the modeler matched them from the tenets' text. */
        attribute :>> relation = "is a concern of";
        attribute :>> linkedFrom = "RT-6";
        attribute :>> linkedTo = "SH-INTL";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-009'> 'RT-7 is a concern of SH-PROG' : ModelingJudgment {
        doc /* The ADD names the stakeholders and the tenets but does not say whose concern each tenet is; the modeler matched them from the tenets' text. */
        attribute :>> relation = "is a concern of";
        attribute :>> linkedFrom = "RT-7";
        attribute :>> linkedTo = "SH-PROG";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-010'> 'RT-7 is a concern of SH-INTL' : ModelingJudgment {
        doc /* The ADD names the stakeholders and the tenets but does not say whose concern each tenet is; the modeler matched them from the tenets' text. */
        attribute :>> relation = "is a concern of";
        attribute :>> linkedFrom = "RT-7";
        attribute :>> linkedTo = "SH-INTL";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-011'> 'RT-7 is a concern of SH-IND' : ModelingJudgment {
        doc /* The ADD names the stakeholders and the tenets but does not say whose concern each tenet is; the modeler matched them from the tenets' text. */
        attribute :>> relation = "is a concern of";
        attribute :>> linkedFrom = "RT-7";
        attribute :>> linkedTo = "SH-IND";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-012'> 'RT-8 is a concern of SH-PROG' : ModelingJudgment {
        doc /* The ADD names the stakeholders and the tenets but does not say whose concern each tenet is; the modeler matched them from the tenets' text. */
        attribute :>> relation = "is a concern of";
        attribute :>> linkedFrom = "RT-8";
        attribute :>> linkedTo = "SH-PROG";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-013'> 'RT-9 is a concern of SH-IND' : ModelingJudgment {
        doc /* The ADD names the stakeholders and the tenets but does not say whose concern each tenet is; the modeler matched them from the tenets' text. */
        attribute :>> relation = "is a concern of";
        attribute :>> linkedFrom = "RT-9";
        attribute :>> linkedTo = "SH-IND";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-014'> 'RT-9 is a concern of SH-USG' : ModelingJudgment {
        doc /* The ADD names the stakeholders and the tenets but does not say whose concern each tenet is; the modeler matched them from the tenets' text. */
        attribute :>> relation = "is a concern of";
        attribute :>> linkedFrom = "RT-9";
        attribute :>> linkedTo = "SH-USG";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-015'> 'CONOPS-ARTEMIS-1 is allocated to SLS' : ModelingJudgment {
        doc /* The ADD's nominal mission names the elements in its prose; which element carries out each step is the modeler's reading. */
        attribute :>> relation = "is allocated to";
        attribute :>> linkedFrom = "CONOPS-ARTEMIS-1";
        attribute :>> linkedTo = "SLS";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-016'> 'CONOPS-ARTEMIS-1 is allocated to ORION' : ModelingJudgment {
        doc /* The ADD's nominal mission names the elements in its prose; which element carries out each step is the modeler's reading. */
        attribute :>> relation = "is allocated to";
        attribute :>> linkedFrom = "CONOPS-ARTEMIS-1";
        attribute :>> linkedTo = "ORION";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-017'> 'CONOPS-ARTEMIS-1 is allocated to EGS' : ModelingJudgment {
        doc /* The ADD's nominal mission names the elements in its prose; which element carries out each step is the modeler's reading. */
        attribute :>> relation = "is allocated to";
        attribute :>> linkedFrom = "CONOPS-ARTEMIS-1";
        attribute :>> linkedTo = "EGS";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-018'> 'CONOPS-ARTEMIS-1 realizes UC-T-101 L' : ModelingJudgment {
        doc /* The ADD does not tie the nominal mission's steps to use cases; the modeler matched them by their text. */
        attribute :>> relation = "realizes";
        attribute :>> linkedFrom = "CONOPS-ARTEMIS-1";
        attribute :>> linkedTo = "UC-T-101 L";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-019'> 'CONOPS-ARTEMIS-2 is allocated to ORION' : ModelingJudgment {
        doc /* The ADD's nominal mission names the elements in its prose; which element carries out each step is the modeler's reading. */
        attribute :>> relation = "is allocated to";
        attribute :>> linkedFrom = "CONOPS-ARTEMIS-2";
        attribute :>> linkedTo = "ORION";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-020'> 'CONOPS-ARTEMIS-2 is allocated to HLS' : ModelingJudgment {
        doc /* The ADD's nominal mission names the elements in its prose; which element carries out each step is the modeler's reading. */
        attribute :>> relation = "is allocated to";
        attribute :>> linkedFrom = "CONOPS-ARTEMIS-2";
        attribute :>> linkedTo = "HLS";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-021'> 'CONOPS-ARTEMIS-2 realizes UC-T-102 L' : ModelingJudgment {
        doc /* The ADD does not tie the nominal mission's steps to use cases; the modeler matched them by their text. */
        attribute :>> relation = "realizes";
        attribute :>> linkedFrom = "CONOPS-ARTEMIS-2";
        attribute :>> linkedTo = "UC-T-102 L";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-022'> 'CONOPS-ARTEMIS-3 is allocated to HLS' : ModelingJudgment {
        doc /* The ADD's nominal mission names the elements in its prose; which element carries out each step is the modeler's reading. */
        attribute :>> relation = "is allocated to";
        attribute :>> linkedFrom = "CONOPS-ARTEMIS-3";
        attribute :>> linkedTo = "HLS";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-023'> 'CONOPS-ARTEMIS-3 realizes UC-T-105 L' : ModelingJudgment {
        doc /* The ADD does not tie the nominal mission's steps to use cases; the modeler matched them by their text. */
        attribute :>> relation = "realizes";
        attribute :>> linkedFrom = "CONOPS-ARTEMIS-3";
        attribute :>> linkedTo = "UC-T-105 L";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-024'> 'CONOPS-ARTEMIS-4 is allocated to XEVAS' : ModelingJudgment {
        doc /* The ADD's nominal mission names the elements in its prose; which element carries out each step is the modeler's reading. */
        attribute :>> relation = "is allocated to";
        attribute :>> linkedFrom = "CONOPS-ARTEMIS-4";
        attribute :>> linkedTo = "XEVAS";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-025'> 'CONOPS-ARTEMIS-4 is allocated to HLS' : ModelingJudgment {
        doc /* The ADD's nominal mission names the elements in its prose; which element carries out each step is the modeler's reading. */
        attribute :>> relation = "is allocated to";
        attribute :>> linkedFrom = "CONOPS-ARTEMIS-4";
        attribute :>> linkedTo = "HLS";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-026'> 'CONOPS-ARTEMIS-4 realizes UC-M-101 L' : ModelingJudgment {
        doc /* The ADD does not tie the nominal mission's steps to use cases; the modeler matched them by their text. */
        attribute :>> relation = "realizes";
        attribute :>> linkedFrom = "CONOPS-ARTEMIS-4";
        attribute :>> linkedTo = "UC-M-101 L";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-027'> 'CONOPS-ARTEMIS-5 is allocated to HLS' : ModelingJudgment {
        doc /* The ADD's nominal mission names the elements in its prose; which element carries out each step is the modeler's reading. */
        attribute :>> relation = "is allocated to";
        attribute :>> linkedFrom = "CONOPS-ARTEMIS-5";
        attribute :>> linkedTo = "HLS";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-028'> 'CONOPS-ARTEMIS-5 is allocated to ORION' : ModelingJudgment {
        doc /* The ADD's nominal mission names the elements in its prose; which element carries out each step is the modeler's reading. */
        attribute :>> relation = "is allocated to";
        attribute :>> linkedFrom = "CONOPS-ARTEMIS-5";
        attribute :>> linkedTo = "ORION";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-029'> 'CONOPS-ARTEMIS-5 realizes UC-T-105 L' : ModelingJudgment {
        doc /* The ADD does not tie the nominal mission's steps to use cases; the modeler matched them by their text. */
        attribute :>> relation = "realizes";
        attribute :>> linkedFrom = "CONOPS-ARTEMIS-5";
        attribute :>> linkedTo = "UC-T-105 L";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-030'> 'CONOPS-ARTEMIS-6 is allocated to ORION' : ModelingJudgment {
        doc /* The ADD's nominal mission names the elements in its prose; which element carries out each step is the modeler's reading. */
        attribute :>> relation = "is allocated to";
        attribute :>> linkedFrom = "CONOPS-ARTEMIS-6";
        attribute :>> linkedTo = "ORION";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-031'> 'CONOPS-ARTEMIS-7 is allocated to EGS' : ModelingJudgment {
        doc /* The ADD's nominal mission names the elements in its prose; which element carries out each step is the modeler's reading. */
        attribute :>> relation = "is allocated to";
        attribute :>> linkedFrom = "CONOPS-ARTEMIS-7";
        attribute :>> linkedTo = "EGS";
        attribute :>> basis = "Modeler";
    }
    occurrence <'MJ-032'> 'KPP-01 has as its subject EC-CT' : ModelingJudgment {
        doc /* The ADD ties each KPP to an operational domain, not to an element; the element class is inferred from the domain. */
        attribute :>> relation = "has as its subject";
        attribute :>> linkedFrom = "KPP-01";
        attribute :>> linkedTo = "EC-CT";
        attribute :>> basis = "Inferred";
    }
    occurrence <'MJ-033'> 'KPP-02 has as its subject EC-CT' : ModelingJudgment {
        doc /* The ADD ties each KPP to an operational domain, not to an element; the element class is inferred from the domain. */
        attribute :>> relation = "has as its subject";
        attribute :>> linkedFrom = "KPP-02";
        attribute :>> linkedTo = "EC-CT";
        attribute :>> basis = "Inferred";
    }
    occurrence <'MJ-034'> 'KPP-03 has as its subject EC-CPNT' : ModelingJudgment {
        doc /* The ADD ties each KPP to an operational domain, not to an element; the element class is inferred from the domain. */
        attribute :>> relation = "has as its subject";
        attribute :>> linkedFrom = "KPP-03";
        attribute :>> linkedTo = "EC-CPNT";
        attribute :>> basis = "Inferred";
    }
    occurrence <'MJ-035'> 'KPP-04 has as its subject EC-CPNT' : ModelingJudgment {
        doc /* The ADD ties each KPP to an operational domain, not to an element; the element class is inferred from the domain. */
        attribute :>> relation = "has as its subject";
        attribute :>> linkedFrom = "KPP-04";
        attribute :>> linkedTo = "EC-CPNT";
        attribute :>> basis = "Inferred";
    }
    occurrence <'MJ-036'> 'KPP-05 has as its subject EC-PWR' : ModelingJudgment {
        doc /* The ADD ties each KPP to an operational domain, not to an element; the element class is inferred from the domain. */
        attribute :>> relation = "has as its subject";
        attribute :>> linkedFrom = "KPP-05";
        attribute :>> linkedTo = "EC-PWR";
        attribute :>> basis = "Inferred";
    }
    occurrence <'MJ-037'> 'KPP-06 has as its subject EC-PWR' : ModelingJudgment {
        doc /* The ADD ties each KPP to an operational domain, not to an element; the element class is inferred from the domain. */
        attribute :>> relation = "has as its subject";
        attribute :>> linkedFrom = "KPP-06";
        attribute :>> linkedTo = "EC-PWR";
        attribute :>> basis = "Inferred";
    }
    occurrence <'MJ-038'> 'KPP-08 has as its subject EC-UM' : ModelingJudgment {
        doc /* The ADD ties each KPP to an operational domain, not to an element; the element class is inferred from the domain. */
        attribute :>> relation = "has as its subject";
        attribute :>> linkedFrom = "KPP-08";
        attribute :>> linkedTo = "EC-UM";
        attribute :>> basis = "Inferred";
    }
    occurrence <'MJ-039'> 'KPP-09 has as its subject EC-UM' : ModelingJudgment {
        doc /* The ADD ties each KPP to an operational domain, not to an element; the element class is inferred from the domain. */
        attribute :>> relation = "has as its subject";
        attribute :>> linkedFrom = "KPP-09";
        attribute :>> linkedTo = "EC-UM";
        attribute :>> basis = "Inferred";
    }
    occurrence <'MJ-040'> 'KPP-11 has as its subject EC-LOG' : ModelingJudgment {
        doc /* The ADD ties each KPP to an operational domain, not to an element; the element class is inferred from the domain. */
        attribute :>> relation = "has as its subject";
        attribute :>> linkedFrom = "KPP-11";
        attribute :>> linkedTo = "EC-LOG";
        attribute :>> basis = "Inferred";
    }
    occurrence <'MJ-041'> 'KPP-12 has as its subject EC-LOG' : ModelingJudgment {
        doc /* The ADD ties each KPP to an operational domain, not to an element; the element class is inferred from the domain. */
        attribute :>> relation = "has as its subject";
        attribute :>> linkedFrom = "KPP-12";
        attribute :>> linkedTo = "EC-LOG";
        attribute :>> basis = "Inferred";
    }
    occurrence <'MJ-042'> 'KPP-14 has as its subject EC-HAB' : ModelingJudgment {
        doc /* The ADD ties each KPP to an operational domain, not to an element; the element class is inferred from the domain. */
        attribute :>> relation = "has as its subject";
        attribute :>> linkedFrom = "KPP-14";
        attribute :>> linkedTo = "EC-HAB";
        attribute :>> basis = "Inferred";
    }
    occurrence <'MJ-043'> 'M-ARTEMIS-I uses SCAN' : ModelingJudgment {
        doc /* Tested communications and tracking system. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "M-ARTEMIS-I";
        attribute :>> linkedTo = "SCAN";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-044'> 'M-LEO-RENDEZVOUS uses HLS' : ModelingJudgment {
        doc /* The text says test landers. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "M-LEO-RENDEZVOUS";
        attribute :>> linkedTo = "HLS";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-045'> 'M-CREWED-LANDING is about TH-02 L' : ModelingJudgment {
        doc /* The text cites TH-2, presumably objective TH-02 L. */
        attribute :>> relation = "is about";
        attribute :>> linkedFrom = "M-CREWED-LANDING";
        attribute :>> linkedTo = "TH-02 L";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-046'> 'M-SURFACE-EVA uses XEVAS' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "M-SURFACE-EVA";
        attribute :>> linkedTo = "XEVAS";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-047'> 'M-UNCREWED-CARGO uses HDL' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "M-UNCREWED-CARGO";
        attribute :>> linkedTo = "HDL";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-048'> 'TS-ARTEMIS uses ORION' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "TS-ARTEMIS";
        attribute :>> linkedTo = "ORION";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-049'> 'TS-ARTEMIS uses HLS' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "TS-ARTEMIS";
        attribute :>> linkedTo = "HLS";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-050'> 'TS-ARTEMIS uses SLS' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "TS-ARTEMIS";
        attribute :>> linkedTo = "SLS";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-051'> 'MO-HUMAN-HEALTH refines HBS' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "refines";
        attribute :>> linkedFrom = "MO-HUMAN-HEALTH";
        attribute :>> linkedTo = "HBS";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-052'> 'MO-SCI-SOUTH-POLE refines LPS' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "refines";
        attribute :>> linkedFrom = "MO-SCI-SOUTH-POLE";
        attribute :>> linkedTo = "LPS";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-053'> 'MO-SCI-PSR-VOLATILES refines LPS' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "refines";
        attribute :>> linkedFrom = "MO-SCI-PSR-VOLATILES";
        attribute :>> linkedTo = "LPS";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-054'> 'MO-SCI-SUN-HISTORY refines HS' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "refines";
        attribute :>> linkedFrom = "MO-SCI-SUN-HISTORY";
        attribute :>> linkedTo = "HS";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-055'> 'MO-SCI-SPACE-WEATHER refines HS' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "refines";
        attribute :>> linkedFrom = "MO-SCI-SPACE-WEATHER";
        attribute :>> linkedTo = "HS";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-056'> 'MO-SCI-PARTIAL-GRAVITY refines HBS' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "refines";
        attribute :>> linkedFrom = "MO-SCI-PARTIAL-GRAVITY";
        attribute :>> linkedTo = "HBS";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-057'> 'SS-SURFACE-COMMS-LEGACY is about EC-CPNT' : ModelingJudgment {
        doc /* Surface-to-surface communications service of the C&PNT class. */
        attribute :>> relation = "is about";
        attribute :>> linkedFrom = "SS-SURFACE-COMMS-LEGACY";
        attribute :>> linkedTo = "EC-CPNT";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-058'> 'SS-SURFACE-COMMS-3GPP is about EC-CPNT' : ModelingJudgment {
        doc /* Surface-to-surface communications service of the C&PNT class. */
        attribute :>> relation = "is about";
        attribute :>> linkedFrom = "SS-SURFACE-COMMS-3GPP";
        attribute :>> linkedTo = "EC-CPNT";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-059'> 'N-PNT-USER-SIDE is about EC-CPNT' : ModelingJudgment {
        doc /* PNT capabilities of the C&PNT class. */
        attribute :>> relation = "is about";
        attribute :>> linkedFrom = "N-PNT-USER-SIDE";
        attribute :>> linkedTo = "EC-CPNT";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-060'> 'IS-LUNANET is about LCRNS' : ModelingJudgment {
        doc /* Lunar C&PNT services interoperate under it. */
        attribute :>> relation = "is about";
        attribute :>> linkedFrom = "IS-LUNANET";
        attribute :>> linkedTo = "LCRNS";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-061'> 'MD-01 is about SEG-4' : ModelingJudgment {
        doc /* The initial Humans to Mars segment. */
        attribute :>> relation = "is about";
        attribute :>> linkedFrom = "MD-01";
        attribute :>> linkedTo = "SEG-4";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-062'> 'MFA-NUCLEAR is about EC-PWR' : ModelingJudgment {
        doc /* Power element class. */
        attribute :>> relation = "is about";
        attribute :>> linkedFrom = "MFA-NUCLEAR";
        attribute :>> linkedTo = "EC-PWR";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-063'> 'WP-2023-SURFACE-POWER informs MD-07' : ModelingJudgment {
        doc /* Same subject as the surface power generation technology decision. */
        attribute :>> relation = "informs";
        attribute :>> linkedFrom = "WP-2023-SURFACE-POWER";
        attribute :>> linkedTo = "MD-07";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-064'> 'WP-2023-COMMS-DISRUPTION informs MD-12' : ModelingJudgment {
        doc /* Same subject as the crew communications disruption decision. */
        attribute :>> relation = "informs";
        attribute :>> linkedFrom = "WP-2023-COMMS-DISRUPTION";
        attribute :>> linkedTo = "MD-12";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-065'> 'WP-2024-CREW-COMPLEMENT informs MD-05' : ModelingJudgment {
        doc /* Crew complement is the subject of the number of crew decision. */
        attribute :>> relation = "informs";
        attribute :>> linkedFrom = "WP-2024-CREW-COMPLEMENT";
        attribute :>> linkedTo = "MD-05";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-066'> 'MR-MD12-TWO-WAY-COMMS has as its subject EC-CPNT' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "has as its subject";
        attribute :>> linkedFrom = "MR-MD12-TWO-WAY-COMMS";
        attribute :>> linkedTo = "EC-CPNT";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-067'> 'DC-SA-P1 is about KPP-01' : ModelingJudgment {
        doc /* Phase KPP. */
        attribute :>> relation = "is about";
        attribute :>> linkedFrom = "DC-SA-P1";
        attribute :>> linkedTo = "KPP-01";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-068'> 'DC-SA-P2 uses EC-CT' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "DC-SA-P2";
        attribute :>> linkedTo = "EC-CT";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-069'> 'DC-SA-P2 is about KPP-02' : ModelingJudgment {
        doc /* Phase KPP. */
        attribute :>> relation = "is about";
        attribute :>> linkedFrom = "DC-SA-P2";
        attribute :>> linkedTo = "KPP-02";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-070'> 'DC-SA-P2-OFF uses EC-UM' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "DC-SA-P2-OFF";
        attribute :>> linkedTo = "EC-UM";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-071'> 'VS-SACD-1 uses EC-CT' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-SACD-1";
        attribute :>> linkedTo = "EC-CT";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-072'> 'VS-SACD-2 uses EC-CT' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-SACD-2";
        attribute :>> linkedTo = "EC-CT";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-073'> 'VS-SACD-3 uses EC-CT' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-SACD-3";
        attribute :>> linkedTo = "EC-CT";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-074'> 'VS-SACD-4 uses EC-CT' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-SACD-4";
        attribute :>> linkedTo = "EC-CT";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-075'> 'VS-SACD-5 uses EC-UM' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-SACD-5";
        attribute :>> linkedTo = "EC-UM";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-076'> 'VS-SACD-7 uses HLS' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-SACD-7";
        attribute :>> linkedTo = "HLS";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-077'> 'DC-CP-P1 is about KPP-03' : ModelingJudgment {
        doc /* Phase KPP. */
        attribute :>> relation = "is about";
        attribute :>> linkedFrom = "DC-CP-P1";
        attribute :>> linkedTo = "KPP-03";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-078'> 'DC-CP-P2 is about KPP-04' : ModelingJudgment {
        doc /* Phase KPP. */
        attribute :>> relation = "is about";
        attribute :>> linkedFrom = "DC-CP-P2";
        attribute :>> linkedTo = "KPP-04";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-079'> 'VS-COMM-1 uses EC-CPNT' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-COMM-1";
        attribute :>> linkedTo = "EC-CPNT";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-080'> 'VS-COMM-4 uses LCRNS' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-COMM-4";
        attribute :>> linkedTo = "LCRNS";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-081'> 'IS-WIRELESS uses EC-UM' : ModelingJudgment {
        doc /* Small mobile assets. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "IS-WIRELESS";
        attribute :>> linkedTo = "EC-UM";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-082'> 'DC-PW-P1 is about KPP-05' : ModelingJudgment {
        doc /* Phase KPP. */
        attribute :>> relation = "is about";
        attribute :>> linkedFrom = "DC-PW-P1";
        attribute :>> linkedTo = "KPP-05";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-083'> 'DC-PW-P2-SOLAR is about KPP-06' : ModelingJudgment {
        doc /* Phase KPP. */
        attribute :>> relation = "is about";
        attribute :>> linkedFrom = "DC-PW-P2-SOLAR";
        attribute :>> linkedTo = "KPP-06";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-084'> 'DC-PW-P2-NUC uses LR1' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "DC-PW-P2-NUC";
        attribute :>> linkedTo = "LR1";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-085'> 'VS-PWR-1 uses EC-PWR' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-PWR-1";
        attribute :>> linkedTo = "EC-PWR";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-086'> 'VS-PWR-3 uses EC-PWR' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-PWR-3";
        attribute :>> linkedTo = "EC-PWR";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-087'> 'VS-PWR-4 uses EC-UM' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-PWR-4";
        attribute :>> linkedTo = "EC-UM";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-088'> 'DC-MO-P1 uses LTV-HAM' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "DC-MO-P1";
        attribute :>> linkedTo = "LTV-HAM";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-089'> 'DC-MO-P1 is about KPP-07' : ModelingJudgment {
        doc /* Phase KPP. */
        attribute :>> relation = "is about";
        attribute :>> linkedFrom = "DC-MO-P1";
        attribute :>> linkedTo = "KPP-07";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-090'> 'DC-MO-P2-CREW uses LTV' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "DC-MO-P2-CREW";
        attribute :>> linkedTo = "LTV";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-091'> 'DC-MO-P2-LUR is about KPP-08' : ModelingJudgment {
        doc /* Phase KPP. */
        attribute :>> relation = "is about";
        attribute :>> linkedFrom = "DC-MO-P2-LUR";
        attribute :>> linkedTo = "KPP-08";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-092'> 'DC-MO-P3 uses LUR' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "DC-MO-P3";
        attribute :>> linkedTo = "LUR";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-093'> 'DC-MO-P3 is about KPP-09' : ModelingJudgment {
        doc /* Phase KPP. */
        attribute :>> relation = "is about";
        attribute :>> linkedFrom = "DC-MO-P3";
        attribute :>> linkedTo = "KPP-09";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-094'> 'VS-MOB-PWR-1 uses EC-PWR' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-MOB-PWR-1";
        attribute :>> linkedTo = "EC-PWR";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-095'> 'VS-MOB-PWR-1 uses EC-CT' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-MOB-PWR-1";
        attribute :>> linkedTo = "EC-CT";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-096'> 'VS-MOB-PWR-2 uses EC-UM' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-MOB-PWR-2";
        attribute :>> linkedTo = "EC-UM";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-097'> 'VS-MOB-PWR-3 uses EC-UM' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-MOB-PWR-3";
        attribute :>> linkedTo = "EC-UM";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-098'> 'VS-MOB-PWR-5 uses IS-WIRELESS' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-MOB-PWR-5";
        attribute :>> linkedTo = "IS-WIRELESS";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-099'> 'VS-MOB-LOG-1 uses LSCL' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-MOB-LOG-1";
        attribute :>> linkedTo = "LSCL";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-100'> 'VS-MOB-LOG-1 uses EC-UM' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-MOB-LOG-1";
        attribute :>> linkedTo = "EC-UM";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-101'> 'VS-MOB-CREW-1 uses HLS' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-MOB-CREW-1";
        attribute :>> linkedTo = "HLS";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-102'> 'VS-MOB-CREW-1 uses EC-CM' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-MOB-CREW-1";
        attribute :>> linkedTo = "EC-CM";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-103'> 'VS-MOB-CREW-3 uses XEVAS' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-MOB-CREW-3";
        attribute :>> linkedTo = "XEVAS";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-104'> 'VS-MOB-CREW-5 uses HLS' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-MOB-CREW-5";
        attribute :>> linkedTo = "HLS";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-105'> 'CR-MC uses ISH' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "CR-MC";
        attribute :>> linkedTo = "ISH";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-106'> 'LS-HAB-28 uses ISH' : ModelingJudgment {
        doc /* Source says Surface Habitat. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "LS-HAB-28";
        attribute :>> linkedTo = "ISH";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-107'> 'LS-HAB-28 uses CR-TANK' : ModelingJudgment {
        doc /* E.g. tanks via external pallet. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "LS-HAB-28";
        attribute :>> linkedTo = "CR-TANK";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-108'> 'DC-LG-P1 uses HLS' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "DC-LG-P1";
        attribute :>> linkedTo = "HLS";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-109'> 'DC-LG-P1 is about KPP-10' : ModelingJudgment {
        doc /* Phase KPP. */
        attribute :>> relation = "is about";
        attribute :>> linkedFrom = "DC-LG-P1";
        attribute :>> linkedTo = "KPP-10";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-110'> 'DC-LG-P2 is about KPP-11' : ModelingJudgment {
        doc /* Phase KPP. */
        attribute :>> relation = "is about";
        attribute :>> linkedFrom = "DC-LG-P2";
        attribute :>> linkedTo = "KPP-11";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-111'> 'DC-LG-P3 is about KPP-12' : ModelingJudgment {
        doc /* Phase KPP. */
        attribute :>> relation = "is about";
        attribute :>> linkedFrom = "DC-LG-P3";
        attribute :>> linkedTo = "KPP-12";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-112'> 'VS-LOG-1 uses EC-CT' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-LOG-1";
        attribute :>> linkedTo = "EC-CT";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-113'> 'VS-LOG-2 uses EC-UM' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-LOG-2";
        attribute :>> linkedTo = "EC-UM";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-114'> 'VS-LOG-3 uses EC-HAB' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-LOG-3";
        attribute :>> linkedTo = "EC-HAB";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-115'> 'VS-LOG-4 uses EC-UM' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-LOG-4";
        attribute :>> linkedTo = "EC-UM";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-116'> 'VS-LOG-5 uses EC-PWR' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-LOG-5";
        attribute :>> linkedTo = "EC-PWR";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-117'> 'DC-HB-P1 is about KPP-13' : ModelingJudgment {
        doc /* Phase KPP. */
        attribute :>> relation = "is about";
        attribute :>> linkedFrom = "DC-HB-P1";
        attribute :>> linkedTo = "KPP-13";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-118'> 'DC-HB-P2 uses ISH' : ModelingJudgment {
        doc /* Additional initial pressurized volumes. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "DC-HB-P2";
        attribute :>> linkedTo = "ISH";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-119'> 'DC-HB-P2 is about KPP-14' : ModelingJudgment {
        doc /* Phase KPP. */
        attribute :>> relation = "is about";
        attribute :>> linkedFrom = "DC-HB-P2";
        attribute :>> linkedTo = "KPP-14";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-120'> 'DC-HB-P3 uses EC-HAB' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "DC-HB-P3";
        attribute :>> linkedTo = "EC-HAB";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-121'> 'VS-HAB-1 uses EC-HAB' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-HAB-1";
        attribute :>> linkedTo = "EC-HAB";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-122'> 'VS-HAB-1 uses EC-UM' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-HAB-1";
        attribute :>> linkedTo = "EC-UM";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-123'> 'VS-HAB-4 uses EC-PWR' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-HAB-4";
        attribute :>> linkedTo = "EC-PWR";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-124'> 'VS-HAB-4 uses EC-CPNT' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-HAB-4";
        attribute :>> linkedTo = "EC-CPNT";
        attribute :>> basis = "Reading";
    }
    occurrence <'MJ-125'> 'VS-HAB-5 uses CR-MC' : ModelingJudgment {
        doc /* Suggested while reading the ADD; the text implies it but does not state it. */
        attribute :>> relation = "uses";
        attribute :>> linkedFrom = "VS-HAB-5";
        attribute :>> linkedTo = "CR-MC";
        attribute :>> basis = "Reading";
    }

}
