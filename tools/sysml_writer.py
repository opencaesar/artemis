"""Write the model (as import_docs.py builds it from the sources) in SysML v2 textual notation.

The SysML is the model of record: the documents read it back with SPARQL (through Sysmantic), so everything
they show is encoded here.

Encoding:
- the method and tailoring layers are library packages of definitions;
- content elements are usages or definitions typed by (or specializing) tailoring kinds; each is
  declared with its ADD ID as its short name and its ADD title as its name (its ID when it has no
  title), `<'HLS'> 'Human Landing System'`, and is referenced by its ID; it carries where it comes
  from as `@Source` metadata (the documents and the section), about the model element rather than a
  property of what it models, and its narrative as `doc`;
- relationships SysML has are written as SysML writes them: a use case's `satisfy` and `perform`, an
  `allocate`, a `#refinement` dependency, and the ConOps steps as actions of their scenario in
  `first ... then ...` order;
- the others are dependencies tagged with a relationship metadata kind from the method library,
  e.g. `#Enables dependency from 'DN-001 L' to 'LPS-01 LM';`;
- links the sources do not state are not relationships: each is a `ModelingJudgment` record (Judgments);
- phase-specific allocations and performances live in the Moon Base's time slices (`moonBase::'PH-1'`).
"""
import json
import re
from collections import defaultdict
from pathlib import Path

REL_METADATA = {
    'refines': 'Refines', 'satisfies': 'Satisfies', 'performs': 'Performs', 'allocatedTo': 'AllocatedTo',
    'allocatedToClass': 'AllocatedTo', 'categorizedBy': 'CategorizedBy', 'neededIn': 'NeededIn', 'activeIn': 'ActiveIn',
    'measures': 'Measures', 'concernOf': 'ConcernOf', 'motivates': 'Motivates', 'partOf': 'PartOf', 'succeeds': 'Succeeds',
    'enables': 'Enables', 'supports': 'Supports', 'primarySubArchitecture': 'PrimarySubArchitecture',
    'addresses': 'Addresses', 'objectiveOf': 'ObjectiveOf', 'stepOf': 'StepOf', 'realizes': 'Realizes',
    'informs': 'Informs', 'declaredUnallocated': 'DeclaredUnallocated', 'occursIn': 'OccursIn', 'uses': 'Uses', 'about': 'About',
}
# kinds written in SysML's own notation, not as tagged dependencies: a concern's `stakeholder`
# members, a requirement's `frame`, `first … then …`, the concerns a sub-architecture view's
# viewpoint frames, a phase's or segment's `satisfy`, a step's `include use case`, views' `expose`
# and nesting, a phase's parts
STANDARD = {'satisfies', 'performs', 'refines', 'allocatedTo', 'allocatedToClass', 'stepOf', 'concernOf', 'motivates', 'succeeds',
            'primarySubArchitecture', 'objectiveOf', 'realizes', 'activeIn', 'addresses', 'categorizedBy', 'partOf'}
ASSERTION_TAG = {}  # judgments are records (Judgments), not tagged links

# method kind -> SysML v2 definition keyword
METHOD_DEF = {
    'Need': 'requirement def', 'Goal': 'requirement def', 'Objective': 'requirement def',
    'MissionSuccessCriterion': 'requirement def', 'TechnicalRequirement': 'requirement def',
    'KPP': 'requirement def', 'TechnologyNeed': 'concern def',
    'Stakeholder': 'part def', 'Concern': 'concern def', 'Risk': 'concern def', 'Scenario': 'use case def',
    'MissionPhase': 'occurrence def', 'Function': 'action def', 'LogicalElement': 'part def', 'View': 'view def',
    'Interface': 'interface def', 'ProductElement': 'part def', 'DesignAlternative': 'part def',
    'Decision': 'occurrence def', 'TradeStudy': 'analysis def', 'Baseline': 'occurrence def',
    'Discrepancy': 'occurrence def', 'TechnicalData': 'item def', 'Mission': 'occurrence def', 'TechnicalReview': 'occurrence def',
}
USAGE = {'requirement def': 'requirement', 'concern def': 'concern', 'part def': 'part', 'occurrence def': 'occurrence',
         'view def': 'view'}

# kinds written as time slices of the architecture they are phases of: (its name, its source)
PHASE_KINDS = {'MoonBasePhase': ('Moon Base', 'Vol 02 Moon Base Phases')}

def phase_owner(kind):
    """The individual usage whose time slices a kind's phases are: `moonBase` for the Moon Base."""
    name = PHASE_KINDS[kind][0]
    return name[0].lower() + name.replace(' ', '')[1:]

