# Concept of Operations

How the architecture is operated over time: the segments and Moon Base phases it progresses through, the missions it flies, the operational domains that integrate its capabilities, and the vignettes that show them in operation. The step-by-step functional flow of the nominal Artemis mission is in [Logical Decomposition](./4-logical-decomposition.md).

## Segments and phases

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
title: What each Moon Base phase sets out to achieve
description: Each phase's target state, and the site planning factors that apply to it.
SELECT ?phase ?kind ?item ?statement WHERE {
  ?x kerml:typedBy/kerml:declaredName ?k ; kerml:declaredShortName ?item .
  VALUES (?k ?kind) { ("TargetState" "Target state") ("SiteFactor" "Site planning factor") }
  ?dep kerml:client ?x ; kerml:supplier ?p . ?p kerml:declaredShortName ?phase . FILTER(STRSTARTS(?phase, "PH-"))
  OPTIONAL { ?x kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?statement }
}
ORDER BY ?phase DESC(?kind) ?item
```

## Missions

```query
title: Artemis missions
description: The missions flown and the mission types planned, with crew and the elements each flies.
SELECT ?mission ?year ?crewed ?crew ?surfaceCrew (GROUP_CONCAT(DISTINCT ?el; SEPARATOR=", ") AS ?elements) ?description WHERE {
  ?m kerml:typedBy/kerml:declaredName "ArtemisMission" ; kerml:declaredShortName ?mission .
  OPTIONAL { ?m kerml:ownedFeature ?a1 . FILTER(eval:name(?a1) = "year") BIND(eval:value(?a1) AS ?year) }
  OPTIONAL { ?m kerml:ownedFeature ?a2 . FILTER(eval:name(?a2) = "crewed") BIND(IF(eval:value(?a2), "crewed", "uncrewed") AS ?crewed) }
  OPTIONAL { ?m kerml:ownedFeature ?a3 . FILTER(eval:name(?a3) = "crewSize") BIND(eval:value(?a3) AS ?crew) }
  OPTIONAL { ?m kerml:ownedFeature ?a4 . FILTER(eval:name(?a4) = "surfaceCrew") BIND(eval:value(?a4) AS ?surfaceCrew) }
  OPTIONAL { ?m kerml:ownedFeature ?rp . ?rp a sysml:Part ; kerml:isComposite false ; kerml:typedBy ?e . ?e kerml:declaredShortName ?el }
  OPTIONAL { ?m kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?description }
  OPTIONAL { ?m kerml:ownedFeature ?a5 . FILTER(eval:name(?a5) = "order") BIND(eval:value(?a5) AS ?ord) }
}
GROUP BY ?mission ?year ?crewed ?crew ?surfaceCrew ?description ?ord
ORDER BY ?ord ?mission
```

## Operational domains

```query
show: tree
title: Operational domains and what each must address
description: The six integrated operational domains of the Moon Base, each with the considerations, features, needs and dependencies the ADD lists for it.
levels: domain, consideration
SELECT ?domain ?consideration ?statement WHERE {
  ?od kerml:typedBy/kerml:declaredName "OperationalDomain" ; kerml:declaredShortName ?domain ; kerml:ownedMember ?vp .
  ?vp sysml:frame/(kerml:subsets|kerml:references)? ?c . ?c kerml:declaredShortName ?consideration .
  OPTIONAL { ?c kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?statement }
}
ORDER BY ?domain ?consideration
```

## Operational vignettes

```query
show: tree
title: Vignettes, step by step
description: How each domain operates in practice, as the ADD's vignettes describe it, in order.
levels: vignette, step
SELECT ?vignette ?step ?order ?description WHERE {
  ?v kerml:specializes*/kerml:declaredName "OperationalVignette" ; kerml:declaredShortName ?vignette .
  FILTER NOT EXISTS { ?v kerml:declaredName "OperationalVignette" }
  ?v kerml:ownedFeature ?s . ?s kerml:typedBy/kerml:declaredName "ScenarioStep" ; kerml:declaredShortName ?step .
  OPTIONAL { ?s kerml:ownedFeature ?o . FILTER(eval:name(?o) = "order") BIND(eval:value(?o) AS ?order) }
  OPTIONAL { ?s kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?description }
}
ORDER BY ?vignette ?order
```

```query
title: Logistics mission scenarios
description: What a crew needs delivered for each mission scenario.
SELECT ?scenario ?description WHERE {
  ?x kerml:specializes/kerml:declaredName "LogisticsScenario" ; kerml:declaredShortName ?scenario .
  OPTIONAL { ?x kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?description }
}
ORDER BY ?scenario
```

## Utilization

```query
show: tree
title: What the architecture is used for
description: The science investigations, technology demonstrations and outreach the architecture serves at the Moon and at the Moon Base.
levels: campaign, activity, item
SELECT ?campaign ?activity ?item ?statement WHERE {
  ?u kerml:specializes/kerml:declaredName "UtilizationActivity" ; kerml:declaredShortName ?item .
  ?u kerml:ownedFeature ?c . FILTER(eval:name(?c) = "campaign") BIND(REPLACE(STR(eval:value(?c)), "^\"|\"$", "") AS ?campaign)
  ?u kerml:ownedFeature ?a . FILTER(eval:name(?a) = "activity") BIND(REPLACE(STR(eval:value(?a)), "^\"|\"$", "") AS ?activity)
  OPTIONAL { ?u kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?statement }
} ORDER BY ?campaign ?activity ?item
```

## Architecture considerations

```query
title: Architecture considerations
description: How operating at the Moon differs from low Earth orbit, and what that means for the architecture.
SELECT ?consideration ?statement WHERE {
  ?c kerml:typedBy/kerml:declaredName "ArchitectureConsideration" ; kerml:declaredShortName ?consideration .
  OPTIONAL { ?c kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?statement }
} ORDER BY ?consideration
```

## From the Moon to Mars

```query
title: Where the Moon Base reduces risk for Mars
description: The areas in which operating the Moon Base prepares for human missions to Mars.
SELECT ?area ?description WHERE {
  ?a kerml:typedBy/kerml:declaredName "MarsForwardArea" ; kerml:declaredShortName ?area .
  OPTIONAL { ?a kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?description }
} ORDER BY ?area
```

```query
title: Operating at Mars
description: The distances and communication delays that set Mars operations apart.
SELECT ?fact ?description WHERE {
  ?f a sysml:Attribute ; kerml:declaredShortName ?fact . FILTER(STRSTARTS(?fact, "EF-"))
  OPTIONAL { ?f kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?description }
} ORDER BY ?fact
```
