# Logical Decomposition

Functional analysis translates the objectives into the functions the architecture must perform, groups them into functional areas, arranges them in operational sequences, and allocates them to the logical architecture of element classes. The requirements allocation sheet records that allocation, phase by phase.

```query
show: treemap
title: Functional decomposition
description: The functional areas of each sub-architecture, each box as large as the functions in it. The table lists each function with how many use cases perform it.
levels: subarch, area
SELECT ?subarch ?area ?function ?useCases WHERE {
  { SELECT ?subarch ?areaName ?function (COUNT(DISTINCT ?u) AS ?useCases) WHERE {
    ?f kerml:specializes ?k_f . ?k_f kerml:declaredName "ArchFunction" . ?tl_f kerml:ownedMember ?k_f ; kerml:declaredName "ADDTailoring" .
    ?f kerml:declaredShortName ?function .
    ?sa kerml:typedBy ?k_sa . ?k_sa kerml:declaredName "SubArchitecture" . ?tl_sa kerml:ownedMember ?k_sa ; kerml:declaredName "ADDTailoring" . ?sa kerml:ownedFeature?/kerml:ownedImport ?d1 . ?d1 a sysml:MembershipExpose ; kerml:imports ?f .
    ?sa kerml:declaredShortName ?subarch .
    OPTIONAL { ?fa kerml:typedBy ?k_fa . ?k_fa kerml:declaredName "FunctionalArea" . ?tl_fa kerml:ownedMember ?k_fa ; kerml:declaredName "ADDTailoring" . ?fa kerml:ownedImport ?d2 . ?d2 a sysml:MembershipExpose ; kerml:imports ?f . ?fa kerml:declaredShortName ?areaName . }
    OPTIONAL { ?d3 a sysml:Perform ; kerml:typedBy ?f . ?u a sysml:UseCaseDef ; kerml:ownedMember ?d3 . }
  } GROUP BY ?subarch ?areaName ?function }
  BIND(COALESCE(?areaName, "Area not defined in workbook") AS ?area)
}
ORDER BY ?subarch ?area ?function
```

```query
title: Functional flow: nominal Artemis mission
description: The design reference mission from the Artemis operational vision, as a functional flow: each step in sequence.
SELECT ?order ?step WHERE {
  ?sc kerml:declaredShortName "CONOPS-ARTEMIS" ; kerml:ownedFeature ?s .
  ?s kerml:typedBy/kerml:declaredName "ScenarioStep" ; kerml:declaredShortName ?step .
  OPTIONAL { ?s kerml:ownedFeature ?_order . FILTER(eval:name(?_order) = "order") BIND(xsd:integer(eval:value(?_order)) AS ?order) }
}
ORDER BY ?order
```

```query
show: sankey
title: Trace flow: goals → use cases
description: Bidirectional traceability from each goal, through its objectives, to the use cases that satisfy them, grouped by sub-architecture. Each band is as wide as its trace links.
from: goal
to: useCases
value: links
SELECT ?goal ?useCases (COUNT(*) AS ?links) WHERE {
  ?o kerml:typedBy ?k_o . ?k_o kerml:declaredName "ExplorationObjective" . ?tl_o kerml:ownedMember ?k_o ; kerml:declaredName "ADDTailoring" .
  ?d1 a sysml:Satisfy ; sysml:satisfiedRequirement ?o . ?u kerml:ownedMember ?d1 .
  ?d2 kerml:client ?o ; kerml:supplier ?g ; kerml:ownedMember/kerml:typedBy/kerml:declaredName "Refinement" .
  ?g kerml:declaredShortName ?goal .
  ?sa kerml:typedBy ?k_sa . ?k_sa kerml:declaredName "SubArchitecture" . ?tl_sa kerml:ownedMember ?k_sa ; kerml:declaredName "ADDTailoring" . ?sa kerml:ownedFeature?/kerml:ownedImport ?d3 . ?d3 a sysml:MembershipExpose ; kerml:imports ?u .
  ?sa kerml:declaredName ?san ; kerml:declaredShortName ?said . BIND(IF(?said = "SA-C", "C&PNT", IF(?said = "SA-I", "ISRU", IF(?said = "SA-A", "Autonomy & Robotics", IF(?said = "SA-D", "Data", REPLACE(?san, " Systems$", ""))))) AS ?s)
  BIND(CONCAT(?s, " use cases") AS ?useCases)
}
GROUP BY ?goal ?useCases
ORDER BY ?goal ?useCases
```

