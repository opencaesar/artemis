"""Import the ADD volumes and workbooks (docs/) into the layered SysML v2 model (model).

This is the one-time documents -> SysML step. The SysML model is now the maintained source and is changed only
with Sysmantic's `update` tool; rerunning this import overwrites those changes, so it requires --overwrite.

Layers (see README):
  method     - NASA SE Handbook (SP-2016-6105 Rev2) concepts
  tailoring  - ADD-specific kinds, each specializing a method concept
  domain     - space-exploration domain vocabulary
  content    - the ADD content, typed by tailoring kinds

Output: model/**.sysml in SysML v2 textual notation.
Usage: .venv/bin/python tools/import_docs.py --overwrite
"""
import re
import sys
from collections import defaultdict
from pathlib import Path

import openpyxl

sys.path.insert(0, str(Path(__file__).parent))
from docx_reader import read_blocks, sections  # noqa: E402
from sysml_writer import write_sysml  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
if '--overwrite' not in sys.argv:
    sys.exit('import_docs.py regenerates model from docs/ and discards changes made with Sysmantic update; rerun with --overwrite')
DOCS = ROOT / 'docs'
VOL = {
    '00': DOCS / 'ADD Volume 00 - Foundations.docx',
    '01': DOCS / 'ADD Volume 01 - Artemis.docx',
    '02': DOCS / 'ADD Volume 02 - Moon Base.docx',
    '03': DOCS / 'ADD Volume 03 - Mars.docx',
}
DECOMP = DOCS / '2026 Lunar Objective Decomposition - For Review.xlsx'
DATAGAPS = DOCS / '2026 Architecture-Drive Data Gaps CLEAN - For Review.xlsx'

# ---------------------------------------------------------------------------
# Method layer: NASA SE Handbook concepts (kind -> (SEHB section, SE engine process, description))
# ---------------------------------------------------------------------------
METHOD = {
    'Need':                 ('4.1.1.2.3', 'Stakeholder Expectations Definition', 'Single statement of the problem the system is to solve.'),
    'Goal':                 ('4.1.1.2.3', 'Stakeholder Expectations Definition', 'Elaboration of the need; a set of expectations for the system.'),
    'Objective':            ('4.1.1.2.3', 'Stakeholder Expectations Definition', 'Specific target level of outputs; relates to a goal; not a requirement.'),
    'Stakeholder':          ('4.1.1.2.1', 'Stakeholder Expectations Definition', 'Group or individual affected by or with a stake in the product.'),
    'Concern':              ('4.1.1.2.2', 'Stakeholder Expectations Definition', 'Stakeholder expectation, constraint, or guiding principle.'),
    'MissionSuccessCriterion': ('4.1.1.2.6', 'Stakeholder Expectations Definition', 'What the mission must accomplish to be successful (MOE).'),
    'Scenario':             ('4.1.1.2.4', 'Stakeholder Expectations Definition', 'Use case / Design Reference Mission / ConOps operational scenario.'),
    'MissionPhase':         ('4.1.1.2.4', 'Stakeholder Expectations Definition', 'Major phase of operations described in the ConOps.'),
    'TechnicalRequirement': ('4.2',       'Technical Requirements Definition',   'Binding "shall" statement derived from expectations.'),
    'KPP':                  ('Glossary',  'Technical Requirements Definition',   'Key Performance Parameter: capability critical to mission success.'),
    'Function':             ('4.3.1.2.2', 'Logical Decomposition',               'Action the system performs; has inputs, outputs, and failure modes.'),
    'LogicalElement':       ('4.3.1.2.1', 'Logical Decomposition',               'Functional element of the system architecture.'),
    'View':                 ('4.3.1.2.1', 'Logical Decomposition',               'Cross-cutting perspective on the architecture.'),
    'Interface':            ('6.3',       'Interface Management',                'Functional or physical interface between elements.'),
    'ProductElement':       ('4.4',       'Design Solution Definition',          'Element of the product breakdown structure.'),
    'DesignAlternative':    ('4.4.1.2',   'Design Solution Definition',          'Alternative design concept for a product element.'),
    'TechnologyNeed':       ('App. G',    'Technical Assessment',                'Capability needing technology beyond the state of the art (TRL/AD2).'),
    'Risk':                 ('6.4',       'Technical Risk Management',           'Potential shortfall in achieving objectives.'),
    'Decision':             ('6.8',       'Decision Analysis',                   'Recorded decision with alternatives, criteria, and rationale.'),
    'Baseline':             ('6.5',       'Configuration Management',            'Agreed-to set placed under change control.'),
    'Discrepancy':          ('5.3 / 6.7', 'Technical Assessment',                'Recorded discrepancy, reported for follow-up action and closure.'),
    'Mission':              ('Glossary',  'Stakeholder Expectations Definition', 'A major activity required to accomplish an Agency goal or to pursue an opportunity directly related to one.'),
    'TechnicalReview':      ('6.7',       'Technical Assessment',                'Life-cycle or technical review assessing the technical effort against its success criteria.'),
    'TechnicalData':        ('6.6',       'Technical Data Management',           'Technical data and documents the architecture draws on.'),
}

