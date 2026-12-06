# Decision Analysis

The Handbook records each decision with the problem, the options and criteria considered, how they were scored, the risks and benefits, and the final decision. The ADD records the outcomes of the Mars definition tasks, without their options, criteria, scores, risks or dissent, and a weighted prioritization of technology gaps.

```query
title: Decision log
description: The outcomes the agency adopted, in the order they were decided.
columns: decided, decision, outcome, review, informs
SELECT ?decided ?decision ?review ?outcome ?informs WHERE {
  ?x kerml:typedBy ?k_x . ?k_x kerml:declaredName "DefinitionTask" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
  ?x kerml:declaredShortName ?decision .
  OPTIONAL { ?d kerml:client ?x ; kerml:supplier ?s ; kerml:ownedMember/kerml:typedBy/kerml:declaredName "Informs" . ?s kerml:declaredShortName ?informs . }
  OPTIONAL { ?x kerml:ownedFeature ?_d . FILTER(eval:name(?_d) = "decided") BIND(REPLACE(STR(eval:value(?_d)), "^\"|\"$", "") AS ?date) }
  OPTIONAL { ?x kerml:ownedFeature ?_r . FILTER(eval:name(?_r) = "review") BIND(REPLACE(STR(eval:value(?_r)), "^\"|\"$", "") AS ?review) }
  OPTIONAL { ?x kerml:ownedMember ?_x . ?_x a kerml:Doc ; kerml:body ?outcome }
  BIND(COALESCE(?date, "undated") AS ?decided)
}
ORDER BY COALESCE(?date, "9999") ?decision
```

```query
show: bars
title: Technology-gap prioritization: gaps by bin
description: Four criteria in descending weight (criticality, urgency, breadth across sub-architectures, and depth of dependence on future definition tasks) give each gap a rating and a bin; bin 1 holds the highest ranks. The per-criterion scores are in the technology-gap spreadsheet, which is not in the sources.
label: bin
value: gaps
sort: none
SELECT ?bin (COUNT(DISTINCT ?g) AS ?gaps) WHERE {
  ?g kerml:typedBy ?k_g . ?k_g kerml:declaredName "TechnologyGap" . ?tl_g kerml:ownedMember ?k_g ; kerml:declaredName "ADDTailoring" .
  ?g kerml:ownedFeature ?_b . FILTER(eval:name(?_b) = "bin") BIND(xsd:integer(eval:value(?_b)) AS ?n) BIND(CONCAT("Bin ", STR(?n)) AS ?bin)
}
GROUP BY ?n ?bin
ORDER BY ?n
```

## Reviews and the studies behind the decisions

```query
title: Architecture Concept Reviews
description: The reviews at which the decisions above were made.
SELECT ?review ?year ?description WHERE {
  ?r kerml:typedBy/kerml:declaredName "ArchitectureReview" ; kerml:declaredShortName ?review .
  OPTIONAL { ?r kerml:ownedFeature ?a . FILTER(eval:name(?a) = "year") BIND(eval:value(?a) AS ?year) }
  OPTIONAL { ?r kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?description }
} ORDER BY ?year
```

```query
title: White papers and studies
description: The white papers and external studies behind the architecture, by year, and the decisions each informs.
SELECT ?year ?paper (GROUP_CONCAT(DISTINCT ?t; SEPARATOR=", ") AS ?informs) ?kind WHERE {
  ?p kerml:typedBy/kerml:declaredName ?k ; kerml:declaredShortName ?paper . VALUES (?k ?kind) { ("WhitePaper" "White paper") ("ExternalStudy" "External study") }
  OPTIONAL { ?p kerml:ownedFeature ?a . FILTER(eval:name(?a) = "year") BIND(eval:value(?a) AS ?year) }
  OPTIONAL { ?dep kerml:ownedMember/kerml:typedBy/kerml:declaredName "Informs" ; kerml:client ?p ; kerml:supplier ?x . ?x kerml:declaredShortName ?t }
}
GROUP BY ?year ?paper ?kind ORDER BY ?year ?paper
```
