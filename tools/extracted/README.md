# Records read from the sources

The ADD states much of its content in lists, prose tables and quantified sentences that a script cannot read
reliably. Those were read section by section into these records: each is one thing a source states, with the
source's section and a short verbatim quote. `extracted_writer.py` writes them into the model with the docs
import; `verify_extracted.py` checks every quote against the documents in `docs/`.

Only what the sources state goes into the architecture: a link marked `"stated": false` (a reader's
judgment) is recorded as a modeling judgment for review instead (`content/Judgments.sysml`).

| File | What it holds |
|---|---|
| `vol00-foundations.json` | Volume 00: glossary, quantity descriptors, programmatic considerations, guiding questions, gap field definitions, volumes and limitations |
| `vol01-03-artemis-mars.json` | Volumes 01 and 03: missions, campaign objectives, target state, network service stages, interoperability standards, MD-01, reviews, white papers, the National Academies priorities, Mars-forward areas, Mars environment |
| `vol02-strategy.json` | Volume 02: strategic principles and thrusts, key enablers, phase objectives' strategic considerations and success criteria, site planning factors, phase target states |
| `vol02-operations.json` | Volume 02: each operational domain's considerations, interface standards, logistics carriers and scenarios, operational vignettes |
| `gapfill.json` | What an audit found still missing: element classes' capability evolution, element descriptions, utilization activities, gap prioritization, architecture considerations |
| Discrepancy records (in each file) | Problems in the sources themselves, written as source discrepancies after the import's own |

## The record format

Each extraction writes one JSON file: `{ "records": [ ... ] }`. A record is one element of the
architecture as a source document states it. A program turns the records into SysML, so follow
the format exactly.

```json
{
  "id": "SP-1",
  "name": "Prioritize schedule certainty",
  "kind": "StrategicPrinciple",
  "doc": "The source's own words for it (verbatim where short, else a faithful condensation).",
  "parent": "KE-MASS",
  "order": 1,
  "attributes": { "year": 2024, "crewSize": 4, "mass": { "value": 2, "unit": "t", "op": ">=" } },
  "links": [ { "rel": "frame", "to": "OD-1", "stated": true } ],
  "source": { "document": "ADD Volume 02 - Moon Base", "section": "Strategic Thrusts", "quote": "≤ 25 words copied from the source" }
}
```

## Fields

- `id` (required): the source's own identifier when it has one (`MD-01`, `TG-0802`). Otherwise
  assign one with the prefix of its kind (table below) and a number or short mnemonic
  (`SP-1`, `KE-MASS`, `MFA-DUST`). Unique within your file. No spaces at the ends.
- `name` (required): a concise meaningful name, **never containing a comma**. Keep the source's
  wording where it is already a short title.
- `kind` (required): one of the kinds below. Do not invent kinds; if nothing fits, use `Note`.
- `doc`: what the source says about it. Do not add facts the source does not state.
- `parent`: the `id` of the record (or existing model element) it is nested in, if the source nests
  it (a thrust's bullet under its thrust; a vignette's step under its vignette).
- `order`: position within its parent or list, when the source orders them (ranks, steps).
- `attributes`: quantities and properties the source states, by camelCase name. A number with a unit
  is `{ "value": n, "unit": "t" }` (units: t, kg, km, m, kW, W, V, kV, Mbps, min, h, d, yr, percent,
  deg); add `"op"` (`<`, `<=`, `=`, `>=`, `>`) when the source states a bound, and `"max"` for a
  range (`{ "value": 4, "max": 5, "unit": "t" }`). Text values are strings; yes/no are booleans.