# Tailoring layer: ADD kind -> (method kind, ADD source, description)
TAILORING = {
    'ExplorationNeed':       ('Need', 'Vol 00 Introduction', 'Top-level need of the human exploration architecture.'),
    'ValuePillar':           ('Concern', 'Vol 00 Three Pillars', 'Pillar of the exploration value proposition.'),
    'RecurringTenet':        ('Concern', 'Vol 00 Recurring Tenets', 'Cross-cutting tenet guiding how objectives are pursued.'),
    'ArchStakeholder':       ('Stakeholder', 'Vol 00 Executive Summary / Purpose', 'Party engaging with the architecture.'),
    'ObjectiveGoal':         ('Goal', 'Vol 00 Human Exploration Objectives', 'Goal grouping exploration objectives (e.g. LPS).'),
    'ExplorationObjective':  ('Objective', 'Vol 00 Human Exploration Objectives', 'Agency human exploration objective.'),
    'PhaseObjective':        ('Objective', 'Vol 02 Phase Objectives', 'Moon Base phase objective.'),
    'SuccessCriterion':      ('MissionSuccessCriterion', 'Vol 02 Phase Objectives', 'Success criteria of a phase objective.'),
    'UseCase':               ('Scenario', 'Decomposition workbook', 'Operation executed to produce characteristics/needs.'),
    'OperationalScenario':   ('Scenario', 'Vol 01 Operational Vision', 'Time-sequenced ConOps scenario.'),
    'ScenarioStep':          ('Function', 'Vol 01 Operational Vision', 'Step of an operational scenario.'),
    'ArchFunction':          ('Function', 'Decomposition workbook', 'Action the architecture performs to complete use cases.'),
    'SubArchitecture':       ('View', 'Vol 00 Sub-Architectures', 'Tightly coupled group of elements, functions, capabilities.'),
    'FunctionalArea':        ('View', 'Decomposition workbook Key', 'Functional area within a sub-architecture.'),
    'Segment':               ('MissionPhase', 'Vol 00 Segments', 'Portion of the architecture of increasing complexity.'),
    'MoonBasePhase':         ('MissionPhase', 'Vol 02 Moon Base Phases', 'Moon Base implementation phase.'),
    'ElementClass':          ('LogicalElement', 'Vol 00 Element Classes', 'Group of elements sharing common functional capabilities.'),
    'Element':               ('ProductElement', 'Vols 01-03 Elements and Assets', 'Exploration system enabling a high-level functional allocation.'),
    'ElementConfiguration':  ('ProductElement', 'Decomposition workbook allocation sheets', 'Phase-specific configuration of an element.'),
    'DesignImplementation':  ('DesignAlternative', 'Vols 01-02 Design Implementations', 'Vendor/partner design concept for an element.'),
    'DomainKPP':             ('KPP', 'Vol 02 Operational Vision', 'Key performance parameter of an operational domain.'),
    'OperationalDomain':     ('View', 'Vol 02 Operational Domains', 'Integrated operational capability area of the Moon Base.'),
    'TechnologyGap':         ('TechnologyNeed', 'Vol 00 Technology Gaps', 'Capability exceeding current state of the art.'),
    'DataGap':               ('Risk', 'Data gaps workbook', 'Lack of information affecting achievement of objectives.'),
    'DefinitionTask':        ('Decision', 'Vol 03 Definition Task Outcomes', 'Architecture definition task outcome.'),
    'SourceDiscrepancy':     ('Discrepancy', 'Model build', 'Discrepancy found in the source documents while building the model.'),
    'ModelingJudgment':      ('Decision', 'Model build', 'A link suggested by judgment, not stated in the sources: recorded for review, not part of the architecture.'),
}

# ADD kinds of what was read from the sources' lists and prose (tools/extracted)
from extracted_writer import NEW_KINDS, load as load_extracted  # noqa: E402
for k, (concept, description) in NEW_KINDS.items():
    TAILORING[k] = (concept, 'Read from the volumes', description)

# Domain layer vocabulary
DOMAIN = {}  # destinations are the volumes' words (Moon, Mars), kept as text

elements = {}
relations = []
issues = []  # data-quality findings recorded during the build


def add(id_, kind, name, text='', source='', **attrs):
    if id_ in elements:
        return elements[id_]
    elements[id_] = {'id': id_, 'kind': kind, 'name': name, 'text': text, 'source': source, 'attrs': attrs}
    return elements[id_]


def rel(kind, s, t, **attrs):
    relations.append({'kind': kind, 'source': s, 'target': t, 'attrs': attrs})


def norm_obj(s):
    """'LPS-1LM' / 'LPS-01 LM' -> 'LPS-01 LM'."""
    m = re.match(r'\s*([A-Z]+)-0*(\d+)\s*([LM]+)\s*$', s)
    return f'{m.group(1)}-{int(m.group(2)):02d} {m.group(3)}' if m else None


def resolve_obj(tok, where):
    """Resolve an objective reference; tolerate a wrong destination suffix but record it."""
    oid = norm_obj(tok)
    if not oid:
        return None
    if oid in elements:
        return oid
    base = oid.split()[0]
    match = [e for e in elements if elements[e]['kind'] == 'ExplorationObjective' and e.split()[0] == base]
    if match:
        issues.append(('Consistency', f'{where} cites {tok.strip()} but Vol 00 defines {match[0]}'))
        return match[0]
    issues.append(('Traceability', f'{where} cites objective {tok.strip()} not defined in Vol 00'))
    return None


def multi(v):
    """Split a multi-valued workbook cell (one value per line, or comma/semicolon separated)."""
    out = []
    for part in re.split(r'[\n,;/]+', str(v or '')):
        part = ' '.join(w.capitalize() if w.islower() and (i == 0 or w not in ('and', 'or', 'of', 'the', 'to', 'in')) else w
                        for i, w in enumerate(part.split()))
        if part and part not in out:
            out.append(part)
    return out


def destinations(suffix):
    return [d for c, d in (('L', 'Moon'), ('M', 'Mars')) if c in suffix]


# ---------------------------------------------------------------------------
# Volume 00 - Foundations
# ---------------------------------------------------------------------------
v00 = sections(read_blocks(VOL['00']))

add('NEED', 'ExplorationNeed', 'Human exploration of the Moon, Mars, and beyond',
    "NASA's human exploration architecture is the agency's roadmap for achieving national space policy and "
    "comprises crewed exploration of and enabling development efforts for deep space destinations like the Moon, Mars, and beyond.",
    'Vol 00 Introduction')

for pid, name, text in [
    ('PILLAR-SCI', 'Science', 'Value of human exploration rooted in science.'),
    ('PILLAR-ECON', 'Economic Potential', 'Value of human exploration rooted in economic potential.'),
    ('PILLAR-INSP', 'Inspiration', 'Value of human exploration rooted in inspiration.'),
]:
    add(pid, 'ValuePillar', name, text, 'Vol 00 Three Pillars of Exploration')
    rel('motivates', pid, 'NEED')

