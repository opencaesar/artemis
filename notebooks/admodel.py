"""Shared helpers for the analysis notebooks: run the model's SPARQL queries through Sysmantic, label results,
and style charts and tables consistently with the dashboard.

Every notebook cell gets its data from a named query in model/sysml/queries (see sysmantic_client.py).
"""
from functools import lru_cache

import pandas as pd
import plotly.graph_objects as go
import plotly.io as pio
from IPython.display import HTML, Markdown, display

from sysmantic_client import Sysmantic

# --------------------------------------------------------------------------------------------- style
SURFACE, INK, INK2, MUTED, GRID, AXIS = '#fcfcfb', '#0b0b0b', '#52514e', '#898781', '#e1e0d9', '#c3c2b7'
SERIES = ['#2a78d6', '#eb6834', '#1baf7a', '#eda100', '#e87ba4', '#008300', '#6250d6', '#e34948']
SEQUENTIAL = [[0, '#f0efec'], [0.001, '#cde2fb'], [0.25, '#86b6ef'], [0.5, '#3987e5'], [0.75, '#1c5cab'], [1, '#0d366b']]
STATUS = {'good': '#0ca30c', 'warning': '#fab219', 'serious': '#ec835a', 'critical': '#d03b3b'}
NEUTRAL = '#c3c2b7'
DESTINATION_COLOR = {'Moon': SERIES[0], 'Mars': SERIES[1], 'Moon & Mars': SERIES[2]}
PHASES = ['PH-1', 'PH-2', 'PH-3', 'PH-B']
PHASE_LABEL = {'PH-1': 'Phase 1', 'PH-2': 'Phase 2', 'PH-3': 'Phase 3', 'PH-B': 'Beyond'}

pio.templates['add'] = go.layout.Template(layout=go.Layout(
    font=dict(family='system-ui, -apple-system, "Segoe UI", sans-serif', color=INK, size=13),
    paper_bgcolor=SURFACE, plot_bgcolor=SURFACE, colorway=SERIES,
    title=dict(font=dict(size=16, color=INK), x=0, xanchor='left'),
    xaxis=dict(automargin=True, gridcolor=GRID, linecolor=AXIS, zerolinecolor=AXIS, tickfont=dict(color=INK2)),
    yaxis=dict(automargin=True, gridcolor=GRID, linecolor=AXIS, zerolinecolor=AXIS, tickfont=dict(color=INK2)),
    legend=dict(font=dict(color=INK2), bgcolor='rgba(0,0,0,0)'),
    hoverlabel=dict(bgcolor='white', bordercolor=AXIS, font=dict(color=INK)),
    margin=dict(l=60, r=30, t=60, b=50), bargap=0.25,
))
pio.templates.default = 'add'
pio.renderers.default = 'plotly_mimetype+notebook_connected'


def bar_style(fig):
    fig.update_traces(marker_line_color=SURFACE, marker_line_width=2, selector=dict(type='bar'))
    return fig


# --------------------------------------------------------------------------------------------- model access
sy = Sysmantic()


def run(name):
    """Show the named query's purpose and SPARQL, run it through Sysmantic, and return the answer."""
    info = sy.info(name)
    display(Markdown(f"**Query `{name}.rq`**: {info['description']}  \n*SEHB {info['sehb']}*"))
    display(HTML(f"<details><summary style='cursor:pointer;color:{SERIES[0]}'>Show SPARQL</summary>"
                 f"<pre style='background:#f6f6f3;padding:10px;border-radius:8px;font-size:12px'>{_esc(info['sparql'])}</pre></details>"))
    df = sy.run(name)
    display(Markdown(f"*{len(df):,} rows*"))
    return df


def _esc(s):
    return s.replace('&', '&amp;').replace('<', '&lt;').replace('>', '&gt;')


@lru_cache(maxsize=1)
def elements():
    return sy.run('elements').set_index('id', drop=False)


@lru_cache(maxsize=1)
def attributes():
    a = sy.run('attributes')
    return {i: dict(zip(g.attribute, g.value)) for i, g in a.groupby('id')}


def title(i):
    e = elements()
    return e.at[i, 'title'] if i in e.index and isinstance(e.at[i, 'title'], str) else i


def text(i):
    e = elements()
    return e.at[i, 'text'] if i in e.index and isinstance(e.at[i, 'text'], str) else ''


def attr(i, name, default=None):
    return attributes().get(i, {}).get(name, default)


def as_list(v):
    if v is None or (isinstance(v, float) and pd.isna(v)):
        return []
    return v if isinstance(v, list) else [x for x in str(v).split('|') if x]


def destination(v):
    d = set(as_list(v))
    return 'Moon & Mars' if d == {'Moon', 'Mars'} else (next(iter(d)) if d else 'Unspecified')


def table(df, narrative=(), max_rows=60):
    """Display a table: text and narrative columns left-aligned, numbers right-aligned."""
    shown = df.head(max_rows)
    num = [c for c in shown.columns if pd.api.types.is_numeric_dtype(shown[c])]
    styler = (shown.style.hide(axis='index')
              .set_properties(**{'text-align': 'left', 'vertical-align': 'top'})
              .set_properties(subset=num, **{'text-align': 'right'})
              .set_table_styles([{'selector': 'th', 'props': [('text-align', 'left'), ('background', '#f9f9f7')]}]))
    if narrative:
        styler = styler.set_properties(subset=[c for c in narrative if c in shown.columns], **{'min-width': '320px', 'white-space': 'normal'})
    display(styler)
    if len(df) > max_rows:
        display(Markdown(f'*Showing {max_rows} of {len(df):,} rows.*'))