```query
show: sankey
title: Trace flow: use cases → functions
description: The use cases of each sub-architecture to the functions they perform, grouped by the functions’ sub-architecture. Each band is as wide as its trace links.
from: useCases
to: functions
value: links
SELECT ?useCases ?functions (COUNT(*) AS ?links) WHERE {
  ?u kerml:specializes ?k_u . ?k_u kerml:declaredName "UseCase" . ?tl_u kerml:ownedMember ?k_u ; kerml:declaredName "ADDTailoring" .
  ?d1 a sysml:Perform ; kerml:typedBy ?f . ?u kerml:ownedMember ?d1 .
  ?sa kerml:typedBy ?k_sa . ?k_sa kerml:declaredName "SubArchitecture" . ?tl_sa kerml:ownedMember ?k_sa ; kerml:declaredName "ADDTailoring" . ?sa kerml:ownedFeature?/kerml:ownedImport ?d3 . ?d3 a sysml:MembershipExpose ; kerml:imports ?u .
  ?sb kerml:typedBy ?k_sb . ?k_sb kerml:declaredName "SubArchitecture" . ?tl_sb kerml:ownedMember ?k_sb ; kerml:declaredName "ADDTailoring" . ?sb kerml:ownedFeature?/kerml:ownedImport ?d4 . ?d4 a sysml:MembershipExpose ; kerml:imports ?f .
  ?sa kerml:declaredName ?an ; kerml:declaredShortName ?aid . ?sb kerml:declaredName ?bn ; kerml:declaredShortName ?bid .
  BIND(IF(?aid = "SA-C", "C&PNT", IF(?aid = "SA-I", "ISRU", IF(?aid = "SA-A", "Autonomy & Robotics", IF(?aid = "SA-D", "Data", REPLACE(?an, " Systems$", ""))))) AS ?a) BIND(IF(?bid = "SA-C", "C&PNT", IF(?bid = "SA-I", "ISRU", IF(?bid = "SA-A", "Autonomy & Robotics", IF(?bid = "SA-D", "Data", REPLACE(?bn, " Systems$", ""))))) AS ?b)
  BIND(CONCAT(?a, " use cases") AS ?useCases) BIND(CONCAT(?b, " functions") AS ?functions)
}
GROUP BY ?useCases ?functions
ORDER BY ?useCases ?functions
```

```query
title: Functions needed per phase
description: How many functions of each sub-architecture are needed in each Moon Base phase.
show: grid
rows: subarch
columns: phase
value: functions
order: PH-1, PH-2, PH-3, PH-B
SELECT ?subarch ?phase (COUNT(DISTINCT ?f) AS ?functions) WHERE {
  ?p kerml:typedBy ?k_p . ?k_p kerml:declaredName "MoonBasePhase" . ?tl_p kerml:ownedMember ?k_p ; kerml:declaredName "ADDTailoring" .
  ?p kerml:declaredShortName ?phase .
  ?p kerml:ownedFeature ?d1 . ?d1 a sysml:Perform ; kerml:typedBy ?f .
  ?f kerml:specializes ?k_f . ?k_f kerml:declaredName "ArchFunction" . ?tl_f kerml:ownedMember ?k_f ; kerml:declaredName "ADDTailoring" .
  ?sa kerml:typedBy ?k_sa . ?k_sa kerml:declaredName "SubArchitecture" . ?tl_sa kerml:ownedMember ?k_sa ; kerml:declaredName "ADDTailoring" . ?sa kerml:ownedFeature?/kerml:ownedImport ?d2 . ?d2 a sysml:MembershipExpose ; kerml:imports ?f .
  ?sa kerml:declaredShortName ?subarch .
}
GROUP BY ?subarch ?phase
ORDER BY ?subarch ?phase
```