STAKEHOLDERS = [
    ('SH-HSMD', 'Human Spaceflight Mission Directorate', 'Develops the human exploration architecture.', 'Vol 00 Scope'),
    ('SH-NASA', 'NASA mission directorates, centers, and technical authorities', 'Contribute inputs to the architecture.', 'Vol 00 Purpose'),
    ('SH-PROG', 'Implementing programs and projects', 'NASA programs/projects implementing elements.', 'Vol 00 Executive Summary'),
    ('SH-IND', 'Commercial industry', 'Commercial partners and providers.', 'Vol 00 Executive Summary'),
    ('SH-INTL', 'International partners', 'International space agencies and partners.', 'Vol 00 Executive Summary'),
    ('SH-USG', 'Other U.S. government organizations', 'Interagency stakeholders.', 'Vol 00 Executive Summary'),
    ('SH-ACAD', 'Academia', 'Academic contributors and investigators.', 'Vol 00 Purpose'),
    ('SH-CREW', 'Crew', 'Astronauts executing missions.', 'Vol 00 Recurring Tenets (RT-3, RT-4)'),
]
for sid, name, text, src in STAKEHOLDERS:
    add(sid, 'ArchStakeholder', name, text, src)

# Tenet -> stakeholder concern links are a modeling judgment, flagged as such.
TENET_STAKEHOLDER = {'RT-1': ['SH-INTL'], 'RT-2': ['SH-IND'], 'RT-3': ['SH-CREW'], 'RT-4': ['SH-CREW', 'SH-ACAD'],
                     'RT-5': ['SH-PROG'], 'RT-6': ['SH-USG', 'SH-INTL'], 'RT-7': ['SH-PROG', 'SH-INTL', 'SH-IND'],
                     'RT-8': ['SH-PROG'], 'RT-9': ['SH-IND', 'SH-USG']}

goal_category = {}
for path, b in v00:
    if b[0] != 'table':
        continue
    if path[1] == 'Human Exploration Objectives':
        category = path[2]  # e.g. 'Science Objectives'
        pending_goal = None
        for row in b[1]:
            if len(row) >= 3 and not row[0].strip() and row[1].strip():
                pending_goal = (row[1].strip(), row[2].strip())
                continue
            oid = norm_obj(row[0]) if row else None
            if oid:
                gid = oid.split('-')[0]
                if pending_goal:
                    gname = re.sub(r'\s*\([A-Z]+\)\s*$', '', pending_goal[0])
                    abbr = re.search(r'\(([A-Z]+)\)', pending_goal[0])
                    if abbr and abbr.group(1) != gid:
                        issues.append(('Naming', f'Goal "{gname}" abbreviated ({abbr.group(1)}) but its objectives use {gid}-'))
                    add(gid, 'ObjectiveGoal', gname, pending_goal[1], 'Vol 00 Human Exploration Objectives',
                        category=category.replace(' Objectives', ''))
                    rel('refines', gid, 'NEED')
                    pending_goal = None
                add(oid, 'ExplorationObjective', oid, row[1].strip(), 'Vol 00 Human Exploration Objectives',
                    destinations=destinations(oid.split()[1]), goal=gid)
                rel('refines', oid, gid)
    elif path[1] == 'Recurring Tenets':
        for row in b[1]:
            m = re.match(r'(RT-\d+):\s*(.+)', ' '.join((row[1] if len(row) > 1 else '').split()))  # titles wrap ('Maintainability / And Reuse')
            if m:
                add(m.group(1), 'RecurringTenet', m.group(2).strip(), row[2].strip(), 'Vol 00 Recurring Tenets')
                for sid in TENET_STAKEHOLDER.get(m.group(1), []):
                    rel('concernOf', m.group(1), sid, asserted_by='modeler')

# Sub-architectures (table + descriptions)
SUBARCH_HEADINGS = {}
for path, b in v00:
    if b[0] == 'table' and path[1] == 'Sub-Architectures' and path[2] is None:
        for row in b[1][1:]:
            if len(row) >= 3 and row[2].strip():
                add('SA-' + row[2].strip(), 'SubArchitecture', row[1].strip(), '', 'Vol 00 Sub-Architectures',
                    letter=row[2].strip())
SA_BY_PREFIX = {'Autonomous': 'A', 'C&PNT': 'C', 'Data': 'D', 'Habitation': 'H', 'Human': 'X', 'Infrastructure': 'G',
                'In-situ': 'I', 'Logistics': 'L', 'Mobility': 'M', 'Power': 'P', 'Transportation': 'T', 'Utilization': 'U'}
desc = defaultdict(list)
for path, b in v00:
    if b[0] == 'p' and b[1] == 0 and path[1] in ('Sub-Architectures', 'Segments', 'Element Classes') and path[2]:
        desc[(path[1], path[2])].append(b[3])
for (sec, head), paras in desc.items():
    if sec == 'Sub-Architectures':
        letter = SA_BY_PREFIX.get(head.split()[0])
        if letter and 'SA-' + letter in elements:
            elements['SA-' + letter]['text'] = ' '.join(paras)

# Functional areas from the workbook Key sheet
wb = openpyxl.load_workbook(DECOMP, data_only=True, read_only=False)
key = wb['Key']
for r in range(17, 80):
    letter = key.cell(r, 9).value
    if letter:
        cur_letter = letter.strip()
    num, name = key.cell(r, 10).value, key.cell(r, 11).value
    if num and name:
        fa = f'FA-{cur_letter}-{int(num)}'
        add(fa, 'FunctionalArea', name.strip(), '', 'Decomposition workbook Key', subarch=cur_letter, number=int(num))
        rel('partOf', fa, 'SA-' + cur_letter)

