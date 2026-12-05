# Overview

NASA's Architecture Definition Document (ADD) in SysML v2, organized by the NASA Systems Engineering Handbook's SE engine. Every figure on these pages is the answer to a SPARQL query run live against the validated model.

- System design: [Stakeholder Expectations](./01-stakeholder-expectations.md), [Technical Requirements](./02-technical-requirements.md), [Logical Decomposition](./03-logical-decomposition.md), [Design Solution](./04-design-solution.md)
- Technical management: [Technical Assessment](./05-technical-assessment.md), [Technical Risk](./06-technical-risk.md), [Decision Analysis](./07-decision-analysis.md), [Traceability & Quality](./08-traceability-quality.md)

```query overview-figures
```

```query overview-health
```

```query
show: tree
title: Method coverage
description: Each SE Handbook concept by process, with how many model elements instantiate it and the ADD kinds they belong to. “Not in the ADD” marks a concept the ADD does not supply yet.
levels: process, concept
tag: coverage
sort: none
numbered: false
SELECT ?process ?concept ?instances ?coverage WHERE {
  { SELECT ?process ?section ?concept (GROUP_CONCAT(DISTINCT ?kind; SEPARATOR=", ") AS ?addKinds) (COUNT(DISTINCT ?e) AS ?instances) WHERE {
      ?method kerml:declaredName "SEMethod" ; kerml:ownedMember ?m .
      ?m kerml:declaredName ?concept ; kerml:ownedMember ?md .
      ?md kerml:typedBy/kerml:declaredName "SEProcess" ; kerml:ownedFeature ?pf , ?sf .
      FILTER(eval:name(?pf) = "process" && eval:name(?sf) = "section")
      BIND(REPLACE(STR(eval:value(?pf)), "\"", "") AS ?process) BIND(REPLACE(STR(eval:value(?sf)), "\"", "") AS ?section)
      OPTIONAL {
        ?tailoring kerml:declaredName "ADDTailoring" ; kerml:ownedMember ?k .
        ?k kerml:specializes ?m ; kerml:declaredName ?kind .
        OPTIONAL { ?e (kerml:typedBy|kerml:specializes) ?k FILTER NOT EXISTS { ?_concern sysml:stakeholder ?e } }
      }
  } GROUP BY ?process ?section ?concept }
  VALUES (?process ?step) {
    ("Stakeholder Expectations Definition" 1) ("Technical Requirements Definition" 2) ("Logical Decomposition" 3) ("Design Solution Definition" 4)
    ("Interface Management" 12) ("Technical Risk Management" 13) ("Configuration Management" 14) ("Technical Assessment" 16) ("Decision Analysis" 17)
  }
  BIND(IF(?instances > 0, CONCAT(STR(?instances), IF(?instances = 1, " instance of ", " instances of "), ?addKinds), "Not in the ADD") AS ?coverage)
}
ORDER BY ?step ?section
```