```query
show: grid
title: Allocation to the logical architecture
description: How many functions are allocated to each element class in each Moon Base phase: functions of every sub-architecture, or of the one chosen.
rows: class
columns: phase
value: functions
switch: subarch
order: PH-1, PH-2, PH-3, PH-B
SELECT ?class ?phase ?subarch (COUNT(DISTINCT ?f) AS ?functions) WHERE {
  ?pk_d kerml:ownedFeature ?d ; kerml:typedBy/kerml:declaredName "MoonBasePhase" ; kerml:declaredShortName ?phase .
  ?d a sysml:Allocation ; kerml:ownedEnd ?d_0, ?d_1 . ?d_0 kerml:index 0 ; kerml:references ?f . ?d_1 kerml:index 1 ; kerml:references ?c .
  ?c kerml:specializes ?k_c . ?k_c kerml:declaredName "ElementClass" . ?tl_c kerml:ownedMember ?k_c ; kerml:declaredName "ADDTailoring" . ?c kerml:declaredShortName ?class .
  ?sa kerml:typedBy ?k_sa . ?k_sa kerml:declaredName "SubArchitecture" . ?tl_sa kerml:ownedMember ?k_sa ; kerml:declaredName "ADDTailoring" . ?sa kerml:ownedFeature?/kerml:ownedImport ?d2 . ?d2 a sysml:MembershipExpose ; kerml:imports ?f .
  ?sa kerml:declaredName ?san ; kerml:declaredShortName ?said .
  BIND(IF(?said = "SA-C", "C&PNT", IF(?said = "SA-I", "ISRU", IF(?said = "SA-A", "Autonomy & Robotics", IF(?said = "SA-D", "Data", REPLACE(?san, " Systems$", ""))))) AS ?short)
  VALUES ?scope { "one" "all" }
  BIND(IF(?scope = "all", "", ?short) AS ?subarch)
}
GROUP BY ?scope ?class ?phase ?subarch
ORDER BY DESC(?scope) ?class ?phase
```

```query
title: Requirements allocation sheet
switch: phase
order: PH-1, PH-2, PH-3, PH-B
description: The connection between allocated functions and the physical system: every function, in every Moon Base phase it is needed, with the element classes and elements it is allocated to. Rows with no element are unallocated functions.
SELECT ?function ?subarch ?phase ?elementClasses ?elements WHERE { {
SELECT ?function ?subarch ?phase (GROUP_CONCAT(DISTINCT ?ec; SEPARATOR=", ") AS ?ecs) (GROUP_CONCAT(DISTINCT ?el; SEPARATOR=", ") AS ?els) WHERE {
  ?p kerml:typedBy ?k_p . ?k_p kerml:declaredName "MoonBasePhase" . ?tl_p kerml:ownedMember ?k_p ; kerml:declaredName "ADDTailoring" .
  ?p kerml:declaredShortName ?phase .
  ?p kerml:ownedFeature ?d1 . ?d1 a sysml:Perform ; kerml:typedBy ?f .
  ?f kerml:specializes ?k_f . ?k_f kerml:declaredName "ArchFunction" . ?tl_f kerml:ownedMember ?k_f ; kerml:declaredName "ADDTailoring" .
  ?f kerml:declaredShortName ?function .
  ?sa kerml:typedBy ?k_sa . ?k_sa kerml:declaredName "SubArchitecture" . ?tl_sa kerml:ownedMember ?k_sa ; kerml:declaredName "ADDTailoring" . ?sa kerml:ownedFeature?/kerml:ownedImport ?d0 . ?d0 a sysml:MembershipExpose ; kerml:imports ?f . ?sa kerml:declaredShortName ?subarch .
  OPTIONAL {
    ?pk_d2 kerml:ownedFeature ?d2 ; kerml:typedBy/kerml:declaredName "MoonBasePhase" ; kerml:declaredShortName ?phase2 . FILTER(?phase2 = ?phase)
    ?d2 a sysml:Allocation ; kerml:ownedEnd ?d2_0, ?d2_1 . ?d2_0 kerml:index 0 ; kerml:references ?f . ?d2_1 kerml:index 1 ; kerml:references ?c . ?c kerml:specializes ?k_c . ?k_c kerml:declaredName "ElementClass" . ?tl_c kerml:ownedMember ?k_c ; kerml:declaredName "ADDTailoring" . ?c kerml:declaredShortName ?ec .
  }
  OPTIONAL {
    ?pk_d3 kerml:ownedFeature ?d3 ; kerml:typedBy/kerml:declaredName "MoonBasePhase" ; kerml:declaredShortName ?phase3 . FILTER(?phase3 = ?phase)
    ?d3 a sysml:Allocation ; kerml:ownedEnd ?d3_0, ?d3_1 . ?d3_0 kerml:index 0 ; kerml:references ?f . ?d3_1 kerml:index 1 ; kerml:references ?e . ?tl_e kerml:declaredName "ADDTailoring" ; kerml:ownedMember ?k_e . VALUES ?kn_e { "Element" "ElementConfiguration" } ?k_e kerml:declaredName ?kn_e . ?e kerml:specializes ?k_e . ?e kerml:declaredShortName ?el .
  }
}
GROUP BY ?function ?subarch ?phase
}
  BIND(IF(COALESCE(?ecs, "") = "", "—", ?ecs) AS ?elementClasses) BIND(IF(COALESCE(?els, "") = "", "Unallocated", ?els) AS ?elements)
}
ORDER BY ?function ?phase
```

