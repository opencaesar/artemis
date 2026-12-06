# Definitions

What the architecture definition does not set out to be, and what each field of a technology gap and a data gap record means.

```query
title: Limitations
description: What the architecture definition states it is not.
SELECT ?limitation ?statement WHERE {
  ?g kerml:declaredName "Limitations" ; kerml:ownedMember ?c . ?c a kerml:Comment ; kerml:declaredShortName ?id ; kerml:declaredName ?limitation ; kerml:body ?statement .
} ORDER BY ?id
```

```query
title: Gap record fields
description: What each field of a technology gap and a data gap record holds.
SELECT ?record ?field ?definition WHERE {
  ?k kerml:declaredName ?kind . VALUES (?kind ?record) { ("TechnologyGap" "Technology gap") ("DataGap" "Data gap") }
  ?tl kerml:declaredName "ADDTailoring" ; kerml:ownedMember ?k .
  ?k kerml:ownedFeature ?a . ?a kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?text .
  BIND(STRBEFORE(?text, " — ") AS ?field) BIND(STRAFTER(?text, " — ") AS ?definition)
} ORDER BY ?record ?field
```

```query
title: The gap records
description: Each kind of gap, and its fields that are not values (its identifier, title and links).
SELECT ?record ?description WHERE {
  ?k kerml:declaredName ?kind . VALUES (?kind ?record) { ("TechnologyGap" "Technology gap") ("DataGap" "Data gap") }
  ?tl kerml:declaredName "ADDTailoring" ; kerml:ownedMember ?k . ?k kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?description .
}
```
