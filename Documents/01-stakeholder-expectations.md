# Stakeholder Expectations

Who has a stake in the architecture, the needs, goals and objectives (NGOs) that capture what they expect, the success criteria that measure them, and the mission phases they are achieved in. The concept of operations, step by step, is the functional flow in [Logical Decomposition](./03-logical-decomposition.md).

```query
title: Stakeholders and their concerns
description: Stakeholders named by the ADD, with the recurring tenets modeled as their concerns. The ADD does not link tenets to stakeholders; those links are modeler-asserted.
SELECT ?stakeholder ?role (GROUP_CONCAT(DISTINCT ?concern; SEPARATOR="; ") AS ?concerns) WHERE {
  ?s kerml:typedBy ?k_s . ?k_s kerml:declaredName "ArchStakeholder" . ?tl_s kerml:ownedMember ?k_s ; kerml:declaredName "ADDTailoring" .
  ?s kerml:declaredShortName ?stakeholder . FILTER NOT EXISTS { ?_concern sysml:stakeholder ?s }
  OPTIONAL { ?s kerml:ownedMember ?_x . ?_x a kerml:Doc ; kerml:body ?role }
  OPTIONAL {
    ?t sysml:stakeholder ?_m . ?_m kerml:subsets ?s .
    ?t kerml:declaredShortName ?tenet .
    OPTIONAL { ?t kerml:declaredName ?tenetTitle ; kerml:declaredShortName ?_tt_id . FILTER(?tenetTitle != ?_tt_id) }
    BIND(CONCAT(?tenet, " ", COALESCE(?tenetTitle, "")) AS ?concern)
  }
}
GROUP BY ?stakeholder ?role
ORDER BY ?stakeholder
```

```query
show: tree
title: Needs → goals → objectives
description: The NGO hierarchy as the Handbook defines it: one need, the goals that elaborate it, and the objectives under each goal, each with its destination and how many use cases satisfy it.
levels: need, goal, objective
tag: about
SELECT ?need ?goal ?objective ?destination ?useCases ?about WHERE {
  { SELECT ?need ?goal ?objective ?o (COUNT(DISTINCT ?u) AS ?useCases) WHERE {
    ?o kerml:typedBy ?k_o . ?k_o kerml:declaredName "ExplorationObjective" . ?tl_o kerml:ownedMember ?k_o ; kerml:declaredName "ADDTailoring" .
    ?o kerml:declaredShortName ?objective .
    ?d1 kerml:client ?o ; kerml:supplier ?g ; kerml:ownedMember/kerml:typedBy/kerml:declaredName "Refinement" .
    ?g kerml:declaredShortName ?goal .
    ?d2 kerml:client ?g ; kerml:supplier ?n ; kerml:ownedMember/kerml:typedBy/kerml:declaredName "Refinement" .
    ?n kerml:declaredShortName ?need .
    OPTIONAL { ?d3 a sysml:Satisfy ; sysml:satisfiedRequirement ?o . ?u kerml:ownedMember ?d3 . }
  } GROUP BY ?need ?goal ?objective ?o }
  OPTIONAL { ?o kerml:ownedFeature ?_d . FILTER(eval:name(?_d) = "destinations") BIND(STR(eval:value(?_d)) AS ?dests) }
  BIND(IF(CONTAINS(COALESCE(?dests, ""), "Moon") && CONTAINS(COALESCE(?dests, ""), "Mars"), "Moon & Mars", IF(CONTAINS(COALESCE(?dests, ""), "Moon"), "Moon", IF(CONTAINS(COALESCE(?dests, ""), "Mars"), "Mars", "Unspecified"))) AS ?destination)
  BIND(CONCAT(?destination, " · ", STR(?useCases), IF(?useCases = 1, " use case", " use cases")) AS ?about)
}
ORDER BY ?goal ?objective
```

```query
title: Mission success criteria (measures of effectiveness)
description: Each Moon Base phase objective with the success criteria that define what must be accomplished, and the use cases that satisfy it. Phase 3 objectives are forward work in the ADD.
SELECT ?objective ?label ?phase ?criteria ?useCases WHERE {
  { SELECT ?o ?objective ?phase ?sc (COUNT(DISTINCT ?u) AS ?useCases) WHERE {
    ?o kerml:typedBy ?k_o . ?k_o kerml:declaredName "PhaseObjective" . ?tl_o kerml:ownedMember ?k_o ; kerml:declaredName "ADDTailoring" .
    ?o kerml:declaredShortName ?objective .
    ?p kerml:ownedMember ?_s1 . ?_s1 a sysml:Satisfy ; sysml:satisfiedRequirement ?o .
    ?p kerml:declaredShortName ?phase .
    OPTIONAL { ?o kerml:ownedMember ?sc . ?sc kerml:typedBy ?k_sc . ?k_sc kerml:declaredName "SuccessCriterion" . }
    OPTIONAL { ?d3 a sysml:Satisfy ; sysml:satisfiedRequirement ?o . ?u kerml:ownedMember ?d3 . }
  } GROUP BY ?o ?objective ?phase ?sc }
  OPTIONAL { ?o kerml:ownedFeature ?_l . FILTER(eval:name(?_l) = "label") BIND(REPLACE(STR(eval:value(?_l)), "^\"|\"$", "") AS ?label) }
  OPTIONAL { ?sc kerml:ownedMember ?_x . ?_x a kerml:Doc ; kerml:body ?criteria }
}
ORDER BY ?phase ?objective
```

```query
show: tree
title: Major mission phases
description: The architecture segments, a loose progression of increasingly ambitious activities, and the Moon Base phases, which align with implementing specific systems at the lunar South Pole. The ADD maps them to each other only loosely.
levels: timeline, phase
sort: none
numbered: false
SELECT ?timeline ?phase WHERE {
  VALUES (?kind ?timeline ?n) { ("Segment" "Architecture segments" 1) ("MoonBasePhase" "Moon Base phases" 2) }
  ?p kerml:typedBy ?k_p . ?k_p kerml:declaredName ?kind . ?tl_p kerml:ownedMember ?k_p ; kerml:declaredName "ADDTailoring" .
  ?p kerml:declaredShortName ?phase .
  OPTIONAL { ?p kerml:ownedFeature ?_o . FILTER(eval:name(?_o) = "order") BIND(xsd:integer(eval:value(?_o)) AS ?order) }
}
ORDER BY ?n ?order
```

```query
title: Needs, goals and objectives checks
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
}
ORDER BY ?order
```
