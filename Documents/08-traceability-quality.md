# Traceability & Quality

Requirements management requires bidirectional traceability from needs to allocated elements; configuration and data management require the published artifacts to agree. Sysmantic checks the SysML v2 model itself for syntax, name resolution and the specification’s rules (`sysmantic check` in the repo); the checks below verify its traceability, and each topic page shows its own. Source discrepancies are recorded in the model itself.

```query
title: Bidirectional traceability checks
description: Every traceability check of the topic pages, from the need down to the elements and gaps.
show: checks
label: check
detail: description
SELECT ?check ?description ?total ?passing WHERE {
  {
    BIND(1 AS ?order) BIND("Goals refine the need" AS ?check) BIND("Every goal refines the exploration need." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:typedBy ?k_x . ?k_x kerml:declaredName "ObjectiveGoal" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
      OPTIONAL { ?d kerml:client ?x ; kerml:supplier ?n ; kerml:ownedMember/kerml:typedBy/kerml:declaredName "Refinement" . ?n kerml:typedBy ?k_n . ?k_n kerml:declaredName "ExplorationNeed" . ?tl_n kerml:ownedMember ?k_n ; kerml:declaredName "ADDTailoring" . BIND(?x AS ?ok) }
    }
    }
  }
  UNION
  {
    BIND(2 AS ?order) BIND("Objectives refine a goal" AS ?check) BIND("Every objective refines a goal." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:typedBy ?k_x . ?k_x kerml:declaredName "ExplorationObjective" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
      OPTIONAL { ?d kerml:client ?x ; kerml:supplier ?g ; kerml:ownedMember/kerml:typedBy/kerml:declaredName "Refinement" . ?g kerml:typedBy ?k_g . ?k_g kerml:declaredName "ObjectiveGoal" . ?tl_g kerml:ownedMember ?k_g ; kerml:declaredName "ADDTailoring" . BIND(?x AS ?ok) }
    }
    }
  }
  UNION
  {
    BIND(3 AS ?order) BIND("Lunar objectives satisfied by a use case" AS ?check) BIND("Every objective that applies to the Moon is satisfied by at least one use case (the decomposition covers the Moon only)." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:typedBy ?k_x . ?k_x kerml:declaredName "ExplorationObjective" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" . ?x kerml:ownedFeature ?df . FILTER(eval:name(?df) = "destinations" && CONTAINS(STR(eval:value(?df)), "Moon"))
      OPTIONAL { ?d a sysml:Satisfy ; sysml:satisfiedRequirement ?x . ?u kerml:ownedMember ?d . BIND(?x AS ?ok) }
    }
    }
  }
  UNION
  {
    BIND(4 AS ?order) BIND("All objectives satisfied by a use case" AS ?check) BIND("Every objective is satisfied by at least one use case." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:typedBy ?k_x . ?k_x kerml:declaredName "ExplorationObjective" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
      OPTIONAL { ?d a sysml:Satisfy ; sysml:satisfiedRequirement ?x . ?u kerml:ownedMember ?d . BIND(?x AS ?ok) }
    }
    }
  }
  UNION
  {
    BIND(5 AS ?order) BIND("Use cases satisfy an objective" AS ?check) BIND("Every use case traces up to at least one objective." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:specializes ?k_x . ?k_x kerml:declaredName "UseCase" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
      OPTIONAL { ?d a sysml:Satisfy ; sysml:satisfiedRequirement ?o . ?x kerml:ownedMember ?d . BIND(?x AS ?ok) }
    }
    }
  }
  UNION
  {
    BIND(6 AS ?order) BIND("Use cases perform a function" AS ?check) BIND("Every use case is decomposed into at least one function." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:specializes ?k_x . ?k_x kerml:declaredName "UseCase" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
      OPTIONAL { ?d a sysml:Perform ; kerml:typedBy ?f . ?x kerml:ownedMember ?d . BIND(?x AS ?ok) }
    }
    }
  }
  UNION
  {
    BIND(7 AS ?order) BIND("Functions performed by a use case" AS ?check) BIND("Every function traces up to at least one use case." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:specializes ?k_x . ?k_x kerml:declaredName "ArchFunction" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
      OPTIONAL { ?d a sysml:Perform ; kerml:typedBy ?x . ?u a sysml:UseCaseDef ; kerml:ownedMember ?d . BIND(?x AS ?ok) }
    }
    }
  }
  UNION
  {
    BIND(8 AS ?order) BIND("Functions mapped to a phase" AS ?check) BIND("Every function is needed in at least one Moon Base phase." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:specializes ?k_x . ?k_x kerml:declaredName "ArchFunction" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
      OPTIONAL { ?p kerml:ownedFeature ?d . ?d a sysml:Perform ; kerml:typedBy ?x . ?p kerml:typedBy ?k_p . ?k_p kerml:declaredName "MoonBasePhase" . ?tl_p kerml:ownedMember ?k_p ; kerml:declaredName "ADDTailoring" . BIND(?x AS ?ok) }
    }
    }
  }
  UNION
  {
    BIND(9 AS ?order) BIND("Functions allocated wherever needed" AS ?check) BIND("Every function is allocated to an element in every Moon Base phase it is needed in." AS ?description)
    {
    SELECT ?total ((?total - ?failing) AS ?passing) WHERE {
      { SELECT (COUNT(DISTINCT ?f) AS ?total) WHERE { ?p kerml:typedBy ?k_p . ?k_p kerml:declaredName "MoonBasePhase" . ?tl_p kerml:ownedMember ?k_p ; kerml:declaredName "ADDTailoring" .
      ?p kerml:declaredShortName ?phase .
      ?p kerml:ownedFeature ?d1 . ?d1 a sysml:Perform ; kerml:typedBy ?f .
      ?f kerml:specializes ?k_f . ?k_f kerml:declaredName "ArchFunction" . ?tl_f kerml:ownedMember ?k_f ; kerml:declaredName "ADDTailoring" . } }
      { SELECT (COUNT(DISTINCT ?f) AS ?failing) WHERE { ?p kerml:typedBy ?k_p . ?k_p kerml:declaredName "MoonBasePhase" . ?tl_p kerml:ownedMember ?k_p ; kerml:declaredName "ADDTailoring" .
      ?p kerml:declaredShortName ?phase .
      ?p kerml:ownedFeature ?d1 . ?d1 a sysml:Perform ; kerml:typedBy ?f .
      ?f kerml:specializes ?k_f . ?k_f kerml:declaredName "ArchFunction" . ?tl_f kerml:ownedMember ?k_f ; kerml:declaredName "ADDTailoring" . MINUS { SELECT ?f ?phase WHERE {
          ?pk_da kerml:ownedFeature ?da ; kerml:typedBy/kerml:declaredName "MoonBasePhase" ; kerml:declaredShortName ?phase .
          ?da a sysml:Allocation ; kerml:ownedEnd ?da_0, ?da_1 . ?da_0 kerml:index 0 ; kerml:references ?f . ?da_1 kerml:index 1 ; kerml:references ?e .
          ?tl_e kerml:declaredName "ADDTailoring" ; kerml:ownedMember ?k_e . VALUES ?kn_e { "Element" "ElementConfiguration" } ?k_e kerml:declaredName ?kn_e . ?e kerml:specializes ?k_e .
        } } } }
    }
    }
  }
  UNION
  {
    BIND(10 AS ?order) BIND("Elements with allocated functions" AS ?check) BIND("Every element (or one of its configurations) has at least one allocated function." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:specializes ?k_x . ?k_x kerml:declaredName "Element" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
      OPTIONAL { { ?d a sysml:Allocation ; kerml:ownedEnd ?d_0, ?d_1 . ?d_0 kerml:index 0 ; kerml:references ?f . ?d_1 kerml:index 1 ; kerml:references ?x . } UNION { ?cfg kerml:specializes ?x . ?d5 a sysml:Allocation ; kerml:ownedEnd ?d5_0, ?d5_1 . ?d5_0 kerml:index 0 ; kerml:references ?f . ?d5_1 kerml:index 1 ; kerml:references ?cfg . } BIND(?x AS ?ok) }
    }
    }
  }
  UNION
  {
    BIND(11 AS ?order) BIND("Data gaps trace to objectives" AS ?check) BIND("Every data gap enables or supports at least one objective." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:typedBy ?k_x . ?k_x kerml:declaredName "DataGap" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
      OPTIONAL { ?o sysml:frame ?_f . ?_f kerml:subsets ?x ; kerml:ownedMember/kerml:typedBy/kerml:declaredName ?_r . FILTER(?_r IN ("Enables", "Supports")) BIND(?x AS ?ok) }
    }
    }
  }
  UNION
  {
    BIND(12 AS ?order) BIND("Technology gaps trace to use cases or functions" AS ?check) BIND("Every technology gap traces to the use cases or functions it was derived from (needs the technology-gap spreadsheet)." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:typedBy ?k_x . ?k_x kerml:declaredName "TechnologyGap" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
      OPTIONAL { ?d kerml:client ?x ; kerml:supplier ?t ; kerml:ownedMember/kerml:typedBy/kerml:declaredName "DerivedFrom" . BIND(?x AS ?ok) }
    }
    }
  }
  UNION
  {
    BIND(13 AS ?order) BIND("Elements have defined interfaces" AS ?check) BIND("Every element participates in at least one interface." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:specializes ?k_x . ?k_x kerml:declaredName "Element" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
      OPTIONAL { ?i a sysml:Interface ; kerml:connectedTo ?end . ?end kerml:type ?x . BIND(?x AS ?ok) }
    }
    }
  }
}
ORDER BY ?order
```

```query
title: Source discrepancies
switch: category
description: Problems found in the source documents while building the model, recorded as model elements for follow-up and closure: what the documents disagree on or leave out, by category.
SELECT ?discrepancy ?category WHERE {
  ?x kerml:typedBy ?k_x . ?k_x kerml:declaredName "SourceDiscrepancy" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
  ?x kerml:declaredShortName ?discrepancy .
  OPTIONAL { ?x kerml:ownedFeature ?_c . FILTER(eval:name(?_c) = "category") BIND(REPLACE(STR(eval:value(?_c)), "^\"|\"$", "") AS ?cat) }
  BIND(COALESCE(?cat, "Uncategorized") AS ?category)
}
ORDER BY ?category ?discrepancy
```