- `links`: relationships to other records or to **existing model elements by their ID**
  (see `existing-ids.txt`: first column is the ID). `rel` is one of:
  - `frame` — this requirement, viewpoint or element addresses that concern
  - `satisfy` — this element satisfies that requirement
  - `refine` — this requirement refines (details) that one
  - `enable` — this enables that (a capability, domain or objective)
  - `inform` — this (study, paper, decision) informs that
  - `subject` — the requirement or scenario is about that element (class)
  - `perform` — this scenario step or phase performs that function
  - `uses` — this mission, scenario or step uses that element (a part in it)
  - `in` — this occurs during that (a phase, segment or mission)
  - `measures` — this measure or asset measures that
  - `about` — anything else the source relates explicitly (say which in `note`)
  `stated: true` only when the source itself states the link; `false` when it is your judgment
  (keep those few and obvious). Optional `note`.
- `source` (required): the document, the section heading path, and a short verbatim quote that
  shows the record is in the source.

## Kinds

| kind | prefix | what |
|---|---|---|
| StrategicPrinciple | SP | a guiding principle of a strategy |
| KeyEnabler | KE | a key architecture enabler (mass, power, volume) |
| StrategicThrust | ST | a strategic thrust or one of its bullets (nest bullets with `parent`) |
| StrategicConsideration | SC | a phase objective's strategic consideration (parent: the objective's ID, e.g. MBO-1A) |
| SiteFactor | SF | a surface distribution / site planning factor |
| DomainConsideration | DC | a consideration, feature, benefit, demand category or environmental influence an operational domain lists (parent: its OD ID, e.g. OD-3) |
| ProgrammaticConsideration | PC | a programmatic consideration facet |
| MarsForwardArea | MFA | a Moon-to-Mars risk-reduction area |
| GuidingQuestion | GQ | an architecture-definition guiding question |
| SuccessCriterionPart | SCP | one quantified sentence of a phase objective's success criterion (parent: the objective's ID), with its quantities as attributes |
| TargetState | TS | a stated target state of a campaign or program |
| MissionRequirement | MR | a requirement a decision or the text states ("shall", "no fewer than") |
| MissionObjective | MO | an objective specific to a volume's campaign (Artemis objectives) |
| SciencePriority | SPR | a ranked science priority from an external study (order = rank) |
| Mission | M | a flown or planned mission or mission type (attributes: year, crewed, crewSize, surfaceCrew) |
| ArchitectureReview | AR | a review event (e.g. an Architecture Concept Review of a year) |
| WhitePaper | WP | a published white paper (attributes: year) |
| ExternalStudy | ES | an external study or report (attributes: year, organization) |
| DefinitionTask | MD | a definition task not yet in the model (e.g. MD-01) |
| Vignette | VG | an operational vignette (attributes: phase; links: in the OD) |
| VignetteStep | VS | one step of a vignette, in order (parent: the vignette) |
| Carrier | CR | a logistics carrier type |
| LogisticsScenario | LS | a logistics mission scenario (attributes: crew, durationDays, mass…) |
| AllocationShare | AS | a share in a representative allocation table (attributes: share percent range) |
| InterfaceStandard | IS | an interface standard (voltage, power, connector) |
| DataAsset | DA | an existing data source or instrument the sources name (LRO LROC NAC, LOLA…) |
| EnvironmentFact | EF | a stated environment quantity (distance, latency) |
| GlossaryTerm | GT | a glossary term (name = the term; doc = its definition) |
| QuantityDescriptor | QD | a quantity class of an operation context (parent: a QD record for the context; attributes: mass range) |
| ServiceSnapshot | SS | a stated capability level of an element at a stage (attributes; links: about the element) |
| Discrepancy | FD | a problem in the sources themselves: contradictions, duplicates, unexplained IDs, placeholders (attributes: category) |
| Note | N | something important that fits nothing above |

## Rules

- Extract **everything structured** your sections hold: every list item, table row and quantified
  statement. Leave out only pure narrative. Completeness matters more than brevity.
- Never invent content. Every record must be traceable to its quote.
- Names: no commas, no trailing punctuation, ≤ 80 characters.
- Do not duplicate what the model already has (check `existing-ids.txt`); link to it instead.
- Write valid JSON (UTF-8). Validate it with `python3 -m json.tool <file> > /dev/null` before finishing.
