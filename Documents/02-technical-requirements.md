# Technical Requirements

The Handbook turns stakeholder expectations into measures: measures of effectiveness (MOEs), the measures of performance (MOPs) derived from them, and the technical performance measures (TPMs) tracked against them. The ADD is a pre-formulation architecture: it states MOEs as success criteria and key performance parameters as sentences; the model reads the quantities in those sentences as measures of performance: attributes of the element class the KPP's operational domain points to, which the KPP has as its subject and constrains. The ADD ties KPPs to domains, not elements, so each subject is an inference. TPMs and "shall" requirements are left to programs.

```query
show: tiles
title: Measures chain: MOE → KPP → MOP → requirement
description: How far down the Handbook’s measures chain the model goes. A zero is a level the ADD does not define.
label: measure
value: instances
SELECT ?measure ?instances WHERE {
  { SELECT ("MOEs: success criteria of phase objectives" AS ?measure) (1 AS ?n) (COUNT(DISTINCT ?e) AS ?instances) WHERE {
      ?e kerml:typedBy ?k . ?k kerml:declaredName "SuccessCriterion" . } }
  UNION { SELECT ("KPPs: operational-domain key performance parameters" AS ?measure) (2 AS ?n) (COUNT(DISTINCT ?e) AS ?instances) WHERE {
      ?e kerml:typedBy ?k . ?k kerml:declaredName "DomainKPP" . } }
  UNION { SELECT ("MOPs: the quantities the KPPs state" AS ?measure) (3 AS ?n) (COUNT(DISTINCT ?e) AS ?instances) WHERE {
      ?e kerml:ownedMember ?_m . ?_m kerml:typedBy ?t . ?t kerml:declaredName "MeasureOfPerformance" . } }
  UNION { SELECT ("Requirements: “shall” statements, derived by programs" AS ?measure) (4 AS ?n) (COUNT(DISTINCT ?e) AS ?instances) WHERE {
      OPTIONAL { ?e kerml:typedBy ?k . ?k kerml:declaredName "TechnicalRequirement" . } } }
}
ORDER BY ?n
```

```query
show: grid
title: Key performance parameters by operational domain
description: What each Moon Base operational domain must be able to do, by phase. Domains are listed in the order they are needed to build the Moon Base.
rows: domain
columns: phase
value: parameter
order: PH-1, PH-2, PH-3
SELECT ?domain ?phase ?kpp ?parameter WHERE {
  ?k kerml:typedBy ?k_k . ?k_k kerml:declaredName "DomainKPP" . ?tl_k kerml:ownedMember ?k_k ; kerml:declaredName "ADDTailoring" .
  ?k kerml:declaredShortName ?kpp .
  ?d1 kerml:client ?k ; kerml:supplier ?od ; kerml:ownedMember/kerml:typedBy/kerml:declaredName "Measures" .
  OPTIONAL { ?od kerml:ownedFeature ?_o . FILTER(eval:name(?_o) = "order") BIND(xsd:integer(eval:value(?_o)) AS ?order) }
  ?od kerml:declaredShortName ?domain .
  OPTIONAL { ?p kerml:ownedMember ?_s2 . ?_s2 a sysml:Satisfy ; sysml:satisfiedRequirement ?k . ?p kerml:declaredShortName ?phase . }
  OPTIONAL { ?k kerml:declaredName ?parameter ; kerml:declaredShortName ?_t_id . FILTER(?parameter != ?_t_id) }
}
ORDER BY ?order ?phase
```