# Segments
SEGMENTS = ['Human Lunar Return', 'Foundational Exploration', 'Sustained Lunar Evolution', 'Humans to Mars']
for i, s in enumerate(SEGMENTS, 1):
    add(f'SEG-{i}', 'Segment', s, ' '.join(desc.get(('Segments', s), [])), 'Vol 00 Segments', order=i)
    if i > 1:
        rel('succeeds', f'SEG-{i}', f'SEG-{i-1}')

# Moon Base phases
PHASES = [('PH-1', 'Phase 1: Access and Awareness'), ('PH-2', 'Phase 2: Enabling Infrastructure'),
          ('PH-3', 'Phase 3: Living and Working'), ('PH-B', 'Beyond Phase 3')]
for i, (pid, name) in enumerate(PHASES, 1):
    add(pid, 'MoonBasePhase', name, '', 'Vol 02 Moon Base Phases', order=i)
    if i > 1:
        rel('succeeds', pid, PHASES[i - 2][0])
PHASE_COL = {'One': 'PH-1', 'Two': 'PH-2', 'Three': 'PH-3', 'Beyond Phase 3': 'PH-B'}

# Element classes
ELEMENT_CLASSES = {
    'EC-CT': 'Cargo Transport', 'EC-CPNT': 'Communications and Positioning, Navigation, and Timing',
    'EC-CM': 'Crewed Mobility', 'EC-CRT': 'Crewed Transport', 'EC-EGS': 'Earth Ground Services',
    'EC-EVA': 'Extravehicular Activities', 'EC-HAB': 'Habitation', 'EC-LOG': 'Logistics', 'EC-PWR': 'Power',
    'EC-UM': 'Uncrewed Mobility', 'EC-UTL': 'Utilization',
}
for eid, name in ELEMENT_CLASSES.items():
    head = name if name != 'Logistics' else 'Logistics'
    text = ' '.join(desc.get(('Element Classes', head), []) or desc.get(('Element Classes', head + ' '), []))
    add(eid, 'ElementClass', name, text, 'Vol 00 Element Classes')

# Technology gaps (Vol 00 prioritized list)
# Gap IDs: first two digits = most relevant sub-architecture. The digit->letter mapping is not
# published; it is inferred from gap titles and flagged as such.
TG_SUBARCH = {'01': 'C', '02': 'D', '03': 'H', '04': 'X', '05': 'G', '06': 'I', '07': 'L', '08': 'M',
              '09': 'P', '10': 'A', '11': 'T', '12': 'U'}
for path, b in v00:
    if b[0] == 'table' and path[2] == 'Technology Gaps' and path[3] == 'Gap List':
        current_bin = None
        for row in b[1][1:]:
            if row[3].strip():
                current_bin = int(row[3])
            add(row[0].strip(), 'TechnologyGap', row[1].strip(), '', 'Vol 00 Technology Gaps',
                priority=int(row[2]), bin=current_bin)
            sa = TG_SUBARCH[row[0][3:5]]
            rel('primarySubArchitecture', row[0].strip(), 'SA-' + sa)  # Vol 00: an ID's first two digits are its sub-architecture

# ---------------------------------------------------------------------------
# Decomposition workbook
# ---------------------------------------------------------------------------
def fid_area(fid):
    m = re.match(r'(?:FN|UC)-([A-Z])-(\d)\d\d', fid)
    return f'FA-{m.group(1)}-{int(m.group(2)) * 100}', m.group(1)


ws = wb['Functions CLEAN']
for r in ws.iter_rows(min_row=3, values_only=True):
    fid, text = r[1], r[2]
    if fid and str(fid).startswith('FN-'):
        fid = fid.strip()
        area, letter = fid_area(fid)
        add(fid, 'ArchFunction', fid, text.strip(), 'Decomposition workbook: Functions CLEAN',
            subarch=letter, destinations=destinations(fid.split()[-1]))
        if area in elements:
            rel('categorizedBy', fid, area)
        else:
            issues.append(('Classification', f'{fid} uses functional area {area} which is not defined in the Key sheet'))
        rel('categorizedBy', fid, 'SA-' + letter)

ws = wb['Use Cases CLEAN']
for r in ws.iter_rows(min_row=4, values_only=True):
    uid, text = r[1], r[2]
    if uid and str(uid).startswith('UC-'):
        uid = uid.strip()
        area, letter = fid_area(uid)
        add(uid, 'UseCase', uid, text.strip(), 'Decomposition workbook: Use Cases CLEAN', subarch=letter)
        if area in elements:
            rel('categorizedBy', uid, area)
        rel('categorizedBy', uid, 'SA-' + letter)

ws = wb['Full Decomp - Merged CLEAN ']
cur_obj = cur_uc = None
seen = set()
for r in ws.iter_rows(min_row=3, values_only=True):
    fn_text, fid, uc_text, uid, obj_text, oid = r[1:7]
    if oid:
        cur_obj = resolve_obj(oid, 'Full Decomp')
    if uid and str(uid).strip().upper() == 'BLANK':
        issues.append(('Traceability', 'Full Decomp contains a placeholder use case "BLANK"'))
        cur_uc, uid = None, None
    if uid:
        cur_uc = uid.strip()
        if cur_uc not in elements and f'{cur_uc} L' in elements:  # cited without its destination suffix: that use case
            issues.append(('Traceability', f'Use case {cur_uc} appears in Full Decomp without its suffix (Use Cases CLEAN has {cur_uc} L)'))
            cur_uc = f'{cur_uc} L'
        if cur_uc not in elements:
            add(cur_uc, 'UseCase', cur_uc, (uc_text or '').strip(), 'Decomposition workbook: Full Decomp',
                subarch=fid_area(cur_uc)[1])
            rel('categorizedBy', cur_uc, 'SA-' + fid_area(cur_uc)[1])
            issues.append(('Traceability', f'Use case {cur_uc} appears in Full Decomp but not in Use Cases CLEAN'))
        if cur_obj and ('satisfies', cur_uc, cur_obj) not in seen:
            seen.add(('satisfies', cur_uc, cur_obj))
            rel('satisfies', cur_uc, cur_obj)
    if fid and str(fid).strip().upper() == 'BLANK':
        issues.append(('Traceability', f'Full Decomp lists a placeholder function "BLANK" under {cur_uc or "a BLANK use case"}'))
        fid = None
    if fid and cur_uc:
        fid = fid.strip()
        if fid not in elements:
            add(fid, 'ArchFunction', fid, (fn_text or '').strip(), 'Decomposition workbook: Full Decomp',
                subarch=fid_area(fid)[1], destinations=destinations(fid.split()[-1]))
            issues.append(('Traceability', f'Function {fid} appears in Full Decomp but not in Functions CLEAN'))
        if ('performs', cur_uc, fid) not in seen:
            seen.add(('performs', cur_uc, fid))
            rel('performs', cur_uc, fid)

