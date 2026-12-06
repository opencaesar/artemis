"""Write the records read from the sources (tools/extracted/*.json) as SysML.

The script import (import_docs.py) reads the sources' tables mechanically. Much of what the ADD says is in
lists, prose tables and quantified sentences a script cannot read reliably, so those were read by careful
reading into records (see tools/extracted/README.md): each record is one thing a source states, with the
source's section and a short verbatim quote. Only links the source states are written; a record whose quote
is not in its source is rejected before it gets here.

Each record kind is an ADD kind specializing a SE Handbook concept (KINDS). Records go in content packages
by topic; a record nested in another (a thrust's bullets, a vignette's steps) is written inside it, and a
record nested in an existing element adds to that element: a success criterion's quantified parts are its
subrequirements, a phase objective frames its strategic considerations, an operational domain's viewpoint
frames its considerations.
"""
import json
import re
from collections import defaultdict
from pathlib import Path

# record kind -> (ADD kind, SE Handbook concept it specializes, content package)
KINDS = {
    'StrategicPrinciple': ('StrategicPrinciple', 'Concern', 'Strategy'),
    'KeyEnabler': ('KeyEnabler', 'Concern', 'Strategy'),
    'StrategicThrust': ('StrategicThrust', 'Concern', 'Strategy'),
    'StrategicConsideration': ('StrategicConsideration', 'Concern', 'Strategy'),
    'SiteFactor': ('SiteFactor', 'Concern', 'Strategy'),
    'ProgrammaticConsideration': ('ProgrammaticConsideration', 'Concern', 'Strategy'),
    'GuidingQuestion': ('GuidingQuestion', 'Concern', 'Strategy'),
    'TargetState': ('TargetState', 'Goal', 'Strategy'),
    'SuccessCriterionPart': ('SuccessCriterionPart', 'MissionSuccessCriterion', 'Strategy'),
    'DomainConsideration': ('DomainConsideration', 'Concern', 'OperationalVision'),
    'Vignette': ('OperationalVignette', 'Scenario', 'OperationalVision'),
    'VignetteStep': ('ScenarioStep', 'Function', 'OperationalVision'),
    'InterfaceStandard': ('InterfaceStandard', 'Interface', 'OperationalVision'),
    'Carrier': ('LogisticsCarrier', 'ProductElement', 'OperationalVision'),
    'LogisticsScenario': ('LogisticsScenario', 'Scenario', 'OperationalVision'),
    'AllocationShare': ('AllocationShare', None, 'OperationalVision'),
    'Mission': ('ArtemisMission', 'Mission', 'Campaigns'),
    'ArchitectureConsideration': ('ArchitectureConsideration', 'Concern', 'Strategy'),
    'UtilizationActivity': ('UtilizationActivity', 'Scenario', 'OperationalVision'),
    'ArchitectureReview': ('ArchitectureReview', 'TechnicalReview', 'Campaigns'),
    'MissionObjective': ('MissionObjective', 'Objective', 'Campaigns'),
    'MissionRequirement': ('MissionRequirement', 'TechnicalRequirement', 'Campaigns'),
    'SciencePriority': ('SciencePriority', 'Objective', 'Campaigns'),
    'MarsForwardArea': ('MarsForwardArea', 'Concern', 'Campaigns'),
    'DefinitionTask': ('DefinitionTask', 'Decision', 'Decisions'),
    'WhitePaper': ('WhitePaper', 'TechnicalData', 'Campaigns'),
    'ExternalStudy': ('ExternalStudy', 'TechnicalData', 'Campaigns'),
    'ServiceSnapshot': ('ServiceSnapshot', None, 'Campaigns'),
    'EnvironmentFact': ('EnvironmentFact', None, 'Environment'),
    'GlossaryTerm': ('GlossaryTerm', None, 'Glossary'),
    'QuantityDescriptor': ('QuantityDescriptor', None, 'Glossary'),
    'Note': ('Note', None, 'Notes'),
    'Discrepancy': ('SourceDiscrepancy', 'Discrepancy', 'Discrepancies'),
}
# ADD kinds new to the tailoring: kind -> (concept, description)
NEW_KINDS = {
    'StrategicPrinciple': ('Concern', 'Guiding principle of an architecture strategy.'),
    'KeyEnabler': ('Concern', 'Key architecture enabler (mass, power, volume).'),
    'StrategicThrust': ('Concern', 'Strategic thrust, or one of its emphases.'),
    'StrategicConsideration': ('Concern', 'Strategic consideration of a phase objective.'),
    'SiteFactor': ('Concern', 'Factor in surface distribution and site planning.'),
    'ProgrammaticConsideration': ('Concern', 'Programmatic consideration of the architecture.'),
    'GuidingQuestion': ('Concern', 'Question architecture definition answers.'),
    'TargetState': ('Goal', 'Stated target state of a campaign or phase.'),
    'SuccessCriterionPart': ('MissionSuccessCriterion', 'One statement of a phase objective\'s success criteria.'),
    'DomainConsideration': ('Concern', 'Consideration, feature, need or dependency an operational domain names.'),
    'OperationalVignette': ('Scenario', 'Operational vignette of a domain.'),
    'InterfaceStandard': ('Interface', 'Interface standard elements are to meet.'),
    'LogisticsCarrier': ('ProductElement', 'Logistics carrier type.'),
    'LogisticsScenario': ('Scenario', 'Logistics mission scenario and what it delivers.'),
    'ArtemisMission': ('Mission', 'Artemis mission flown or planned, or mission type.'),
    'ArchitectureConsideration': ('Concern', 'How operating at the Moon or Mars shapes the architecture.'),
    'UtilizationActivity': ('Scenario', 'Science investigation, technology demonstration or outreach the architecture serves.'),
    'ArchitectureReview': ('TechnicalReview', 'Architecture Concept Review, at which definition tasks are presented and approved.'),
    'MissionObjective': ('Objective', 'Objective of a campaign or segment.'),
    'MissionRequirement': ('TechnicalRequirement', 'Requirement a volume or decision states.'),
    'SciencePriority': ('Objective', 'Ranked science priority of an external study.'),
    'MarsForwardArea': ('Concern', 'Area where the Moon Base reduces risk for Mars.'),
    'WhitePaper': ('TechnicalData', 'Published white paper.'),
    'ExternalStudy': ('TechnicalData', 'External study or report the volumes cite.'),
}
CONCERN, REQUIREMENT = 'Concern Goal Objective', 'MissionSuccessCriterion TechnicalRequirement'
UNITS = {'t': 'SI::tonne', 'kg': 'SI::kg', 'km': 'SI::km', 'm': 'SI::m', 'kW': 'SI::kW', 'W': 'SI::W',
         'V': 'SI::V', 'h': 'SI::h', 'd': 'SI::day', 'min': 'SI::min', 'deg': "SI::'°'"}
