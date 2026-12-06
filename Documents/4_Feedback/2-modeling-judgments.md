# Modeling Judgments

Links between elements that seem to hold but that the source documents do not state. None of them is part of the architecture these pages present; each is listed here so its owners can confirm it, and state it in the sources, or reject it.

```query
show: bars
title: Judgments by basis
description: Whether each judgment is a modeler's, inferred from other information, or a reader's while reading the documents.
SELECT ?basis (COUNT(*) AS ?count) WHERE {
  ?x kerml:typedBy/kerml:declaredName "ModelingJudgment" ; kerml:ownedFeature ?b . FILTER(eval:name(?b) = "basis")
  BIND(REPLACE(STR(eval:value(?b)), "^\"|\"$", "") AS ?basis)
}
GROUP BY ?basis ORDER BY DESC(?count)
```

```query
switch: basis
title: The judgments
description: What each would link, how, and why it seems to hold.
SELECT ?basis ?from ?relationship ?to ?why WHERE {
  ?x kerml:typedBy/kerml:declaredName "ModelingJudgment" .
  ?x kerml:ownedFeature ?b, ?r, ?f, ?t .
  FILTER(eval:name(?b) = "basis" && eval:name(?r) = "relation" && eval:name(?f) = "linkedFrom" && eval:name(?t) = "linkedTo")
  BIND(REPLACE(STR(eval:value(?b)), "^\"|\"$", "") AS ?basis)
  BIND(REPLACE(STR(eval:value(?r)), "^\"|\"$", "") AS ?relationship)
  BIND(REPLACE(STR(eval:value(?f)), "^\"|\"$", "") AS ?from)
  BIND(REPLACE(STR(eval:value(?t)), "^\"|\"$", "") AS ?to)
  OPTIONAL { ?x kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?why }
}
ORDER BY ?basis ?from
```
