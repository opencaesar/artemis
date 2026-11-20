"""Write the layered model (as built by build_model.py) to SysML v2 textual notation.

The SysML is the model of record: the dashboard and notebooks read it back with SPARQL (through Sysmantic),
so everything they show is encoded here.

Encoding:
- method / tailoring / domain layers are library packages of definitions;
- content elements are usages or definitions typed by (or specializing) tailoring kinds; each carries
  `title` and `source` attributes and its narrative as `doc`;
- relationships are dependencies tagged with a relationship metadata kind from the method library,
  e.g. `#Satisfies dependency from 'UC-T-105 L' to 'LPS-01 LM';`. Links that are a modeling judgment
  carry a second tag, `#ModelerAsserted` or `#Inferred`;
- phase-specific allocations live in one package per Moon Base phase, `'Allocations PH-1'` etc.
"""
from collections import defaultdict
from pathlib import Path

REL_METADATA = {
    'refines': 'Refines', 'satisfies': 'Satisfies', 'performs': 'Performs', 'allocatedTo': 'AllocatedTo',
    'allocatedToClass': 'AllocatedTo', 'categorizedBy': 'CategorizedBy', 'neededIn': 'NeededIn', 'activeIn': 'ActiveIn',
    'measures': 'Measures', 'concernOf': 'ConcernOf', 'motivates': 'Motivates', 'partOf': 'PartOf', 'succeeds': 'Succeeds',
    'enables': 'Enables', 'supports': 'Supports', 'primarySubArchitecture': 'PrimarySubArchitecture',
    'addresses': 'Addresses', 'objectiveOf': 'ObjectiveOf', 'stepOf': 'StepOf', 'realizes': 'Realizes',
    'informs': 'Informs', 'declaredUnallocated': 'DeclaredUnallocated',
}
ASSERTION_TAG = {'modeler': 'ModelerAsserted', 'inferred from gap ID': 'Inferred'}

# method kind -> SysML v2 definition keyword
METHOD_DEF = {
    'Need': 'requirement def', 'Goal': 'requirement def', 'Objective': 'requirement def',
    'MissionSuccessCriterion': 'requirement def', 'TechnicalRequirement': 'requirement def',
    'KPP': 'requirement def', 'MOP': 'requirement def', 'TPM': 'requirement def', 'TechnologyNeed': 'requirement def',
    'Stakeholder': 'part def', 'Concern': 'concern def', 'Risk': 'concern def', 'Scenario': 'use case def',
    'MissionPhase': 'occurrence def', 'Function': 'action def', 'LogicalElement': 'part def', 'View': 'view def',
    'Interface': 'interface def', 'ProductElement': 'part def', 'DesignAlternative': 'part def',
    'Decision': 'occurrence def', 'TradeStudy': 'analysis def', 'Baseline': 'occurrence def',
    'Discrepancy': 'occurrence def',
}
USAGE = {'requirement def': 'requirement', 'concern def': 'concern', 'part def': 'part', 'occurrence def': 'occurrence',
         'view def': 'view'}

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
    'Element': [('volumes', STR, '[0..*]', 'volumes')],
    'TechnologyGap': [('priority', INT, '[0..1]', 'priority'), ('bin', INT, '[0..1]', 'bin'),
                      ('priorityLists', STR, '[0..*]', 'priority_lists'),
                      ('stateOfTheArt', STR, '[0..1]', None), ('performanceTarget', STR, '[0..1]', None),
                      ('trl', INT, '[0..1]', None)],
    'DataGap': [('tier', INT, '[0..1]', 'tier'), ('destinations', STR, '[0..*]', 'destinations'),
                ('location', STR, '[0..*]', 'location'), ('dataType', STR, '[0..*]', 'data_type'),
                ('targetMeasurement', STR, '[0..1]', 'target'), ('currentState', STR, '[0..1]', 'current_state'),
                ('impactStatement', STR, '[0..1]', 'impact_statement'), ('benefitStatement', STR, '[0..1]', 'benefit_statement'),
                ('impactDrivers', STR, '[0..*]', 'impact_drivers'), ('benefitDrivers', STR, '[0..*]', 'benefit_drivers')],
    'DesignImplementation': [('vendor', STR, '[0..1]', 'vendor')],
    'DefinitionTask': [('decided', STR, '[0..1]', 'decided'), ('review', STR, '[0..1]', 'review')],
    'SourceDiscrepancy': [('category', STR, '[0..1]', 'category')],
}


def q(name):
    return "'" + str(name).replace('\\', '\\\\').replace("'", "\\'") + "'"


def s(v):
    return '"' + str(v).replace('\\', '\\\\').replace('"', '\\"').replace('\r', ' ').replace('\n', ' ') + '"'


def doc(text, indent):
    text = (text or '').replace('*/', '* /').strip()
    return f'{indent}doc /* {text} */\n' if text else ''


def value_literal(v):
    if isinstance(v, bool):
        return 'true' if v else 'false'
    if isinstance(v, int):
        return str(v)
    return s(v)