```query
title: Decomposition checks
show: checks
label: check
detail: description
SELECT ?check ?description ?total ?passing WHERE {
  {
    BIND(1 AS ?order) BIND("Lunar objectives satisfied by a use case" AS ?check) BIND("Every objective that applies to the Moon is satisfied by at least one use case (the decomposition covers the Moon only)." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:typedBy ?k_x . ?k_x kerml:declaredName "ExplorationObjective" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" . ?x kerml:ownedFeature ?df . FILTER(eval:name(?df) = "destinations" && CONTAINS(STR(eval:value(?df)), "Moon"))
      OPTIONAL { ?d a sysml:Satisfy ; sysml:satisfiedRequirement ?x . ?u kerml:ownedMember ?d . BIND(?x AS ?ok) }
    }
    }
  }
  UNION
  {
    BIND(2 AS ?order) BIND("All objectives satisfied by a use case" AS ?check) BIND("Every objective is satisfied by at least one use case." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:typedBy ?k_x . ?k_x kerml:declaredName "ExplorationObjective" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
      OPTIONAL { ?d a sysml:Satisfy ; sysml:satisfiedRequirement ?x . ?u kerml:ownedMember ?d . BIND(?x AS ?ok) }
    }
    }
  }
  UNION
  {
    BIND(3 AS ?order) BIND("Use cases satisfy an objective" AS ?check) BIND("Every use case traces up to at least one objective." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:specializes ?k_x . ?k_x kerml:declaredName "UseCase" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
      OPTIONAL { ?d a sysml:Satisfy ; sysml:satisfiedRequirement ?o . ?x kerml:ownedMember ?d . BIND(?x AS ?ok) }
    }
    }
  }
  UNION
  {
    BIND(4 AS ?order) BIND("Use cases perform a function" AS ?check) BIND("Every use case is decomposed into at least one function." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:specializes ?k_x . ?k_x kerml:declaredName "UseCase" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
      OPTIONAL { ?d a sysml:Perform ; kerml:typedBy ?f . ?x kerml:ownedMember ?d . BIND(?x AS ?ok) }
    }
    }
  }
  UNION
  {
    BIND(5 AS ?order) BIND("Functions performed by a use case" AS ?check) BIND("Every function traces up to at least one use case." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:specializes ?k_x . ?k_x kerml:declaredName "ArchFunction" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
      OPTIONAL { ?d a sysml:Perform ; kerml:typedBy ?x . ?u a sysml:UseCaseDef ; kerml:ownedMember ?d . BIND(?x AS ?ok) }
    }
    }
  }
  UNION
  {
    BIND(6 AS ?order) BIND("Functions mapped to a phase" AS ?check) BIND("Every function is needed in at least one Moon Base phase." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:specializes ?k_x . ?k_x kerml:declaredName "ArchFunction" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
      OPTIONAL { ?p kerml:ownedFeature ?d . ?d a sysml:Perform ; kerml:typedBy ?x . ?p kerml:typedBy ?k_p . ?k_p kerml:declaredName "MoonBasePhase" . ?tl_p kerml:ownedMember ?k_p ; kerml:declaredName "ADDTailoring" . BIND(?x AS ?ok) }
    }
    }
  }
}
ORDER BY ?order
```