# Function x phase applicability
ws = wb['Phase Function Mapping A']
for r in ws.iter_rows(min_row=4, values_only=True):
    fid = r[1]
    if fid and str(fid).startswith('FN-'):
        for col, ph in zip(r[3:7], ['PH-1', 'PH-2', 'PH-3', 'PH-B']):
            if col and str(col).strip().upper() == 'X':
                rel('neededIn', fid.strip(), ph)

# ---------------------------------------------------------------------------
# Elements (curated from the volumes) and allocation-sheet column mapping
# ---------------------------------------------------------------------------
ELEMENTS = [
    # id, name, class, volumes, allocation-sheet column names
    ('CLPS', 'Commercial Lunar Payload Services', 'EC-CT', ['02'], ['CLPS']),
    ('HDL', 'Human-Class Delivery Lander', 'EC-CT', ['02'], ['HDL']),
    ('SR1', 'Space Reactor-1 Freedom', 'EC-CT', ['03'], []),
    ('SCAN', 'Space Communications and Navigation Networks', 'EC-CPNT', ['01', '02', '03'], ['NSN/DSN']),
    ('LCRNS', 'Lunar Communications Relay and Navigation Systems', 'EC-CPNT', ['01'], ['LCRNS']),
    ('MTN', 'Mars Telecommunications Network', 'EC-CPNT', ['03'], []),
    ('LTV-HAM', 'Lunar Terrain Vehicle (High Achievability Mission)', 'EC-CM', ['02'], []),
    ('LTV', 'Lunar Terrain Vehicle', 'EC-CM', ['02'], ['LTV']),
    ('HLS', 'Human Landing System', 'EC-CRT', ['01', '02'], []),
    ('ORION', 'Orion Spacecraft', 'EC-CRT', ['01'], ['Orion']),
    ('SLS', 'Space Launch System', 'EC-CRT', ['01'], ['SLS']),
    ('EGS', 'Exploration Ground Systems', 'EC-EGS', ['01'], ['EGS']),
    ('XEVAS', 'Exploration Extravehicular Activity System', 'EC-EVA', ['01', '02'], ['xEVAS']),
    ('ISH', 'Initial Surface Habitat', 'EC-HAB', ['02'], ['ISH']),
    ('PR', 'Pressurized Rover', 'EC-HAB', ['02'], ['PR']),
    ('LSCL', 'Lunar Surface Cargo Lander', 'EC-LOG', ['02'], []),
    ('LR1', 'Lunar Reactor 1', 'EC-PWR', ['02'], ['Lunar Nuclear Power System']),
    ('LUR', 'Lunar Utility Rover', 'EC-UM', ['02'], ['LUR']),
    ('MOONFALL', 'MoonFall Drone', 'EC-UM', ['02'], ['Moonfall']),
    ('PROSPECT', 'Prospecting Rover', 'EC-UM', ['02'], ['Prospecting Rovers', 'Prospecting Rover']),
    ('VIPER', 'Volatiles Investigating Polar Exploration Rover', 'EC-UTL', ['02'], ['Viper']),
    ('SKYFALL', 'SkyFall Mars Helicopters', 'EC-UTL', ['03'], []),
    ('UPE', 'Utilization Payloads and Equipment', 'EC-UTL', ['01'], ['Equipment']),
]
CONFIGS = [('HLS-INITIAL', 'HLS Initial', 'HLS', ['HLS Initial']), ('HLS-SUSTAINED', 'HLS Sustained', 'HLS', ['HLS Sustained'])]
COLUMN_TO_ELEMENT = {}
HEADING_TO_ELEMENT = {}
for eid, name, ec, vols, cols in ELEMENTS:
    add(eid, 'Element', name, '', 'Vol ' + ', '.join(vols) if vols else 'Decomposition workbook (not described in volumes)',
        volumes=vols)
    rel('specializes', eid, ec)
    for c in cols:
        COLUMN_TO_ELEMENT[c] = eid
    HEADING_TO_ELEMENT[name] = eid
HEADING_TO_ELEMENT['Exploration Extravehicular System'] = 'XEVAS'
HEADING_TO_ELEMENT['Exploration Extravehicular Activity System'] = 'XEVAS'
for cid, name, parent, cols in CONFIGS:
    add(cid, 'ElementConfiguration', name, f'Phase-specific configuration of the {elements[parent]["name"]}.',
        'Decomposition workbook allocation sheets')
    rel('specializes', cid, parent)
    for c in cols:
        COLUMN_TO_ELEMENT[c] = cid