# a source discrepancy's category, as the import's own: what kind of problem it is
CATEGORY = {'traceability': 'Traceability', 'cross reference': 'Traceability', 'consistency': 'Consistency',
            'inconsistent term': 'Consistency', 'inconsistent title': 'Consistency', 'inconsistent definition': 'Consistency',
            'arithmetic': 'Consistency', 'ordering': 'Consistency', 'classification': 'Classification', 'taxonomy': 'Classification',
            'table': 'Completeness', 'placeholder': 'Completeness', 'missing information': 'Completeness',
            'completeness': 'Completeness', 'naming': 'Naming', 'typo': 'Naming', 'duplicate': 'Duplication',
            'unexplained id': 'Traceability'}
# packages the others do not import (their names are not the model's kinds)
UNIMPORTED = ('Glossary', 'Notes', 'DocumentScope', 'Environment')
REL_TAG = {'enable': 'Enables', 'inform': 'Informs', 'measures': 'Measures', 'in': 'OccursIn', 'uses': 'Uses'}


def words(kind):
    """'StrategicThrust' as 'strategic thrust'."""
    return ''.join(' ' + c.lower() if c.isupper() else c for c in kind).strip()


# a gap record's field (Vol 00) -> the attribute of its kind that holds it; the others are described with the kind
FIELD_ATTRIBUTE = {'N-TGF-5': 'stateOfTheArt', 'N-TGF-6': 'performanceTarget', 'N-TGF-11': 'bin', 'N-TGF-12': 'priority',
                   'N-DGF-4': 'targetMeasurement', 'N-DGF-5': 'location', 'N-DGF-6': 'dataType', 'N-DGF-7': 'currentState',
                   'N-DGF-10': 'impactDrivers', 'N-DGF-11': 'impactStatement', 'N-DGF-12': 'benefitDrivers',
                   'N-DGF-13': 'benefitStatement', 'N-DGF-16': 'tier'}