STR, INT = 'ScalarValues::String', 'ScalarValues::Integer'
# tailoring kind -> [(SysML attribute, type, multiplicity, model attrs key)]
TAILORING_ATTRS = {
    'ExplorationObjective': [('destinations', STR, '[0..*]', 'destinations')],
    'ArchFunction': [('destinations', STR, '[0..*]', 'destinations')],
    'ObjectiveGoal': [('category', STR, '[0..1]', 'category')],
    'PhaseObjective': [('label', STR, '[0..1]', 'label')],
    'Segment': [('order', INT, '[0..1]', 'order')],
    'MoonBasePhase': [('order', INT, '[0..1]', 'order')],
    'OperationalDomain': [('order', INT, '[0..1]', 'order')],
    'ScenarioStep': [('order', INT, '[0..1]', 'order')],
    'SubArchitecture': [('letter', STR, '[0..1]', 'letter')],
    'TechnologyGap': [('priority', INT, '[0..1]', 'priority'), ('bin', INT, '[0..1]', 'bin'),
                      ('priorityLists', STR, '[0..*]', 'priority_lists'),
                      ('stateOfTheArt', STR, '[0..1]', None), ('performanceTarget', STR, '[0..1]', None),
                      # Vol 00's four priority metrics, unscored in the sources
                      ('criticality', 'ScalarValues::Real', '[0..1]', None), ('urgency', 'ScalarValues::Real', '[0..1]', None),
                      ('breadth', 'ScalarValues::Real', '[0..1]', None), ('depth', 'ScalarValues::Real', '[0..1]', None)],
    'DataGap': [('tier', INT, '[0..1]', 'tier'), ('destinations', STR, '[0..*]', 'destinations'),
                ('location', STR, '[0..*]', 'location'), ('dataType', STR, '[0..*]', 'data_type'),
                ('targetMeasurement', STR, '[0..1]', 'target'), ('currentState', STR, '[0..1]', 'current_state'),
                ('impactStatement', STR, '[0..1]', 'impact_statement'), ('benefitStatement', STR, '[0..1]', 'benefit_statement'),
                ('impactDrivers', STR, '[0..*]', 'impact_drivers'), ('benefitDrivers', STR, '[0..*]', 'benefit_drivers'),
                ('priorityLists', STR, '[0..*]', 'priority_lists')],
    'DesignImplementation': [('vendor', STR, '[0..1]', 'vendor')],
    'DefinitionTask': [('decided', INT, '[0..1]', 'decided'), ('review', STR, '[0..1]', 'review')],
    'SourceDiscrepancy': [('category', STR, '[0..1]', 'category')],
    'ModelingJudgment': [('relation', STR, '[0..1]', 'relation'), ('linkedFrom', STR, '[0..1]', 'linked_from'),
                         ('linkedTo', STR, '[0..1]', 'linked_to'), ('basis', STR, '[0..1]', 'basis')],
}


def q(name):
    return "'" + str(name).replace('\\', '\\\\').replace("'", "\\'") + "'"


def s(v):
    return '"' + str(v).replace('\\', '\\\\').replace('"', '\\"').replace('\r', ' ').replace('\n', ' ') + '"'


def decl(e):
    """A content element's declared short name (its ADD ID) and name (its title, else its ID)."""
    return f'<{q(e["id"])}> {q(e.get("decl_name") or e["id"])}'


VOLUMES = {'00': 'ADD Volume 00 - Foundations', '01': 'ADD Volume 01 - Artemis', '02': 'ADD Volume 02 - Moon Base',
           '03': 'ADD Volume 03 - Mars'}
DECOMPOSITION, DATA_GAPS = 'Lunar Objective Decomposition (2026)', 'Architecture-Driven Data Gaps (2026)'


def source_of(text, volumes=None):
    """Where an element comes from, as one style: the documents (by their titles) and the section."""
    text = (text or '').strip()
    if not text or text == 'Model build':
        return [], None  # made in building the model (a discrepancy found, a judgment): no source document
    if volumes:
        return [VOLUMES[v] for v in volumes if v in VOLUMES], None
    m = re.match(r'Vols? (\d\d)(?:-(\d\d))?\s*(.*)$', text)
    if m:
        first, last = int(m.group(1)), int(m.group(2) or m.group(1))
        section = re.sub(r'\s*\(RT-[^)]*\)|\s*\(Phase Three\+\)', '', m.group(3)).strip(' /') or None
        return [VOLUMES[f'{v:02d}'] for v in range(first, last + 1)], section
    if text.startswith('Decomposition workbook'):
        section = re.sub(r'^Decomposition workbook[: ]*', '', text).replace(' CLEAN', '').strip(' ()') or None
        return [DECOMPOSITION], (None if section and section.startswith('not described') else section)
    if text.startswith('Data gaps workbook'):
        return [DATA_GAPS], None
    return [text], None


def title_of(text):
    """A source discrepancy's short title (its full statement is its doc)."""
    rules = [
        (r'^(\S+ \S) uses functional area (\S+) which is not defined in the Key sheet$', r'\2 used by \1 is undefined'),
        (r'^Full Decomp lists a placeholder function "BLANK" under (.+)$', r'Placeholder function under \1'),
        (r'^Full Decomp contains a placeholder use case "BLANK"$', 'Placeholder use case'),
        (r'^Use case (\S+) appears in Full Decomp without its suffix.*$', r'\1 cited without its suffix'),
        (r'^(\S+ \S+) text in Vol 02 \((\S+)\) differs from workbook$', r'\1 text differs between the volume and the workbook'),
        (r'^(\S+ \S+) \(Objectives (\w+)\) cites (\S+ \S+) but Vol 00 defines (\S+ \S+)$', r'\1 cites \3 for \4'),
        (r'^Goal "Lunar Infrastructure" abbreviated \(LS\).*$', 'Goal LS numbers its objectives LI'),
        (r'^Characteristics & Needs.*$', 'Characteristics and needs not in the workbook'),
        (r'^No off-nominal ConOps scenarios.*$', 'No off-nominal scenarios'),
        (r'^(\d+) data gaps name a segment.*$', r'Segment in the Phase column of \1 data gaps'),
        (r'^(\S+ \S) is in the (PH-\S+) allocation sheets but.*$', r'\1 allocated in \2 but not needed there'),
    ]
    for pattern, title in rules:
        if re.match(pattern, text):
            return re.sub(pattern, title, text)
    return text


def doc(text, indent):
    text = (text or '').replace('*/', '* /').strip()
    return f'{indent}doc /* {text} */\n' if text else ''


def value_literal(v):
    if isinstance(v, bool):
        return 'true' if v else 'false'
    if isinstance(v, int):
        return str(v)
    return s(v)


