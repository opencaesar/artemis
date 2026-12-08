# Glossary

The terms the architecture uses, as the ADD defines them, and the quantity descriptors that give its words for amounts ("limited", "moderate", "large") their meaning.

```query
title: Terms
description: Every term the ADD's glossary defines.
SELECT ?term ?definition WHERE {
  ?c a kerml:Comment ; kerml:declaredShortName ?id ; kerml:declaredName ?term ; kerml:body ?definition .
  FILTER(STRSTARTS(?id, "GT-"))
} ORDER BY LCASE(?term)
```

```query
show: tree
title: Quantity descriptors
description: What each descriptor means, for each kind of operation.
levels: context, descriptor
SELECT ?context ?descriptor ?amount WHERE {
  ?e a sysml:EnumDef ; kerml:declaredShortName ?cid ; kerml:declaredName ?context . FILTER(STRSTARTS(?cid, "QD-"))
  ?e kerml:ownedMember ?l . ?l a sysml:Enum ; kerml:declaredName ?descriptor ; kerml:declaredShortName ?lid .
  OPTIONAL { ?l kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?amount }
} ORDER BY ?cid ?lid
```