def is_metric(r):
    return 'weightRank' in (r.get('attributes') or {})


def is_prioritization(r):
    return r['kind'] == 'Note' and 'prioritization' in r['name'].lower() and 'method' in r['name'].lower()


def package_doc(r):
    """A note that describes a whole package (the strategy's rationale, its heritage): that package, else None."""
    a = r.get('attributes') or {}
    if r['kind'] == 'Note' and (a.get('topic') == 'strategy' or 'heritage' in r['name'].lower()) and not r.get('links'):
        return 'Strategy'
    return None


def note_package(r):
    """Notes about the documents themselves (scope, volumes, limitations) apart from notes about the architecture."""
    return 'DocumentScope' if (r.get('attributes') or {}).get('noteType') in ('volume', 'supplement', 'limitation') else 'Notes'


def field_docs(records):
    """What each field of a gap record means: {(kind, attribute): text}, and {kind: [(field, text)]} for the fields
    no attribute holds (an ID, a title, links to objectives or phases), described with the kind itself."""
    by_attribute, of_kind = {}, {}
    for r in records:
        if r['kind'] == 'Note' and (r.get('attributes') or {}).get('noteType') == 'gap field definition':
            kind = r['attributes']['appliesTo']
            if r['id'] in FIELD_ATTRIBUTE:
                by_attribute[(kind, FIELD_ATTRIBUTE[r['id']])] = f"{r['name']} — {r.get('doc', '')}"  # the source's field name, then what it holds
            else:
                of_kind.setdefault(kind, []).append((r['name'], r.get('doc', '')))
        elif r['kind'] == 'Note' and is_metric(r):
            # "four priority metrics — gap attributes" (Vol 00): attributes of a technology gap
            metric = r['name'].split()[-1]
            by_attribute[('TechnologyGap', metric.lower())] = f"{metric} — {r.get('doc', '')}"
        elif r['kind'] == 'Note' and is_prioritization(r):
            of_kind.setdefault('TechnologyGap', []).append(('Prioritization', r.get('doc', '')))
    return by_attribute, of_kind


def note_group(r):
    """What a note is, as the name of the package it goes in."""
    a = r.get('attributes') or {}
    kinds = {'volume': 'Volumes', 'supplement': 'Supplements', 'limitation': 'Limitations'}
    if a.get('noteType') in kinds:
        return kinds[a['noteType']]
    if a.get('noteType') == 'gap field definition':
        return 'Technology gap fields' if a.get('appliesTo') == 'TechnologyGap' else 'Data gap fields'
    if a.get('activity'):
        return f'Utilization {a.get("campaign", "")} {a["activity"]}'.replace('  ', ' ')
    if a.get('topic') == 'architecture consideration':
        return 'Architecture considerations'
    if 'weightRank' in a or 'priority metric' in (r.get('doc') or '').lower():
        return 'Technology gap prioritization'
    if a.get('topic'):
        return f"{a['topic'].capitalize()} notes"
    if a.get('campaign'):
        return f'{a["campaign"]} notes'
    return 'Other notes'


def load_judged(folder: Path):
    """The links a reader judged rather than found stated: (from, relationship, to, note), for review."""
    out = []
    for f in sorted(folder.glob('*.json')):
        for r in json.loads(f.read_text())['records']:
            for l in r.get('links', []):
                if not l.get('stated'):
                    out.append((l.get('from') or r['id'], l['rel'], l['to'], l.get('note', '')))
    return out