# Names never hold a comma: where a source's title does (often a one-line summary, not a name), the
# element gets a concise name of the model's and the title opens its description. The functions'
# and use cases' names (the workbook gives each a statement, not a name) are in names.json.
NAMES = {
    'CONOPS-ARTEMIS-4': 'Conduct surface EVAs',
    'CONOPS-ARTEMIS-7': 'Recover crew and samples after splashdown',
    'DN-001 L': 'South Pole sub-meter site imaging',
    'DN-002 L': 'South Pole high-resolution elevation maps',
    'DN-003 L': 'South Pole time-resolved thermal mapping',
    'DN-007 L': 'In-situ shallow water ice distribution and structure',
    'DN-013 L': 'In-situ South Pole non-water volatiles',
    'DN-020 M': 'Mars regolith and rock geotechnical properties',
    'DN-055 M': 'Martian environment effects on biological growth',
    'EC-CPNT': 'Communications and PNT',
    'FD-035': 'Technology gap details missing from the sources',
    'KPP-03': 'Up to 150 Mbps off-surface with one terminal for three users',
    'KPP-04': 'Up to 550 Mbps off-surface with three terminals for 5+ users each',
    'KPP-05': 'Two survive-the-night power systems over 1 kW',
    'KPP-06': '3–5 kW across three locations and 10 kW at the center',
    'KPP-08': 'Relocate 2 tons of cargo on 10 km trips up 10–15 degree slopes',
    'KPP-09': 'Relocate 5 tons of cargo on repeated 10 km trips up 15–20 degree slopes',
    'NEED': 'Human exploration from the Moon to Mars and beyond',
    'OD-2': 'Communications and PNT',
    'SA-C': 'Communications and PNT Systems',
    'SH-NASA': 'NASA organizations and technical authorities',
    'TG-0101': 'Lunar surface PNT in extreme environments',
    'TG-0102': 'High-bandwidth high-reliability deep space communications',
    'TG-0103': 'High-bandwidth high-reliability surface communications',
    'TG-0104': 'Earth-independent surface PNT for deep space',
    'TG-0303': 'Dormancy recovery for habitat water systems',
    'TG-0501': 'Robotic maintenance and repair',
    'TG-0502': 'In-situ manufacturing of spares and parts',
    'TG-0605': 'Lunar regolith excavation and transport',
    'TG-0701': 'Transport and use of conditioned supplies',
    'TG-0806': 'Surface payload offloading and handling',
    'TG-1001': 'High-performance actuators and sensors',
    'TG-1003': 'Integrated fault diagnosis and response',
    'TG-1103': 'Mars entry descent and landing for human exploration',
}

# The quantities a key performance parameter states (Vol 02 gives them in its sentence): measures of
# performance the KPP owns and constrains, the operational domain's (the ADD does not say which
# elements must meet them). KPPs stated without a quantity have none.
MOP = '#ParametersOfInterestMetadata::MeasureOfPerformance attribute'
KPP_MEASURES = {
    'KPP-01': ([('landedMass', 'ISQ::MassValue')], 'landedMass >= 1 [SI::tonne]'),
    'KPP-02': ([('deliveredMass', 'ISQ::MassValue')], 'deliveredMass > 5 [SI::tonne]'),
    'KPP-03': ([('offSurfaceCapacityMbps', 'ScalarValues::Real'), ('surfaceTerminals', 'ScalarValues::Integer'), ('usersPerTerminal', 'ScalarValues::Integer')],
               'offSurfaceCapacityMbps >= 150 and surfaceTerminals >= 1 and usersPerTerminal >= 3'),
    'KPP-04': ([('offSurfaceCapacityMbps', 'ScalarValues::Real'), ('surfaceTerminals', 'ScalarValues::Integer'), ('usersPerTerminal', 'ScalarValues::Integer')],
               'offSurfaceCapacityMbps >= 550 and surfaceTerminals >= 3 and usersPerTerminal >= 5'),
    'KPP-05': ([('powerSystems', 'ScalarValues::Integer'), ('generationPerSystem', 'ISQ::PowerValue'), ('hibernationDuration', 'ISQ::DurationValue')],
               'powerSystems >= 2 and generationPerSystem > 1 [SI::kW] and hibernationDuration > 120 [SI::h]'),
    'KPP-06': ([('distributedPower', 'ISQ::PowerValue'), ('powerLocations', 'ScalarValues::Integer'), ('centralPower', 'ISQ::PowerValue')],
               'distributedPower >= 3 [SI::kW] and powerLocations >= 3 and centralPower >= 10 [SI::kW]'),
    'KPP-08': ([('relocatedMass', 'ISQ::MassValue'), ('tripDistance', 'ISQ::LengthValue'), ('traversableSlope', 'ISQ::AngularMeasureValue')],
               "relocatedMass >= 2 [SI::tonne] and tripDistance >= 10 [SI::km] and traversableSlope >= 10 [SI::'°']"),
    'KPP-09': ([('relocatedMass', 'ISQ::MassValue'), ('tripDistance', 'ISQ::LengthValue'), ('traversableSlope', 'ISQ::AngularMeasureValue')],
               "relocatedMass >= 5 [SI::tonne] and tripDistance >= 10 [SI::km] and traversableSlope >= 15 [SI::'°']"),
    'KPP-11': ([('palletCapacity', 'ISQ::MassValue')], 'palletCapacity >= 2 [SI::tonne]'),
    'KPP-12': ([('carrierCapacity', 'ISQ::MassValue')], 'carrierCapacity >= 4 [SI::tonne]'),
    'KPP-14': ([('crewHabitable', 'ScalarValues::Integer')], 'crewHabitable >= 4'),
}