# Element descriptions, Moon Base phases, designs, associated gaps from the volumes
DOC_PHASE = ['PH-1', 'PH-2', 'PH-3']
for vol in ('01', '02', '03'):
    for path, b in sections(read_blocks(VOL[vol])):
        if path[0] != 'Elements and Assets':
            continue
        eid = HEADING_TO_ELEMENT.get(path[2]) or (HEADING_TO_ELEMENT.get(path[1]) if path[1] == 'Utilization Payloads and Equipment' else None)
        if not eid:
            continue
        if b[0] == 'table' and path[3] is None and b[1] and b[1][0][0].startswith('ELEMENT'):
            if not elements[eid]['text']:
                elements[eid]['text'] = b[1][0][1]
        elif b[0] == 'table' and path[3] == 'Moon Base Phases':
            for i, cell in enumerate(b[1][-1][:3]):
                if '✓' in cell:
                    rel('activeIn', eid, DOC_PHASE[i], source=f'Vol {vol}')
                    if i == 2:
                        rel('activeIn', eid, 'PH-B', source=f'Vol {vol} (Phase Three+)')
        elif b[0] == 'table' and path[3] == 'Design Implementations':
            for row in b[1]:
                m = re.search(r'Concept Name:\s*(.+?)\s*\n\s*Vendor or Partner:\s*(.+)', row[-1])
                if m:
                    did = 'DI-' + re.sub(r'[^A-Za-z0-9]+', '-', m.group(1)).strip('-').upper()
                    add(did, 'DesignImplementation', m.group(1), '', f'Vol {vol} Design Implementations', vendor=m.group(2).strip())
                    rel('specializes', did, eid)
        elif b[0] == 'table' and path[3] and path[3].startswith('Associated'):
            for row in b[1]:
                gid = row[0].strip()
                if re.match(r'(TG-\d{4}|DN-\d{3} [LM]+)$', gid):
                    rel('addresses', eid, gid, source=f'Vol {vol}')
elements['UPE']['text'] = elements['UPE']['text'] or 'Items primarily in support of and attributed to utilization objectives.'

# Allocation sheets
PH_SHEETS = {'PH-1': 'Phase 1', 'PH-2': 'Phase 2', 'PH-3': 'Phase 3', 'PH-B': 'Beyond'}
EC_COL = {'Cargo Transport': 'EC-CT', 'C&PNT': 'EC-CPNT', 'Crewed Transport': 'EC-CRT', 'Crew Mobility': 'EC-CM',
          'EGS': 'EC-EGS', 'EVA': 'EC-EVA', 'Habitation': 'EC-HAB', 'Logistics': 'EC-LOG', 'Power': 'EC-PWR',
          'Uncrewed Mobility': 'EC-UM', 'Utilization Payloads & Equipment': 'EC-UTL'}
for ph, prefix in PH_SHEETS.items():
    for sheet_kind, colmap, rel_kind in (('Functional Allocation', EC_COL, 'allocatedToClass'),
                                         ('Element Allocation', COLUMN_TO_ELEMENT, 'allocatedTo')):
        name = next(n for n in wb.sheetnames if n.startswith(prefix) and n.endswith(sheet_kind))
        ws = wb[name]
        rows = list(ws.iter_rows(values_only=True))
        header = rows[1]
        for r in rows[2:]:
            fid = r[0]
            if not (fid and str(fid).startswith('FN-')):
                continue
            fid = fid.strip()
            for ci, cell in enumerate(r[2:], start=2):
                if not (cell and str(cell).strip().upper() == 'X'):
                    continue
                col = (header[ci] or '').strip()
                if col == 'Unallocated':
                    rel('declaredUnallocated', fid, ph)
                    continue
                tgt = colmap.get(col)
                if tgt:
                    rel(rel_kind, fid, tgt, phase=ph)
                else:
                    issues.append(('Allocation', f'{name}: unmapped column "{col}"'))

# ---------------------------------------------------------------------------
# Volume 02 - Moon Base: phase objectives, KPPs, priority gap lists
# ---------------------------------------------------------------------------
v02 = sections(read_blocks(VOL['02']))
cur_po = None
for path, b in v02:
    if b[0] != 'table' or path[1] != 'Phase Objectives':
        continue
    rows = b[1]
    if rows and rows[0][0].startswith('Objective'):
        m = re.match(r'Objective (\d)-([A-Z])', rows[0][0])
        cur_po = f'MBO-{m.group(1)}{m.group(2)}'
        fields = {' '.join(r[0].split()): r[1].strip() for r in rows[1:] if len(r) > 1}  # labels wrap ('Strategic / Considerations')
        add(cur_po, 'PhaseObjective', rows[0][1].strip(), fields.get('Strategic Considerations', ''), 'Vol 02 Phase Objectives',
            label=f'Objective {m.group(1)}-{m.group(2)}')
        rel('objectiveOf', cur_po, f'PH-{m.group(1)}')
        rel('refines', cur_po, 'NEED')
        if fields.get('Success Criteria'):
            add(cur_po + '-SC', 'SuccessCriterion', f'Success criteria for Objective {m.group(1)}-{m.group(2)}',
                fields['Success Criteria'], 'Vol 02 Phase Objectives')
            rel('measures', cur_po + '-SC', cur_po)
    elif rows and rows[0][0].strip() == 'Use Case' and cur_po:
        for r in rows[1:]:
            uid = r[0].strip()
            if uid in elements:
                rel('satisfies', uid, cur_po)
                if elements[uid]['text'] and r[1].strip() and r[1].strip() != elements[uid]['text']:
                    issues.append(('Consistency', f'{uid} text in Vol 02 ({cur_po}) differs from workbook'))
            else:
                issues.append(('Traceability', f'{cur_po} cites use case {uid} not in the decomposition workbook'))

PRIORITY_LISTS = defaultdict(set)
DOMAINS = ['Surface Access and Cargo Delivery', 'Communications & Positioning, Navigation, and Timing', 'Power',
           'Mobility', 'Logistics', 'Habitation']
for i, d in enumerate(DOMAINS, 1):
    add(f'OD-{i}', 'OperationalDomain', d, '', 'Vol 02 Operational Domains', order=i)
kpp_n = 0
for path, b in v02:
    if b[0] == 'p' and path[0] == 'Operational Vision' and path[1] in DOMAINS and b[3].startswith('Key Performance Parameter'):
        m = re.match(r'Phase (\d)', path[2] or '')
        kpp_n += 1
        kid = f'KPP-{kpp_n:02d}'
        add(kid, 'DomainKPP', b[3].split(':', 1)[1].strip(), b[3], 'Vol 02 Operational Vision',
            domain=path[1], phase=f'PH-{m.group(1)}' if m else None)
        rel('measures', kid, f'OD-{DOMAINS.index(path[1]) + 1}')
        if m:
            rel('neededIn', kid, f'PH-{m.group(1)}')