def load(folder: Path):
    """The records, with only their stated links; a phase named in text ('Phase 3') is a link to it."""
    records = []
    for f in sorted(folder.glob('*.json')):
        for r in json.loads(f.read_text())['records']:
            r['file'] = f.stem
            # only what the sources state
            r['links'] = [l for l in r.get('links', []) if l.get('stated')]
            a = r.get('attributes') or {}
            if r['kind'] == 'Note' and a.get('topic') == 'architecture consideration':
                r['kind'] = 'ArchitectureConsideration'  # a consideration, like the programmatic ones
                del a['topic']
            elif r['kind'] == 'Note' and a.get('activity'):
                r['kind'] = 'UtilizationActivity'  # an activity the architecture serves
            phase = (r.get('attributes') or {}).get('phase')
            m = re.match(r'^Phase (\d)$', str(phase or ''))
            if m:
                del r['attributes']['phase']
                r['links'].append({'rel': 'in', 'to': f'PH-{m.group(1)}', 'stated': True})
            records.append(r)
    return records


def render(records, existing, q, s, doc, ref, first_fd):
    """SysML for the records: {package: text}, {existing id: [member lines]}, and the record ids written.

    `existing` maps an element id to its ADD kind; `ref(id)` is how to name an existing element."""
    enablers = {r['name'].lower(): r['id'] for r in records if r['kind'] == 'KeyEnabler'}
    for r in records:
        if r['kind'] == 'StrategicThrust' and not r.get('parent'):
            r['parent'] = next((i for n, i in enablers.items() if r['name'].lower().startswith(n.split()[0])), None)
    by_id = {r['id']: r for r in records}
    children = defaultdict(list)
    for r in records:
        if r.get('parent') in by_id:
            children[r['parent']].append(r)
    for v in children.values():
        v.sort(key=lambda r: r.get('order', 0))
    extra = defaultdict(list)
    packages = defaultdict(list)
    # names used twice in one namespace (a package, or the record they are nested in)
    seen_names = defaultdict(int)
    for r in records:
        scope = r.get('parent') if (r.get('parent') in by_id or r.get('parent') in existing) else KINDS[r['kind']][2]
        seen_names[(scope, r['name'].lower())] += 1
    # the first keeps its name; a later one is told apart by its kind ('Power (strategic thrust)')
    repeated, first = set(), set()
    for r in records:
        key = (r.get('parent') if (r.get('parent') in by_id or r.get('parent') in existing) else KINDS[r['kind']][2], r['name'].lower())
        if seen_names[key] > 1:
            if key in first:
                repeated.add(r['id'])
            first.add(key)
    fd = first_fd

    def name(i):
        """How to name a record (by its path when nested in another) or an existing element."""
        if i not in by_id:
            return ref(i)
        r_ = by_id[i]
        # declared inside an element the model already has: by its path there
        if r_.get('parent') in existing:
            owner = r_['parent']
            if r_['kind'] == 'DomainConsideration' and existing[owner] == 'OperationalDomain':
                return f'{ref(owner)}::vp::{q(i)}'
            if r_['kind'] == 'StrategicConsideration' and existing[owner] == 'PhaseObjective':
                return f'{ref(owner)}::{q(i)}'
            if r_['kind'] == 'SuccessCriterionPart':
                sc = f'{owner}-SC'
                return f'{ref(owner)}::{q(sc)}::{q(i)}' if sc in existing else f'{ref(owner)}::{q(i)}'
        path, at = [q(i)], by_id[i]
        while at.get('parent') in by_id and len(path) < 8:
            path.insert(0, q(at['parent']))
            at = by_id[at['parent']]
        pkg = KINDS[at['kind']][2]
        if at['kind'] == 'Note':
            path.insert(0, q(note_group(at)))  # in its group's package
            pkg = note_package(at)
        if pkg in UNIMPORTED:
            path.insert(0, pkg)  # not imported by the other packages
        return '::'.join(path)

    def value(v):
        if isinstance(v, bool):
            return 'true' if v else 'false'
        if isinstance(v, (int, float)):
            return str(v)
        if isinstance(v, list):
            return '(' + ', '.join(value(x) for x in v) + ')'
        return s(v)

    def quantity(v):
        unit = UNITS.get(v.get('unit', ''))
        return f'{v["value"]} [{unit}]' if unit else str(v['value'])

    def attrs(r, indent, requirement=False):
        out = []
        for k, v in (r.get('attributes') or {}).items():
            if isinstance(v, dict) and 'value' in v:
                note = '' if v.get('unit') in UNITS or not v.get('unit') else f' {{ doc /* in {v["unit"]} */ }}'
                if requirement and v.get('op'):
                    out.append(f'{indent}attribute {k};')
                    out.append(f'{indent}require constraint {{ {k} {"==" if v["op"] == "=" else v["op"]} {quantity(v)} }}')
                elif 'max' in v:
                    out.append(f'{indent}attribute {k}Min = {quantity(v)}{note or ";"}')
                    out.append(f'{indent}attribute {k}Max = {quantity({**v, "value": v["max"]})}{note or ";"}')
                else:
                    # a bound the source states ('more than 10 tons') said with the value, not lost
                    bound = {'>=': 'at least', '>': 'more than', '<=': 'at most', '<': 'less than'}.get(v.get('op', ''))
                    words_ = ' '.join(x for x in (bound, f'in {v["unit"]}' if v.get('unit') and v['unit'] not in UNITS else None) if x)
                    out.append(f'{indent}attribute {k} = {quantity(v)}' + (f' {{ doc /* {words_} */ }}' if words_ else ';'))
            elif v is not None:
                out.append(f'{indent}attribute {k} = {value(v)};')
        return out

    def source(r, indent):
        src = r.get('source') or {}
        parts = [f'document = {s(src.get("document", ""))};']
        if src.get('section'):
            parts.append(f'section = {s(src["section"])};')
        if src.get('quote'):
            parts.append(f'quote = {s(src["quote"])};')
        return [f'{indent}@Source {{ ' + ' '.join(parts) + ' }']

    def links(r, indent, inside):
        """Links written inside the record (`inside`), or as dependencies after it."""
        body, after = [], []
        for l in r['links']:
            to, rel = l['to'], l['rel']
            if to not in by_id and to not in existing:
                continue
            src = l.get('from') or (r.get('attributes') or {}).get('from') or r['id']
            if src != r['id']:
                # a link the source states from an element the model already has
                if src not in existing:
                    continue
                if rel == 'uses' and existing.get(src) == 'Element' and existing.get(to) == 'Element':
                    extra[src].append(f'        ref part : {name(to)};')
                elif rel in REL_TAG:
                    after.append(f'    #{REL_TAG[rel]} dependency from {name(src)} to {name(to)};')
                else:
                    after.append(f'    #About dependency from {name(src)} to {name(to)};')
                continue
            if rel == 'frame' and inside in ('requirement', 'use case'):
                body.append(f'{indent}frame {name(to)};')
            elif rel == 'subject' and inside in ('requirement', 'use case'):
                body.append(f'{indent}subject subj : {name(to)};')
            elif rel == 'perform' and inside in ('action', 'use case', 'occurrence'):
                body.append(f'{indent}perform action : {name(to)};')
            elif rel == 'uses' and existing.get(to) in ('Element', 'ElementClass', 'ElementConfiguration', 'DesignImplementation'):
                body.append(f'{indent}ref part : {name(to)};')
            elif rel == 'satisfy':
                after.append(f'    satisfy {name(to)} by {name(r["id"])};')
            elif rel == 'refine' and r['kind'] == 'SuccessCriterionPart':
                continue  # nested in the criteria it refines
            elif rel == 'refine':
                after.append(f'    #refinement dependency from {name(r["id"])} to {name(to)};')
            elif rel in REL_TAG:
                after.append(f'    #{REL_TAG[rel]} dependency from {name(r["id"])} to {name(to)};')
            else:
                after.append(f'    #About dependency from {name(r["id"])} to {name(to)};')
        return body, after

    def element(r, indent):
        """The record's declaration (with what is nested in it), and its dependencies."""
        kind, concept, _ = KINDS[r['kind']]
        head = f'<{q(r["id"])}> {q(r["name"] if r["id"] not in repeated else r["name"] + " (" + words(KINDS[r["kind"]][0]) + ")")}'
        inner = indent + '    '
        if r['kind'] == 'GlossaryTerm' or r['kind'] == 'Note':
            text = (r.get('doc') or '').replace('*/', '* /')
            # what a note is about, where the source says
            # by package: a note is in a group package of its own
            full = lambda i: name(i) if i not in by_id or name(i).split('::')[0] in UNIMPORTED + (KINDS[by_id[i]['kind']][2],) else f"{KINDS[by_id[i]['kind']][2]}::{name(i)}"
            about = [full(l['to']) for l in r['links'] if l['rel'] == 'about' and (l['to'] in by_id or l['to'] in existing)]
            _, after = links({**r, 'links': [l for l in r['links'] if l['rel'] != 'about']}, indent + '    ', 'comment')
            return [f'{indent}comment {head}' + (f' about {", ".join(about)}' if about else '') + f' /* {text} */'], after
        if r['kind'] == 'QuantityDescriptor' and r.get('parent') not in by_id:
            lits = [f'{inner}enum <{q(c["id"])}> {q(c["name"])} {{ doc /* {(c.get("doc") or "").replace("*/", "* /")} */ }}' for c in children[r['id']]]
            return [f'{indent}enum def {head} {{', doc(r.get('doc'), inner).rstrip('\n')] + lits + [f'{indent}}}'], []
        if r['kind'] == 'QuantityDescriptor':
            return [], []
        if concept in CONCERN.split():
            kw, typed = ('requirement' if concept != 'Concern' else 'concern'), f' : {kind}'
        elif concept in REQUIREMENT.split():
            kw, typed = 'requirement', f' : {kind}'
        elif r['kind'] in ('Vignette', 'LogisticsScenario', 'UtilizationActivity'):
            kw, typed = 'use case def', f' :> {kind}'
        elif r['kind'] == 'VignetteStep':
            kw, typed = 'action', ' : ScenarioStep'
        elif r['kind'] == 'InterfaceStandard':
            kw, typed = 'abstract interface def', f' :> {kind}'
        elif r['kind'] == 'Carrier':
            kw, typed = 'part def', f' :> {kind}'
        elif r['kind'] in ('WhitePaper', 'ExternalStudy'):
            kw, typed = 'item', f' : {kind}'
        elif r['kind'] in ('Mission', 'ArchitectureReview', 'DefinitionTask'):
            kw, typed = 'occurrence', f' : {kind}'
        elif r['kind'] == 'ServiceSnapshot':
            about = next((l['to'] for l in r['links'] if existing.get(l['to']) == 'Element'), None)
            kw, typed = 'part', f' : {name(about)}' if about else ''
        else:  # AllocationShare, EnvironmentFact: values
            kw, typed = 'attribute', ''
        inside = kw.replace('abstract ', '').split()[0] if kw != 'use case def' else 'use case'
        body, after = links(r, inner, inside)
        lines = [doc(r.get('doc'), inner).rstrip('\n')] + source(r, inner) + attrs(r, inner, inside == 'requirement') + body
        nested_after = []
        for c in children[r['id']]:
            ls, af = element(c, inner)
            lines += ls
            nested_after += af
        if r.get('order') is not None and 'order' not in (r.get('attributes') or {}):
            # its place in the source's list: a step's order, a priority's rank
            name_ = 'rank' if r['kind'] == 'SciencePriority' else 'order'
            lines.append(f'{inner}attribute {":>> " if inside == "action" else ""}{name_} = {r["order"]};')
        lines = [x for x in lines if x.strip()]
        return [f'{indent}{kw} {head}{typed} {{'] + lines + [f'{indent}}}'], after + nested_after

    groups = defaultdict(list)
    docs = defaultdict(list)
    written = set()
    for r in records:
        if r['id'] in existing:
            continue  # the model has it already
        parent = r.get('parent')
        if parent in by_id:
            continue  # written inside its parent
        if r['kind'] == 'Note' and ((r.get('attributes') or {}).get('noteType') == 'gap field definition' or is_metric(r) or is_prioritization(r)):
            written.add(r['id'])
            continue  # described with its kind's attribute or the kind itself (field_docs)
        if package_doc(r):
            docs[package_doc(r)].append((r.get('doc') or '').replace('*/', '* /'))
            written.add(r['id'])
            continue
        abouts = [l['to'] for l in r['links'] if l['rel'] == 'about']
        if r['kind'] == 'Note' and len(abouts) == 1 and abouts[0] in existing and len(r['links']) == 1:
            # a statement about one element is part of its description, with where it is stated
            src = r.get('source') or {}
            where = ', '.join(x for x in (src.get('document', '').replace('ADD ', ''), src.get('section', '').split(' > ')[-1]) if x)
            text = (r.get('doc') or '').replace('*/', '* /')
            # not a second time when another reader said the same of it
            words_ = set(re.findall(r'\w+', text.lower()))
            said = [set(re.findall(r'\w+', x.lower())) for x in extra[abouts[0]]]
            if not any(len(words_ & w) > 0.6 * min(len(words_), len(w)) for w in said if w):
                extra[abouts[0]].append(f'        doc /* {text} */')
            written.add(r['id'])
            continue
        if r['kind'] == 'Discrepancy':
            fd += 1
            fid = f'FD-{fd:03d}'
            lines = [doc(r.get('doc') or r['name'], '        ').rstrip('\n')] + source(r, '        ')
            cat = CATEGORY.get(str((r.get('attributes') or {}).get('category', '')).lower().replace('-', ' '), 'Consistency')
            if cat:
                lines.append(f'        attribute :>> category = {s(cat)};')
            packages['Discrepancies'].append(f'    occurrence <{q(fid)}> {q(r["name"])} : SourceDiscrepancy {{\n' + '\n'.join(lines) + '\n    }')
            written.add(r['id'])
            continue
        decl, after = element(r, '    ')
        pkg = KINDS[r['kind']][2]
        if r['kind'] == 'Note':
            # notes grouped by what they are (a package each): volumes, limitations, utilization...
            groups[(note_package(r), note_group(r))] += [f'    {x}' for x in decl]
            packages['Traces'] += after
            written.add(r['id'])
            continue
        if parent in existing:
            target = existing[parent]
            if r['kind'] == 'SuccessCriterionPart':
                # a phase objective's success criteria: their parts are the criteria's subrequirements
                extra[f'{parent}-SC' if existing.get(f'{parent}-SC') else parent] += element(r, '        ')[0]
                packages[pkg] += after
                written.add(r['id'])
                continue
            if r['kind'] == 'StrategicConsideration' and target == 'PhaseObjective':
                # the objective frames it: declared where it is framed
                first, *rest = element(r, '        ')[0]
                extra[parent] += [first.replace('concern ', 'frame concern ', 1)] + rest
                packages['Traces'] += after
                written.add(r['id'])
                continue
            if r['kind'] == 'DomainConsideration' and target == 'OperationalDomain':
                first, *rest = element(r, '            ')[0]
                extra[(parent, 'vp')] += [first.replace('concern ', 'frame concern ', 1)] + rest
                packages['Traces'] += after
                written.add(r['id'])
                continue
        packages[pkg] += decl + after
        written.add(r['id'])
    for (pkg_, g), decls in groups.items():
        packages[pkg_] += [f'    package {q(g)} {{'] + decls + ['    }']
    for pkg_, texts in docs.items():
        packages[pkg_].insert(0, '    doc /* ' + '\n\n'.join(texts) + ' */')
    # an operational domain's viewpoint frames its considerations
    for key in [k for k in extra if isinstance(k, tuple)]:
        frames = ''.join(f'\n{x}' for x in extra.pop(key))
        extra[key[0]].append(f'        viewpoint :>> vp {{{frames}\n        }}')
    return packages, extra, written, fd