# The element class each KPP's measures belong to: the ADD ties a KPP to an operational domain
# (`#Measures`), not to an element, so the class is inferred from the domain (OD-1 surface access and
# cargo delivery, OD-2 communications and PNT, OD-3 power, OD-4 mobility, OD-5 logistics, OD-6
# habitation). Each measure is an attribute of that class, declared once; the KPP has the class as
# its subject and constrains the subject's measures.
KPP_SUBJECT = {
    'KPP-01': 'EC-CT', 'KPP-02': 'EC-CT', 'KPP-03': 'EC-CPNT', 'KPP-04': 'EC-CPNT', 'KPP-05': 'EC-PWR', 'KPP-06': 'EC-PWR',
    'KPP-08': 'EC-UM', 'KPP-09': 'EC-UM', 'KPP-11': 'EC-LOG', 'KPP-12': 'EC-LOG', 'KPP-14': 'EC-HAB',
}

# The definition tasks whose outcome Vol 03 states as a choice among alternatives: each a trade study
# (TradeStudies::TradeStudy) in its decision, with the alternatives the text names, the one selected
# (when one was), and the drivers the text gives as its rationale.
TRADES = {
    'MD-02': ('Target state down-select',
              ['Multiple short-duration missions to the same site', 'Multiple long-duration missions to the same site',
               'Multiple short-duration missions to different sites'],
              None,
              'A down-select by benefit and risk and cost removed all single-mission scenarios and the most expensive one.'),
    'MD-05': ('Crew size trade', ['Crew of four', 'Crew of six'], None,
              'Crew health and performance and mission and operational risk drove the decision: fewer than four crew is an unacceptable crew risk; six adds redundancy and opportunity but challenges feasibility.'),
    'MD-07': ('Surface power trade', ['Fission power', 'Photovoltaic arrays with energy storage'], 'Fission power',
              'Mitigating loss-of-mission risk: fission is robust to Martian environmental and atmospheric conditions and gives consistent power across landing sites and around the clock and through global dust storms.'),
}