for vol, rel_kind in (('02', 'Moon Base'), ('03', 'Mars')):
    for path, b in sections(read_blocks(VOL[vol])):
        if b[0] == 'table' and path[0] == 'Capability Gaps' and path[1] in ('Technology Gaps', 'Data Gaps'):
            for row in b[1][1:]:
                gid = row[0].strip()
                PRIORITY_LISTS[gid].add(rel_kind)

# ---------------------------------------------------------------------------
# Data gaps workbook
# ---------------------------------------------------------------------------
dg = openpyxl.load_workbook(DATAGAPS, data_only=True)['Data Gaps']
rows = list(dg.iter_rows(values_only=True))
hdr = [h.strip() if h else h for h in rows[0]]
SEG_BY_NAME = {s.lower(): f'SEG-{i}' for i, s in enumerate(SEGMENTS, 1)}
segment_as_phase = []
SEG_BY_NAME.update({'hlr': 'SEG-1', 'fe': 'SEG-2', 'sle': 'SEG-3', 'h2m': 'SEG-4'})
for r in rows[1:]:
    d = dict(zip(hdr, r))
    if not d.get('ID'):
        continue
    gid = re.sub(r'\s+', ' ', d['ID'].strip())
    drivers = {}
    for field, polarity in (('Need Driver: Impacts', 'impact'), ('Need Driver: Benefits', 'benefit')):
        for line in str(d.get(field) or '').splitlines():
            if ':' in line:
                k, v = line.split(':', 1)
                drivers.setdefault(polarity, {})[k.strip()] = v.strip()
    add(gid, 'DataGap', (d['Title'] or '').strip(), (d['Description'] or '').strip(), 'Data gaps workbook',
        target=d.get('Target Measurement Parameters'), location=multi(d.get('Location')), data_type=multi(d.get('Data Type')),
        current_state=d.get('Current State of Data'), impact_statement=d.get('Impact Statement'),
        benefit_statement=d.get('Benefit Statement'), drivers=drivers,
        tier=int(d['Tier']) if str(d.get('Tier') or '').strip().isdigit() else None,
        impact_drivers=[f'{k}: {v}' for k, v in drivers.get('impact', {}).items()],
        benefit_drivers=[f'{k}: {v}' for k, v in drivers.get('benefit', {}).items()],
        destinations=destinations(gid.split()[-1]))
    for field, kind in (('Objectives Enabled', 'enables'), ('Objectives Supported', 'supports')):
        for tok in re.split(r'[,;\n]+', str(d.get(field) or '')):
            oid = resolve_obj(tok, f'{gid} ({field})')
            if oid:
                rel(kind, gid, oid)
    for tok in re.split(r'[,;\n]+', str(d.get('Segment') or '')):
        sid = SEG_BY_NAME.get(tok.strip().lower())
        if sid:
            rel('neededIn', gid, sid)
        elif tok.strip():
            issues.append(('Classification', f'{gid} segment "{tok.strip()}" is not one of the four segments'))
    if str(d.get('Phase') or '').strip().upper() in ('HLR', 'FE', 'SLE', 'H2M'):
        segment_as_phase.append(gid)  # a segment, not a phase (the 2 in H2M is not Phase 2)
    else:
        for m in re.finditer(r'(\d)', str(d.get('Phase') or '')):
            rel('neededIn', gid, f'PH-{m.group(1)}')

# Found after the first import: recorded after the earlier issues, so their numbers stay.
late_issues = []
if segment_as_phase:
    late_issues.append(('Classification', f'{len(segment_as_phase)} data gaps name a segment (not a Moon Base phase) in their Phase column: {segment_as_phase[0]} to {segment_as_phase[-1]}'))
# a function the allocation sheets place in a phase that Phase Function Mapping A does not need it in
needed_in = {(r['source'], r['target']) for r in relations if r['kind'] == 'neededIn'}
placed = sorted({(r['source'], r['attrs'].get('phase') or r['target']) for r in relations
                 if r['kind'] in ('allocatedToClass', 'allocatedTo', 'declaredUnallocated') and str(r['attrs'].get('phase') or r['target']).startswith('PH-')})
for fid, ph in placed:
    if fid.startswith('FN-') and (fid, ph) not in needed_in:
        late_issues.append(('Traceability', f'{fid} is in the {ph} allocation sheets but Phase Function Mapping A does not mark it needed in {ph}'))

for gid, lists in PRIORITY_LISTS.items():
    if gid in elements:
        elements[gid]['attrs']['priority_lists'] = sorted(lists)
    else:
        issues.append(('Traceability', f'Volume priority list cites gap {gid} not defined in Vol 00 / data gaps workbook'))

# ---------------------------------------------------------------------------
# Volume 03 - Mars: definition task outcomes (decisions)
# ---------------------------------------------------------------------------
v03 = sections(read_blocks(VOL['03']))
dt_text = defaultdict(list)
for path, b in v03:
    if path[2] == 'Definition Task Outcomes' and path[3] and b[0] == 'p' and b[1] == 0:
        dt_text[path[3]].append(b[3])
for head, paras in dt_text.items():
    m = re.match(r'(MD-\d+):\s*(.+)', head)
    text = re.sub(r'\s+', ' ', ' '.join(paras))
    yr = re.search(r'(20\d\d) Architecture Concept Review', text) or re.search(r'In (20\d\d)', text)
    add(m.group(1), 'DefinitionTask', m.group(2).strip(), text, 'Vol 03 Definition Task Outcomes',
        decided=int(yr.group(1)) if yr else None,
        review='Architecture Concept Review' if 'Architecture Concept Review' in text else None)
    rel('informs', m.group(1), 'SEG-4')

