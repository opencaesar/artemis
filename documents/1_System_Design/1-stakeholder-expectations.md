# Stakeholder Expectations

Who has a stake in the architecture and what they expect of it: the strategy that guides it, the needs, goals and objectives (NGOs) that capture what is expected, the objectives of each campaign, and the success criteria that measure them. How the architecture is operated to meet them is the [Concept of Operations](./2-concept-of-operations.md).

## Stakeholders

```query
title: Stakeholders
description: The parties engaging with the architecture, as the ADD names them.
SELECT ?stakeholder ?role WHERE {
  ?s kerml:typedBy/kerml:declaredName "ArchStakeholder" ; kerml:declaredShortName ?stakeholder .
  FILTER NOT EXISTS { ?_concern sysml:stakeholder ?s }
  OPTIONAL { ?s kerml:ownedMember ?_x . ?_x a kerml:Doc ; kerml:body ?role }
}
ORDER BY ?stakeholder
```

## Strategy

```query
title: Value pillars and recurring tenets
description: The pillars of the exploration value proposition, and the tenets that guide how every objective is pursued.
SELECT ?kind ?item ?statement WHERE {
  ?x kerml:typedBy/kerml:declaredName ?kind0 ; kerml:declaredShortName ?item .
  VALUES (?kind0 ?kind) { ("ValuePillar" "Value pillar") ("RecurringTenet" "Recurring tenet") }
  OPTIONAL { ?x kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?statement }
}
ORDER BY DESC(?kind) ?item
```

```query
title: Moon Base strategic principles
description: The principles the Moon Base strategy follows.
SELECT ?principle ?statement WHERE {
  ?p kerml:typedBy/kerml:declaredName "StrategicPrinciple" ; kerml:declaredShortName ?principle .
  OPTIONAL { ?p kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?statement }
} ORDER BY ?principle
```

```query
show: tree
title: Key enablers and strategic thrusts
description: The three key architecture enablers (mass to the surface, power and volume) and the thrusts that pursue each, with their emphases.
levels: enabler, thrust, emphasis
SELECT ?enabler ?thrust ?emphasis WHERE {
  ?t kerml:typedBy/kerml:declaredName "StrategicThrust" ; kerml:declaredShortName ?thrust .
  FILTER NOT EXISTS { ?_p kerml:ownedFeature ?t . ?_p kerml:typedBy/kerml:declaredName "StrategicThrust" }
  OPTIONAL { ?t kerml:ownedFeature ?b . ?b kerml:typedBy/kerml:declaredName "StrategicThrust" ; kerml:declaredShortName ?emphasis }
  OPTIONAL { ?k kerml:typedBy/kerml:declaredName "KeyEnabler" ; kerml:declaredShortName ?enabler ; kerml:declaredName ?en . ?t kerml:declaredName ?tn . FILTER(STRSTARTS(LCASE(?tn), LCASE(?en)) || STRSTARTS(LCASE(?en), LCASE(?tn))) }
} ORDER BY ?thrust ?emphasis
```

```query
title: Programmatic considerations
description: What shapes the campaign beyond engineering.
SELECT ?consideration ?description WHERE {
  ?p kerml:typedBy/kerml:declaredName "ProgrammaticConsideration" ; kerml:declaredShortName ?consideration .
  OPTIONAL { ?p kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?description }
} ORDER BY ?consideration
```

## Needs, goals and objectives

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
title: Campaign objectives
description: Objectives of the Artemis and Humans to Mars campaigns, in addition to the agency objectives above.
SELECT ?objective ?campaign ?statement WHERE {
  ?o kerml:typedBy/kerml:declaredName "MissionObjective" ; kerml:declaredShortName ?objective .
  ?o kerml:ownedMember ?md . ?md kerml:typedBy/kerml:declaredName "Source" ; kerml:ownedFeature ?f . FILTER(eval:name(?f) = "document")
  BIND(IF(CONTAINS(STR(eval:value(?f)), "Mars"), "Humans to Mars", "Artemis") AS ?campaign)
  OPTIONAL { ?o kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?statement }
} ORDER BY ?campaign ?objective
```

```query
title: Mars science priorities
description: The National Academies' ranked science priorities for the first human missions to Mars, which the Mars campaign draws on.
SELECT ?rank ?priority ?statement WHERE {
  ?p kerml:typedBy/kerml:declaredName "SciencePriority" ; kerml:declaredShortName ?priority .
  OPTIONAL { ?p kerml:ownedFeature ?a . FILTER(eval:name(?a) = "rank") BIND(eval:value(?a) AS ?rank) }
  OPTIONAL { ?p kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?statement }
} ORDER BY ?rank ?priority
```

## Success criteria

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
title: Success criteria in detail
description: Each phase objective's success criteria, sentence by sentence.
SELECT ?objective ?criterion ?statement WHERE {
  ?p kerml:typedBy/kerml:declaredName "SuccessCriterionPart" ; kerml:declaredShortName ?criterion .
  ?sc kerml:ownedFeature ?p . ?o kerml:ownedFeature ?sc . ?o kerml:declaredShortName ?objective .
  OPTIONAL { ?p kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?statement }
}
ORDER BY ?objective ?criterion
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
