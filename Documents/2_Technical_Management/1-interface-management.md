# Interface Management

The interfaces between the architecture's elements and domains: the standards elements are to meet, and the dependencies between operational domains that their interfaces carry. The Handbook's interface management keeps these defined and controlled as elements are developed by different organizations.

```query
title: Interface standards
description: The standards the architecture calls for: power interfaces at the Moon Base, and the communications, navigation and docking interoperability standards.
SELECT ?standard ?statement WHERE {
  ?x kerml:specializes/kerml:declaredName "InterfaceStandard" ; kerml:declaredShortName ?standard .
  OPTIONAL { ?x kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?statement }
}
ORDER BY ?standard
```

```query
show: tree
title: What enables what between domains
description: The dependencies the ADD states between operational domains and their considerations: what must be in place for each.
levels: enabling, enabled
SELECT DISTINCT ?enabling ?enabled WHERE {
  ?dep kerml:ownedMember/kerml:typedBy/kerml:declaredName "Enables" ; kerml:client ?a ; kerml:supplier ?b .
  ?a kerml:declaredShortName ?enabling . ?b kerml:declaredShortName ?enabled .
  { ?a kerml:typedBy/kerml:declaredName ?ka } UNION { ?b kerml:typedBy/kerml:declaredName ?ka }
  FILTER(?ka IN ("OperationalDomain", "DomainConsideration"))
}
ORDER BY ?enabling ?enabled
```