def write_sysml(model, out_dir: Path):
    out_dir = Path(out_dir)
    for sub in ('method', 'tailoring', 'domain', 'content'):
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
            for a in ('title', 'source', 'rationale', 'owner'):
                lines.append(f'        attribute {a} : String[0..1];')
            lines.append('    }')
        lines.append('')
    lines += ['    // --- Annotations ---',
              '    metadata def SEProcess { attribute process : String; attribute section : String; }',
              '    metadata def ModelerAsserted { doc /* A link asserted by the modeler, not stated in the sources. */ }',
              '    metadata def Inferred { doc /* A link inferred from identifiers, not published in the sources. */ }',
              '', '    // --- Relationship kinds (applied as metadata on dependencies) ---']
    for m in sorted(set(REL_METADATA.values())):
        lines.append(f'    metadata def {m};')
    lines.append('}')
    (out_dir / 'method' / 'SEMethod.sysml').write_text('\n'.join(lines) + '\n')

    # --- tailoring library -------------------------------------------------------------
    lines = ['library package ADDTailoring {',
             '    doc /* ADD-specific kinds, each specializing a SE Handbook concept. */',
             '    private import SEMethod::*;', '']
    for k, v in meta['tailoring'].items():
        kw = METHOD_DEF[v['specializes']]
        lines.append(f'    {kw} {k} :> {v["specializes"]} {{')
        lines.append(f'        doc /* {v["description"]} Source: {v["source"]}. */')
        for name, typ, mult, _ in TAILORING_ATTRS.get(k, []):
            lines.append(f'        attribute {name} : {typ}{mult};')
        lines.append('    }')
    lines.append('}')
    (out_dir / 'tailoring' / 'ADDTailoring.sysml').write_text('\n'.join(lines) + '\n')

    # --- domain library ----------------------------------------------------------------
    lines = ['library package SpaceDomain {', '    doc /* Space exploration domain vocabulary. */']
    for k, vals in meta['domain'].items():
        lines.append(f'    enum def {k} {{ ' + ' '.join(f'{v};' for v in vals) + ' }')
    lines.append('}')
    (out_dir / 'domain' / 'SpaceDomain.sysml').write_text('\n'.join(lines) + '\n')

    # --- content -----------------------------------------------------------------------
    els = {e['id']: e for e in model['elements']}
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
    }
    content_pkgs = list(FILES) + ['Traces', 'FunctionAllocations']
    imports = ['    private import SEMethod::*;', '    private import ADDTailoring::*;'] + \
              [f'    private import {p}::*;' for p in content_pkgs]

    def body_of(e):
        out = []
        if e['name'] and e['name'] != e['id']:
            out.append(f'attribute :>> title = {s(e["name"])};')
        if e['source']:
            out.append(f'attribute :>> source = {s(e["source"])};')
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

    for fname, kinds in FILES.items():
        lines = [f'package {fname} {{'] + [i for i in imports if not i.endswith(f' {fname}::*;')] + ['']
        for kind in kinds:
            items = [e for e in els.values() if e['kind'] == kind]
            if not items:
                continue
            lines.append(f'    // {kind} ({len(items)})')
            kw = METHOD_DEF[tail[kind]['specializes']]
            for e in items:
                body = doc(e['text'], '        ') + ''.join(f'        {a}\n' for a in body_of(e))
                if kw in ('use case def', 'action def'):
                    head = f'    {kw} {q(e["id"])} :> {kind}'
                elif kind == 'ElementClass':
                    head = f'    abstract part def {q(e["id"])} :> ElementClass'
                elif kind in ('Element', 'ElementConfiguration', 'DesignImplementation'):
                    head = f'    part def {q(e["id"])} :> ' + ', '.join([kind] + [q(t) for t in specializes[e['id']]])
                else:
                    head = f'    {USAGE[kw]} {q(e["id"])} : {kind}'
                lines.append(head + (' {\n' + body + '    }' if body else ';'))
            lines.append('')
        lines.append('}')
        (out_dir / 'content' / f'{fname}.sysml').write_text('\n'.join(lines) + '\n')

    def dep(r, indent='    '):
        tags = f'#{REL_METADATA[r["kind"]]}'
        if r['attrs'].get('asserted_by'):
            tags += f' #{ASSERTION_TAG[r["attrs"]["asserted_by"]]}'
        return f'{indent}{tags} dependency from {q(r["source"])} to {q(r["target"])};'

    # traces: every relationship except specialization and phase-specific allocations
    lines = ['package Traces {'] + [i for i in imports if not i.endswith(' Traces::*;')] + ['']
    by_kind = defaultdict(list)
    for r in model['relations']:
        if r['kind'] == 'specializes' or (r['kind'] in ('allocatedTo', 'allocatedToClass') and r['attrs'].get('phase')):
            continue
        by_kind[r['kind']].append(r)
    for kind, rs in by_kind.items():
        lines.append(f'    // {kind} ({len(rs)})')
        lines += [dep(r) for r in rs]
        lines.append('')
    lines.append('}')
    (out_dir / 'content' / 'Traces.sysml').write_text('\n'.join(lines) + '\n')

    # phase-specific allocations, one package per Moon Base phase
    lines = ['package FunctionAllocations {'] + [i for i in imports if not i.endswith(' FunctionAllocations::*;')] + ['']
    per_phase = defaultdict(list)
    for r in model['relations']:
        if r['kind'] in ('allocatedTo', 'allocatedToClass') and r['attrs'].get('phase'):
            per_phase[r['attrs']['phase']].append(r)
    for ph in sorted(per_phase):
        lines.append(f'    package {q("Allocations " + ph)} {{')
        lines.append(f'        doc /* Function allocations in Moon Base phase {ph}. */')
        lines += [dep(r, '        ') for r in per_phase[ph]]
        lines.append('    }')
    lines.append('}')
    (out_dir / 'content' / 'FunctionAllocations.sysml').write_text('\n'.join(lines) + '\n')