def write_sysml(model, out_dir: Path):
    out_dir = Path(out_dir)
    for sub in ('method', 'tailoring', 'content'):
        (out_dir / sub).mkdir(parents=True, exist_ok=True)
        for old in (out_dir / sub).glob('*.sysml'):  # drop files from earlier builds
            old.unlink()
    meta = model['metamodel']

    # --- method library ---------------------------------------------------------------
    lines = ['library package SEMethod {',
             '    doc /* Concepts from the NASA Systems Engineering Handbook (SP-2016-6105 Rev2). */',
             '    private import ScalarValues::*;', '']
    by_process = defaultdict(list)
    for k, v in meta['method'].items():
        by_process[v['process']].append((k, v))
    for proc, kinds in by_process.items():
        lines.append(f'    // --- {proc} ---')
        for k, v in kinds:
            kw = METHOD_DEF[k]
            abstract = 'abstract ' if kw == 'interface def' else ''
            lines.append(f'    {abstract}{kw} {k} {{')
            lines.append(f'        doc /* SEHB {v["section"]}: {v["description"]} */')
            lines.append(f'        @SEProcess {{ process = {s(v["process"])}; section = {s(v["section"])}; }}')
            if k == 'Objective':
                lines.append('        attribute isBinding : Boolean = false;  // objectives are not requirements (SEHB 4.1.1.2.3)')
            lines.append('    }')
        lines.append('')
    lines += ['    // --- Annotations ---',
              '    metadata def SEProcess { attribute process : String; attribute section : String; }',
              '    metadata def Source {',
              '        doc /* Where a model element comes from: the source document (and sheet), and the ADD volumes it appears in. */',
              '        attribute document : String[0..*];',
              '        attribute section : String[0..1];',
              '        attribute quote : String[0..1];',
              '    }',
              '', '    // --- Relationship kinds (applied as metadata on dependencies) ---']
    for m in sorted({v for k, v in REL_METADATA.items() if k not in STANDARD}):
        lines.append(f'    metadata def {m};')
    lines.append('}')
    (out_dir / 'method' / 'SEMethod.sysml').write_text('\n'.join(lines) + '\n')

    # --- tailoring library -------------------------------------------------------------
    lines = ['library package ADDTailoring {',
             '    doc /* ADD-specific kinds, each specializing a SE Handbook concept. */',
             '    private import SEMethod::*;', '']
    # what each field of a gap record means, as the sources define it
    from extracted_writer import field_docs
    field_doc, kind_fields = field_docs(model.get('extracted', []))
    for k, v in meta['tailoring'].items():
        # a Moon Base phase is a time slice of the Moon Base, so a part: the Moon Base during it
        kw = 'part def' if k in PHASE_KINDS else METHOD_DEF[v['specializes']]
        if k in ('SubArchitecture', 'OperationalDomain'):
            # what every sub-architecture or domain view looks at: each frames its own concerns in its `vp`
            what = 'a sub-architecture' if k == 'SubArchitecture' else 'an operational domain'
            lines += [f'    viewpoint def {k}Viewpoint {{',
                      f'        doc /* The concerns {what} addresses. */', '    }']
        lines.append(f'    {"abstract " if kw == "interface def" else ""}{kw} {k} :> {v["specializes"]} {{')
        fields = ''.join(f'\n{f}: {t}' for f, t in kind_fields.get(k, []))
        lines.append(f'        doc /* {v["description"]}' + (f'\n\nIts other fields:{fields}' if fields else '') + ' */')
        for name, typ, mult, _ in TAILORING_ATTRS.get(k, []):
            d = field_doc.get((k, name), '').replace('*/', '* /')
            lines.append(f'        attribute {name} : {typ}{mult}' + (f' {{ doc /* {d} */ }}' if d else ';'))
        if k in ('SubArchitecture', 'OperationalDomain'):
            lines.append(f'        viewpoint vp : {k}Viewpoint;')
        lines.append('    }')
    lines.append('}')
    (out_dir / 'tailoring' / 'ADDTailoring.sysml').write_text('\n'.join(lines) + '\n')

    # --- domain library ----------------------------------------------------------------
    # (no domain library: destinations are the volumes' words, Moon and Mars)

    # --- content -----------------------------------------------------------------------
    els = {e['id']: e for e in model['elements']}
    names = {**json.loads((Path(__file__).parent / 'names.json').read_text()), **NAMES}
    for e in els.values():
        if e['id'] in names and e['name'] != names[e['id']]:
            title = e['name']
            # The source's title opens the description (not an ID used as a name).
            if title and title != e['id'] and title not in (e['text'] or ''):
                e['text'] = f'{title}.\n\n{e["text"]}' if e['text'] else f'{title}.'
            e['name'] = names[e['id']]
    commas = sorted(e['id'] for e in els.values() if ',' in (e['name'] or ''))
    assert not commas, f'names with a comma (give them one in NAMES): {commas}'
    tail = meta['tailoring']
    specializes = defaultdict(list)
    for r in model['relations']:
        if r['kind'] == 'specializes':
            specializes[r['source']].append(r['target'])

    FILES = {
        'StakeholderExpectations': ['ExplorationNeed', 'ValuePillar', 'ArchStakeholder', 'RecurringTenet', 'ObjectiveGoal',
                                    'ExplorationObjective', 'PhaseObjective', 'SuccessCriterion', 'DomainKPP'],
        'Taxonomy': ['SubArchitecture', 'FunctionalArea', 'Segment', 'MoonBasePhase', 'OperationalDomain'],
        'ConOps': ['UseCase', 'OperationalScenario', 'ScenarioStep'],
        'Functions': ['ArchFunction'],
        'Elements': ['ElementClass', 'Element', 'ElementConfiguration', 'DesignImplementation'],
        'Gaps': ['TechnologyGap', 'DataGap'],
        'Decisions': ['DefinitionTask'],
        'Discrepancies': ['SourceDiscrepancy'],
        'Judgments': ['ModelingJudgment'],
    }
    # what was read from the sources' lists and prose (tools/extracted): its packages, and what it adds
    # to elements the script import made
    from extracted_writer import render as render_extracted, UNIMPORTED
    existing_kind = {i: e['kind'] for i, e in els.items()}
    fds = sum(1 for e in els.values() if e['kind'] == 'SourceDiscrepancy')
    x_packages, x_extra, _, _ = render_extracted(model.get('extracted', []), existing_kind, q, s, doc,
                                                 lambda i: (f'{phase_owner(els[i]["kind"])}::{q(i)}' if els[i]['kind'] in PHASE_KINDS else q(i)), fds)
    # imported by the others: not the glossary and notes, whose names (Element, Mission) are not the kinds'
    content_pkgs = list(FILES) + ['Traces'] + sorted(set(x_packages) - set(FILES) - {'Traces'} - set(UNIMPORTED))
    imports = ['    private import SEMethod::*;', '    private import ADDTailoring::*;'] + \
              [f'    private import {p}::*;' for p in content_pkgs]

    def body_of(e):
        out = []
        # where it comes from: metadata about the model element, not an attribute of what it models
        prov = []
        docs, section = source_of(e['source'], e['attrs'].get('volumes') if e['kind'] == 'Element' else None)
        if docs:
            prov.append('document = ' + (s(docs[0]) if len(docs) == 1 else '(' + ', '.join(s(d) for d in docs) + ')') + ';')
        if section:
            prov.append(f'section = {s(section)};')
        if prov:
            out.append('@Source { ' + ' '.join(prov) + ' }')
        for name, _, mult, key in TAILORING_ATTRS.get(e['kind'], []):
            v = e['attrs'].get(key) if key else None
            if v is None or v == [] or v == '':
                continue
            if mult == '[0..*]':
                vals = v if isinstance(v, list) else [v]
                out.append(f'attribute :>> {name} = (' + ', '.join(value_literal(x) for x in vals) + ');')
            else:
                out.append(f'attribute :>> {name} = {value_literal(v)};')
        return out

    def ref(i):
        return f'{phase_owner(els[i]["kind"])}::{q(i)}' if els[i]['kind'] in PHASE_KINDS else q(i)

    def dep(r, indent='    '):
        tags = f'#{REL_METADATA[r["kind"]]}'
        if r['attrs'].get('asserted_by'):
            tags += f' #{ASSERTION_TAG[r["attrs"]["asserted_by"]]}'
        if r['kind'] == 'refines':
            return f'{indent}#refinement dependency from {q(r["source"])} to {q(r["target"])};'
        if r['kind'] == 'measures':
            # a KPP makes an objective measurable: a refinement of it, which measures it
            return f'{indent}#refinement #Measures dependency from {ref(r["source"])} to {ref(r["target"])};'
        if r['kind'] in ('allocatedTo', 'allocatedToClass'):
            return allocate(r, indent)
        if r['kind'] == 'succeeds':
            return f'{indent}first {ref(r["target"])} then {ref(r["source"])};'

        return f'{indent}{tags} dependency from {ref(r["source"])} to {ref(r["target"])};'

    # what an element holds: a use case's `satisfy` and `perform`; a scenario's steps, in order
    held = defaultdict(list)
    steps_of = defaultdict(list)
    for r in model['relations']:
        if r['kind'] == 'stepOf':
            steps_of[r['target']].append(els[r['source']])
        elif r['kind'] in ('satisfies', 'performs') and METHOD_DEF[tail[els[r['source']]['kind']]['specializes']] == 'use case def':
            held[r['source']].append(r)
    # a phase objective holds its success criteria (what achieving it means) as its own requirements
    criteria_of = defaultdict(list)
    for r in model['relations']:
        if r['kind'] == 'measures' and els[r['source']]['kind'] == 'SuccessCriterion':
            criteria_of[r['target']].append(els[r['source']])
    # the taxonomy's views: a functional area is a view nested in its sub-architecture's, and each
    # view exposes what is categorized by it (a sub-architecture only what none of its areas does)
    areas_of = defaultdict(list)
    view_rels = set()
    for r in model['relations']:
        if r['kind'] == 'partOf' and els[r['source']]['kind'] == 'FunctionalArea' and els[r['target']]['kind'] == 'SubArchitecture':
            areas_of[r['target']].append(els[r['source']])
            view_rels.add(id(r))
    area_of = {a['id']: sa for sa, areas in areas_of.items() for a in areas}
    exposed = defaultdict(list)
    by_area = defaultdict(set)
    for r in model['relations']:
        if r['kind'] == 'categorizedBy' and els[r['target']]['kind'] == 'FunctionalArea':
            exposed[r['target']].append(r)
            by_area[r['source']].add(area_of.get(r['target']))
            view_rels.add(id(r))
    for r in model['relations']:
        if r['kind'] == 'categorizedBy' and els[r['target']]['kind'] == 'SubArchitecture':
            if r['target'] not in by_area[r['source']]:
                exposed[r['target']].append(r)
            view_rels.add(id(r))
    # a Moon Base phase holds what happens in it: the functions it needs performed (marked when the
    # workbook declares nothing performs them), the elements active in it, its allocations
    performs_in = defaultdict(dict)   # phase -> function -> declared unallocated?
    parts_in = defaultdict(list)
    allocs_in = defaultdict(list)
    phase_rels = set()
    is_phase = lambda i: els[i]['kind'] in PHASE_KINDS
    for r in model['relations']:
        if r['kind'] == 'neededIn' and is_phase(r['target']) and els[r['source']]['kind'] == 'ArchFunction':
            performs_in[r['target']].setdefault(r['source'], False)
            phase_rels.add(id(r))
        elif r['kind'] == 'activeIn' and is_phase(r['target']):
            parts_in[r['target']].append(r)
            phase_rels.add(id(r))
        elif r['kind'] in ('allocatedTo', 'allocatedToClass') and r['attrs'].get('phase') in els and is_phase(r['attrs']['phase']):
            allocs_in[r['attrs']['phase']].append(r)
            phase_rels.add(id(r))
        elif r['kind'] == 'succeeds' and is_phase(r['source']) and is_phase(r['target']):
            phase_rels.add(id(r))
    for r in model['relations']:
        if r['kind'] == 'declaredUnallocated' and is_phase(r['target']):
            performs_in[r['target']][r['source']] = True
            phase_rels.add(id(r))
    # a phase or segment satisfies the requirements of it: its objectives, and those needed in it
    is_req = lambda i: METHOD_DEF.get(tail[els[i]['kind']]['specializes'] if els[i]['kind'] in tail else els[i]['kind']) == 'requirement def'
    satisfied_in = defaultdict(list)
    for r in model['relations']:
        if r['kind'] in ('objectiveOf', 'neededIn') and is_req(r['source']) and els[r['target']]['kind'] in ('MoonBasePhase', 'Segment'):
            satisfied_in[r['target']].append(r)
            phase_rels.add(id(r))
    in_scenario = {st['id'] for sts in steps_of.values() for st in sts} | {c['id'] for cs in criteria_of.values() for c in cs} | set(area_of)

    # each element's name is its title, unless another element in its namespace has that title (or
    # ID), or it is an ID or a library name its references could resolve to instead: then its ID
    namespace_of = {e['id']: (phase_owner(e['kind']) if e['kind'] in PHASE_KINDS else [f for f, ks in FILES.items() if e['kind'] in ks][0])
                    for e in els.values()}
    for owner, owned in list(steps_of.items()) + list(criteria_of.items()) + list(areas_of.items()):
        for x in owned:
            namespace_of[x['id']] = owner
    reserved = set(els) | set(meta['method']) | set(meta['tailoring']) | set(meta['domain']) | {n for n, _ in PHASE_KINDS.values()} | {phase_owner(k) for k in PHASE_KINDS}
    # a source discrepancy by a short title; its full statement is its doc
    for e in els.values():
        if e['kind'] == 'SourceDiscrepancy':
            e['name'] = title_of(e['text'] or e['name'])
    titled = defaultdict(list)
    for e in els.values():
        if e['name'] and e['name'] != e['id']:
            titled[(namespace_of[e['id']], e['name'])].append(e)
    for (_, title), es in titled.items():
        for e in es:
            e['decl_name'] = title if len(es) == 1 and title not in reserved else None
    name_collisions = sorted(e['id'] for es in titled.values() if len(es) > 1 or es[0]['name'] in reserved for e in es)
    inside = {id(r) for rs in held.values() for r in rs} | view_rels | phase_rels

    def tags(r):
        a = r['attrs'].get('asserted_by')
        return f' {{ @{ASSERTION_TAG[a]}; }}' if a else ';'

    def allocate(r, indent):
        return f'{indent}allocate {q(r["source"])} to {q(r["target"])}{tags(r)}'

    def members(e):
        out = []
        for r in held.get(e['id'], []):
            if r['kind'] == 'satisfies':
                out.append(f'satisfy {q(r["target"])}{tags(r)}')
            else:
                out.append(f'perform action : {q(r["target"])}{tags(r)}')
        return out

    def steps(e):
        """A scenario's steps as its actions, their order, and what each is allocated to and realizes."""
        sts = sorted(steps_of.get(e['id'], []), key=lambda st: st['attrs'].get('order', 0))
        if not sts:
            return ''
        ids = {st['id'] for st in sts}
        out = []
        for st in sts:
            # the use cases a step realizes, included in it
            includes = [f'include use case : {q(r["target"])}{tags(r)}' for r in model['relations'] if r['kind'] == 'realizes' and r['source'] == st['id']]
            body = doc(st['text'], '            ') + ''.join(f'            {a}\n' for a in body_of(st) + includes)
            out.append(f'        action {decl(st)} : {st["kind"]}' + (' {\n' + body + '        }' if body else ';'))
        for r in model['relations']:
            if r['kind'] == 'succeeds' and r['source'] in ids:
                out.append(f'        first {q(r["target"])} then {q(r["source"])};')
        for r in model['relations']:
            if r['source'] in ids and r['kind'] in ('allocatedTo', 'allocatedToClass'):
                out.append(allocate(r, '        '))
        return '\n'.join(out) + '\n'

    # a concern names the stakeholders it serves as SysML `stakeholder` members
    package_of = {k: f for f, ks in FILES.items() for k in ks}
    stakeholders_of = defaultdict(list)
    # a requirement frames the concerns that motivate it
    frames_of = defaultdict(list)
    for r in model['relations']:
        if r['kind'] == 'concernOf':
            stakeholders_of[r['source']].append(r)
            inside.add(id(r))
        elif r['kind'] in ('motivates', 'enables', 'supports'):
            # a requirement frames the concerns that motivate it, and the gaps whose closing
            # enables or supports it (which of the two, as metadata on the frame)
            frames_of[r['target']].append(r)
            inside.add(id(r))

    def phases(kind, items):
        """The phases as time slices of the one thing they are phases of: an individual (the Moon
        Base is a single base, built up over its phases), its life as its time slices, in order."""
        name, source = PHASE_KINDS[kind]
        ids = {e['id'] for e in items}
        usage = phase_owner(kind)
        out = [f'    individual part def {q(name)} {{', f'        doc /* The {name}: the one base its phases build up. Source: {source}. */', '    }',
               f'    individual part {usage} : {q(name)} {{', f'        doc /* The {name} over its phases. Source: {source}. */']
        for e in items:
            body = doc(e['text'], '            ') + ''.join(f'            {a}\n' for a in body_of(e))
            for f, declared in performs_in[e['id']].items():
                body += f'            perform action : {q(f)}' + (' { @DeclaredUnallocated; }\n' if declared else ';\n')
            for r in parts_in[e['id']]:
                body += f'            part : {q(r["source"])}{tags(r)}\n'
            for r in allocs_in[e['id']]:
                body += allocate(r, '            ') + '\n'
            body += ''.join(f'            {x}\n' for x in satisfies(e))
            out.append(f'        timeslice part {decl(e)} : {kind}' + (' {\n' + body + '        }' if body else ';'))
        for r in model['relations']:
            if r['kind'] == 'succeeds' and r['source'] in ids and r['target'] in ids:
                out.append(f'        first {q(r["target"])} then {q(r["source"])};')
        out.append('    }')
        return out

    # a sub-architecture view addresses the gaps whose primary sub-architecture it is: its viewpoint
    # frames them
    addressed = defaultdict(list)
    for r in model['relations']:
        if r['kind'] == 'primarySubArchitecture':
            addressed[r['target']].append(r)
            inside.add(id(r))

    def viewpoint(e):
        rs = addressed.get(e['id'], [])
        if not rs:
            return []
        frames = ''.join(f'\n            frame {package_of[els[r["source"]]["kind"]]}::{q(r["source"])}{tags(r)}' for r in rs)
        return [f'viewpoint :>> vp {{{frames}\n        }}']

    def exposes(e):
        return [f'expose {q(r["source"])}{tags(r)}' for r in exposed.get(e['id'], [])]

    def areas(e):
        out = []
        for a in areas_of.get(e['id'], []):
            body = doc(a['text'], '            ') + ''.join(f'            {x}\n' for x in body_of(a) + exposes(a))
            out.append(f'        view {decl(a)} : {a["kind"]}' + (' {\n' + body + '        }' if body else ';'))
        return ''.join(f'{x}\n' for x in out)

    def criteria(e):
        out = []
        for c in criteria_of.get(e['id'], []):
            body = doc(c['text'], '            ') + ''.join(f'            {a}\n' for a in body_of(c)) + ''.join(f'    {x}\n' for x in x_extra.get(c['id'], []))
            out.append(f'        requirement {decl(c)} : {c["kind"]}' + (' {\n' + body + '        }' if body else ';'))
        return ''.join(f'{x}\n' for x in out)

    def trade(e):
        if e['id'] not in TRADES:
            return []
        name, alternatives, selected, rationale = TRADES[e['id']]
        lines = [f'part {q(a)};' for a in alternatives]
        lines.append('subject :>> studyAlternatives = (' + ', '.join(q(a) for a in alternatives) + ');')
        if selected:
            lines.append(f'objective :>> tradeStudyObjective {{ subject :>> selectedAlternative = {q(selected)}; }}')
        lines.append(f'@ModelingMetadata::Rationale {{ text = {value_literal(rationale)}; }}')
        body = ''.join(f'\n            {x}' for x in lines)
        return [f'analysis {q(name)} : TradeStudies::TradeStudy {{{body}\n        }}']

    def realizes(e):
        if e['kind'] != 'DesignImplementation':
            return []
        return [f'allocate {q(t)} to {q(e["id"])};' for t in specializes[e['id']]]

    def subject_name(cls):
        words = re.findall(r'[A-Za-z0-9]+', els[cls]['name'])
        return words[0].lower() + ''.join(w if w.isupper() else w.capitalize() for w in words[1:])

    def measures(e):
        # a KPP: its subject (the element class, inferred) and its constraint on the subject's measures
        if e['id'] in KPP_MEASURES:
            attrs, constraint = KPP_MEASURES[e['id']]
            return [f'{MOP} {name} : {typ};' for name, typ in attrs] + [f'require constraint {{ {constraint} }}']
        return []

    def satisfies(e):
        return [f'satisfy {package_of[els[r["source"]]["kind"]]}::{q(r["source"])}{tags(r)}' for r in satisfied_in.get(e['id'], [])]

    def stakeholder_members(e):
        out = []
        for r in stakeholders_of.get(e['id'], []):
            sh = els[r['target']]
            tag = f' {{ @{ASSERTION_TAG[r["attrs"]["asserted_by"]]}; }}' if r['attrs'].get('asserted_by') else ';'
            out.append(f'stakeholder {decl(sh)} : {sh["kind"]} :> {package_of[sh["kind"]]}::{q(sh["id"])}{tag}')
        def frame(r):
            marks = ([REL_METADATA[r['kind']]] if r['kind'] != 'motivates' else []) + ([ASSERTION_TAG[r['attrs']['asserted_by']]] if r['attrs'].get('asserted_by') else [])
            body = ' { ' + ' '.join(f'@{m};' for m in marks) + ' }' if marks else ';'
            return f'frame {package_of[els[r["source"]]["kind"]]}::{q(r["source"])}{body}'
        return out + [frame(r) for r in frames_of.get(e['id'], [])]

    for fname, kinds in FILES.items():
        lines = [f'package {fname} {{'] + [i for i in imports if not i.endswith(f' {fname}::*;')] + ['']
        for kind in kinds:
            items = [e for e in els.values() if e['kind'] == kind and e['id'] not in in_scenario]
            if not items:
                continue
            if kind in PHASE_KINDS:
                lines += phases(kind, items) + ['']
                continue
            kw = METHOD_DEF[tail[kind]['specializes']]
            for e in items:
                # its description, unless it only repeats its name
                said = (e['text'] or '').strip()
                said = '' if said in (e['name'], f'Key Performance Parameter: {e["name"]}', f'{e["name"]}.') else said
                body = doc(said, '        ') + ''.join(f'        {a}\n' for a in body_of(e) + realizes(e) + measures(e) + trade(e) + stakeholder_members(e) + members(e) + satisfies(e) + viewpoint(e) + exposes(e)) + steps(e) + criteria(e) + areas(e) + ''.join(f'{x}\n' for x in x_extra.get(e['id'], []))
                if kw in ('use case def', 'action def'):
                    head = f'    {kw} {decl(e)} :> {kind}'
                elif kind == 'ElementClass':
                    head = f'    abstract part def {decl(e)} :> ElementClass'
                elif kind == 'DesignImplementation':
                    # a design realizes its element (the framework's realization of a concept): it is
                    # allocated it, rather than a kind of it
                    head = f'    part def {decl(e)} :> {kind}'
                elif kind in ('Element', 'ElementConfiguration'):
                    head = f'    part def {decl(e)} :> ' + ', '.join([kind] + [q(t) for t in specializes[e['id']]])
                else:
                    head = f'    {USAGE[kw]} {decl(e)} : {kind}'
                lines.append(head + (' {\n' + body + '    }' if body else ';'))
            lines.append('')
        lines.append('}')
        (out_dir / 'content' / f'{fname}.sysml').write_text('\n'.join(lines) + '\n')

    # traces: every relationship except specialization and phase-specific allocations
    lines = ['package Traces {', '    private import ModelingMetadata::*;'] + [i for i in imports if not i.endswith(' Traces::*;')] + ['']
    by_kind = defaultdict(list)
    for r in model['relations']:
        if r['kind'] == 'specializes' or (r['kind'] in ('allocatedTo', 'allocatedToClass') and r['attrs'].get('phase')):
            continue
        if r['kind'] == 'stepOf' or r['source'] in in_scenario or id(r) in inside:
            continue  # written inside the element
        by_kind[r['kind']].append(r)
    for kind, rs in by_kind.items():
        lines += [dep(r) for r in rs]
        lines.append('')
    lines.append('}')
    (out_dir / 'content' / 'Traces.sysml').write_text('\n'.join(lines) + '\n')

    for pkg in [p for p in x_packages if p in FILES or p == 'Traces']:
        path = out_dir / 'content' / f'{pkg}.sysml'
        text = path.read_text().rstrip()
        assert text.endswith('}')
        path.write_text(text[:-1].rstrip() + '\n' + '\n'.join(x_packages.pop(pkg)) + '\n}\n')
    for pkg, decls in x_packages.items():
        if pkg == 'Glossary':
            # terms and their definitions: nothing to import
            (out_dir / 'content' / f'{pkg}.sysml').write_text('\n'.join([f'package {pkg} {{'] + decls + ['}']) + '\n')
            continue
        lines = [f'package {pkg} {{', '    private import ModelingMetadata::*;'] + [i for i in imports if not i.endswith(f' {pkg}::*;')] + [''] + decls + ['}']
        (out_dir / 'content' / f'{pkg}.sysml').write_text('\n'.join(lines) + '\n')

    # phase-specific allocations are written in their phases
    (out_dir / 'content' / 'FunctionAllocations.sysml').unlink(missing_ok=True)
    return name_collisions