# ---------------------------------------------------------------------------
# Volume 01 - Artemis nominal mission ConOps (curated from the Operational Vision prose)
# ---------------------------------------------------------------------------
add('CONOPS-ARTEMIS', 'OperationalScenario', 'Nominal Artemis Mission',
    'Nominal Artemis mission: four crew launch on Orion/SLS, two descend in HLS to the lunar South Pole, return to Earth aboard Orion.',
    'Vol 01 Operational Vision')
STEPS = [
    ('Launch four crew to Earth orbit aboard Orion atop SLS', ['SLS', 'ORION', 'EGS'], ['UC-T-101 L']),
    ('Rendezvous Orion with the Human Landing System', ['ORION', 'HLS'], ['UC-T-102 L']),
    ('Descend two crew in HLS to a lunar South Pole site', ['HLS'], ['UC-T-105 L']),
    ('Conduct surface EVAs for science, technology, and inspiration', ['XEVAS', 'HLS'], ['UC-M-101 L']),
    ('Ascend in HLS to lunar orbit and rendezvous with Orion', ['HLS', 'ORION'], ['UC-T-105 L']),
    ('Return crew to Earth aboard Orion', ['ORION'], []),
    ('Recover crew, samples, and the Orion crew module after splashdown', ['EGS'], []),
]
for i, (name, els, ucs) in enumerate(STEPS, 1):
    sid = f'CONOPS-ARTEMIS-{i}'
    add(sid, 'ScenarioStep', name, '', 'Vol 01 Operational Vision', order=i)
    rel('stepOf', sid, 'CONOPS-ARTEMIS')
    if i > 1:
        rel('succeeds', sid, f'CONOPS-ARTEMIS-{i-1}')
    for e in els:
        rel('allocatedTo', sid, e, asserted_by='modeler')
    for u in ucs:
        if u in elements:
            rel('realizes', sid, u, asserted_by='modeler')

# ---------------------------------------------------------------------------
# Derived checks recorded as issues
# ---------------------------------------------------------------------------
# Checks derivable from the model itself (allocation vs. volume phases, missing interfaces, ...) are SPARQL
# queries in the documents; only discrepancies about the sources are recorded here.
issues.append(('Completeness', 'Characteristics & Needs (Vol 00 methodology) are not captured in the decomposition workbook'))
issues.append(('Completeness', 'No off-nominal ConOps scenarios are described (SEHB 4.1.1.2.4 expects them)'))
issues.append(('Completeness', 'The technology gap detail spreadsheet (state of the art, targets, scores, traces) is not in docs/'))
issues += late_issues

# de-duplicate issues while keeping order
seen_issues = set()
issues = [i for i in issues if not (i in seen_issues or seen_issues.add(i))]
for n, (cat, text) in enumerate(issues, 1):
    add(f'FD-{n:03d}', 'SourceDiscrepancy', text, text, 'Model build', category=cat)

EXTRACTED = load_extracted(ROOT / 'tools' / 'extracted')

# ---------------------------------------------------------------------------
# Modeling judgments: links the sources do not state (the modeler's, a reader's) are not part of the
# architecture; each is recorded for review instead, with what it would link and why
# ---------------------------------------------------------------------------
from sysml_writer import KPP_SUBJECT  # noqa: E402
from extracted_writer import load_judged  # noqa: E402
VERB = {'concernOf': 'is a concern of', 'allocatedTo': 'is allocated to', 'realizes': 'realizes', 'subject': 'has as its subject',
        'frame': 'frames', 'satisfy': 'satisfies', 'refine': 'refines', 'enable': 'enables', 'inform': 'informs',
        'perform': 'performs', 'uses': 'uses', 'in': 'occurs during', 'measures': 'measures', 'about': 'is about'}
judged = [r for r in relations if r['attrs'].get('asserted_by')]
relations[:] = [r for r in relations if not r['attrs'].get('asserted_by')]
WHY = {'concernOf': 'The ADD names the stakeholders and the tenets but does not say whose concern each tenet is; the modeler matched them from the tenets\' text.',
       'allocatedTo': 'The ADD\'s nominal mission names the elements in its prose; which element carries out each step is the modeler\'s reading.',
       'realizes': 'The ADD does not tie the nominal mission\'s steps to use cases; the modeler matched them by their text.'}
judgments = [(r['source'], r['kind'], r['target'], 'Modeler', WHY.get(r['kind'], 'The modeler\'s reading of the ADD; it does not state this link.')) for r in judged]
judgments += [(kpp, 'subject', cls, 'Inferred', 'The ADD ties each KPP to an operational domain, not to an element; the element class is inferred from the domain.')
              for kpp, cls in KPP_SUBJECT.items()]
judgments += [(src, rel_, to, 'Reading', (note[:1].upper() + note[1:]).rstrip('.') + '.' if note else
               'Suggested while reading the ADD; the text implies it but does not state it.')
              for src, rel_, to, note in load_judged(ROOT / 'tools' / 'extracted')]
for n, (src, kind, tgt, basis, why) in enumerate(judgments, 1):
    add(f'MJ-{n:03d}', 'ModelingJudgment', f'{src} {VERB.get(kind, kind)} {tgt}', why, 'Model build',
        relation=VERB.get(kind, kind), linked_from=src, linked_to=tgt, basis=basis)
model = {
    'extracted': EXTRACTED,
    'metamodel': {
        'method': {k: {'section': v[0], 'process': v[1], 'description': v[2]} for k, v in METHOD.items()},
        'tailoring': {k: {'specializes': v[0], 'source': v[1], 'description': v[2]} for k, v in TAILORING.items()},
        'domain': DOMAIN,
    },
    'elements': list(elements.values()),
    'relations': relations,
    'issues': [{'category': c, 'text': t} for c, t in issues],
}
collisions = write_sysml(model, ROOT / 'model')

counts = defaultdict(int)
for e in elements.values():
    counts[e['kind']] += 1
print('elements:', len(elements), dict(counts))
rc = defaultdict(int)
for r in relations:
    rc[r['kind']] += 1
print('relations:', len(relations), dict(rc))
print('issues:', len(issues))
print('named by ID (title shared in its namespace):', ', '.join(collisions) or 'none')
