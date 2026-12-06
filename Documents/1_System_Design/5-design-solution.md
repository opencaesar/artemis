# Design Solution

The product breakdown structure of elements that realize the logical architecture, with the configurations and vendor designs under each; and the functions no element provides yet. The ADD defines no interfaces between elements, despite tenet RT-7 Interoperability, so none are shown yet: the interface check below counts the elements that have one.

```query
show: tree
title: Product breakdown structure
description: Element classes (logical elements), the elements under each, their configurations, and the vendor design implementations realizing them, numbered as a PBS. A design implementation is tagged with its vendor.
levels: class, element, child
tag: kind
SELECT ?class ?element ?child ?kind WHERE {
  ?c kerml:specializes ?k_c . ?k_c kerml:declaredName "ElementClass" . ?tl_c kerml:ownedMember ?k_c ; kerml:declaredName "ADDTailoring" .
  ?c kerml:declaredShortName ?class .
  OPTIONAL {
    ?e kerml:specializes ?k_e . ?k_e kerml:declaredName "Element" . ?tl_e kerml:ownedMember ?k_e ; kerml:declaredName "ADDTailoring" .
    ?e kerml:specializes ?c ; kerml:declaredShortName ?element .
    OPTIONAL {
      # Its configurations (kinds of it) and the designs realizing it (allocated it).
      { ?tl2 kerml:declaredName "ADDTailoring" ; kerml:ownedMember ?ck . ?ck kerml:declaredName "ElementConfiguration" .
        ?x kerml:specializes ?ck , ?e . BIND("ElementConfiguration" AS ?childKind) }
      UNION
      { ?tl3 kerml:declaredName "ADDTailoring" ; kerml:ownedMember ?dk . ?dk kerml:declaredName "DesignImplementation" .
        ?x kerml:specializes ?dk ; kerml:ownedMember ?_al . ?_al a sysml:Allocation ; kerml:ownedMember ?_end . ?_end kerml:references ?e .
        BIND("DesignImplementation" AS ?childKind) }
      ?x kerml:declaredShortName ?child .
      OPTIONAL { ?x kerml:ownedFeature ?_v . FILTER(eval:name(?_v) = "vendor") BIND(REPLACE(STR(eval:value(?_v)), "^\"|\"$", "") AS ?vendor) }
      BIND(IF(?childKind = "DesignImplementation", COALESCE(?vendor, "design"), "configuration") AS ?kind)
    }
  }
}
ORDER BY ?class ?element ?child
```

```query
show: tree
title: Element classes and how each evolves
description: What each element class provides, and how its capability evolves through Artemis, the Moon Base and Mars.
levels: class, description
SELECT ?class ?description WHERE {
  ?c kerml:specializes/kerml:declaredName "ElementClass" ; kerml:declaredShortName ?class ; kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?description .
} ORDER BY ?class
```


```query
show: bars
title: Unallocated functions by phase
description: Functions needed in a phase that no element provides there: capability gaps open to new elements or partners, split by whether they are declared unallocated.
label: phase
value: functions
series: declaration
colors: Declared unallocated = s2, Not declared = s1
sort: none
SELECT ?phase ?declaration (COUNT(*) AS ?functions) WHERE {
  {
  SELECT ?function ?subarch ?phase ?declared WHERE {
    ?p kerml:typedBy ?k_p . ?k_p kerml:declaredName "MoonBasePhase" . ?tl_p kerml:ownedMember ?k_p ; kerml:declaredName "ADDTailoring" .
    ?p kerml:declaredShortName ?phase .
    ?p kerml:ownedFeature ?d1 . ?d1 a sysml:Perform ; kerml:typedBy ?f .
    ?f kerml:specializes ?k_f . ?k_f kerml:declaredName "ArchFunction" . ?tl_f kerml:ownedMember ?k_f ; kerml:declaredName "ADDTailoring" .
    MINUS { SELECT ?f ?phase WHERE {
        ?pk_da kerml:ownedFeature ?da ; kerml:typedBy/kerml:declaredName "MoonBasePhase" ; kerml:declaredShortName ?phase .
        ?da a sysml:Allocation ; kerml:ownedEnd ?da_0, ?da_1 . ?da_0 kerml:index 0 ; kerml:references ?f . ?da_1 kerml:index 1 ; kerml:references ?e .
        ?tl_e kerml:declaredName "ADDTailoring" ; kerml:ownedMember ?k_e . VALUES ?kn_e { "Element" "ElementConfiguration" } ?k_e kerml:declaredName ?kn_e . ?e kerml:specializes ?k_e .
      } }
    ?f kerml:declaredShortName ?function .
    ?sa kerml:typedBy ?k_sa . ?k_sa kerml:declaredName "SubArchitecture" . ?tl_sa kerml:ownedMember ?k_sa ; kerml:declaredName "ADDTailoring" . ?sa kerml:ownedFeature?/kerml:ownedImport ?d0 . ?d0 a sysml:MembershipExpose ; kerml:imports ?f . ?sa kerml:declaredShortName ?subarch .
    OPTIONAL { { ?p kerml:ownedFeature ?d3 . ?d3 a sysml:Perform ; kerml:typedBy ?f ; kerml:ownedMember/kerml:typedBy/kerml:declaredName "DeclaredUnallocated" . } UNION { ?d3 kerml:client ?f ; kerml:supplier ?p ; kerml:ownedMember/kerml:typedBy/kerml:declaredName "DeclaredUnallocated" . } BIND(true AS ?declaredInWorkbook) }
    BIND(COALESCE(?declaredInWorkbook, false) AS ?declared)
  }
  }
  BIND(IF(?declared, "Declared unallocated", "Not declared") AS ?declaration)
}
GROUP BY ?phase ?declaration
ORDER BY ?phase ?declaration
```

```query
title: Unallocated functions
description: Functions needed in a Moon Base phase that are allocated to no element in that phase, and whether they are declared unallocated.
switch: phase
order: PH-1, PH-2, PH-3, PH-B
SELECT ?function ?subarch ?phase ?declared WHERE {
  ?p kerml:typedBy ?k_p . ?k_p kerml:declaredName "MoonBasePhase" . ?tl_p kerml:ownedMember ?k_p ; kerml:declaredName "ADDTailoring" .
  ?p kerml:declaredShortName ?phase .
  ?p kerml:ownedFeature ?d1 . ?d1 a sysml:Perform ; kerml:typedBy ?f .
  ?f kerml:specializes ?k_f . ?k_f kerml:declaredName "ArchFunction" . ?tl_f kerml:ownedMember ?k_f ; kerml:declaredName "ADDTailoring" .
  MINUS { SELECT ?f ?phase WHERE {
      ?pk_da kerml:ownedFeature ?da ; kerml:typedBy/kerml:declaredName "MoonBasePhase" ; kerml:declaredShortName ?phase .
      ?da a sysml:Allocation ; kerml:ownedEnd ?da_0, ?da_1 . ?da_0 kerml:index 0 ; kerml:references ?f . ?da_1 kerml:index 1 ; kerml:references ?e .
      ?tl_e kerml:declaredName "ADDTailoring" ; kerml:ownedMember ?k_e . VALUES ?kn_e { "Element" "ElementConfiguration" } ?k_e kerml:declaredName ?kn_e . ?e kerml:specializes ?k_e .
    } }
  ?f kerml:declaredShortName ?function .
  ?sa kerml:typedBy ?k_sa . ?k_sa kerml:declaredName "SubArchitecture" . ?tl_sa kerml:ownedMember ?k_sa ; kerml:declaredName "ADDTailoring" . ?sa kerml:ownedFeature?/kerml:ownedImport ?d0 . ?d0 a sysml:MembershipExpose ; kerml:imports ?f . ?sa kerml:declaredShortName ?subarch .
  OPTIONAL { { ?p kerml:ownedFeature ?d3 . ?d3 a sysml:Perform ; kerml:typedBy ?f ; kerml:ownedMember/kerml:typedBy/kerml:declaredName "DeclaredUnallocated" . } UNION { ?d3 kerml:client ?f ; kerml:supplier ?p ; kerml:ownedMember/kerml:typedBy/kerml:declaredName "DeclaredUnallocated" . } BIND(true AS ?declaredInWorkbook) }
  BIND(COALESCE(?declaredInWorkbook, false) AS ?declared)
}
ORDER BY ?phase ?function
```

```query
title: Allocation and interface checks
show: checks
label: check
detail: description
SELECT ?check ?description ?total ?passing WHERE {
  {
    BIND(1 AS ?order) BIND("Functions allocated wherever needed" AS ?check) BIND("Every function is allocated to an element in every Moon Base phase it is needed in." AS ?description)
    {
    SELECT ?total ((?total - ?failing) AS ?passing) WHERE {
      { SELECT (COUNT(DISTINCT ?f) AS ?total) WHERE { ?p kerml:typedBy ?k_p . ?k_p kerml:declaredName "MoonBasePhase" . ?tl_p kerml:ownedMember ?k_p ; kerml:declaredName "ADDTailoring" .
      ?p kerml:declaredShortName ?phase .
      ?p kerml:ownedFeature ?d1 . ?d1 a sysml:Perform ; kerml:typedBy ?f .
      ?f kerml:specializes ?k_f . ?k_f kerml:declaredName "ArchFunction" . ?tl_f kerml:ownedMember ?k_f ; kerml:declaredName "ADDTailoring" . } }
      { SELECT (COUNT(DISTINCT ?f) AS ?failing) WHERE { ?p kerml:typedBy ?k_p . ?k_p kerml:declaredName "MoonBasePhase" . ?tl_p kerml:ownedMember ?k_p ; kerml:declaredName "ADDTailoring" .
      ?p kerml:declaredShortName ?phase .
      ?p kerml:ownedFeature ?d1 . ?d1 a sysml:Perform ; kerml:typedBy ?f .
      ?f kerml:specializes ?k_f . ?k_f kerml:declaredName "ArchFunction" . ?tl_f kerml:ownedMember ?k_f ; kerml:declaredName "ADDTailoring" . MINUS { SELECT ?f ?phase WHERE {
          ?pk_da kerml:ownedFeature ?da ; kerml:typedBy/kerml:declaredName "MoonBasePhase" ; kerml:declaredShortName ?phase .
          ?da a sysml:Allocation ; kerml:ownedEnd ?da_0, ?da_1 . ?da_0 kerml:index 0 ; kerml:references ?f . ?da_1 kerml:index 1 ; kerml:references ?e .
          ?tl_e kerml:declaredName "ADDTailoring" ; kerml:ownedMember ?k_e . VALUES ?kn_e { "Element" "ElementConfiguration" } ?k_e kerml:declaredName ?kn_e . ?e kerml:specializes ?k_e .
        } } } }
    }
    }
  }
  UNION
  {
    BIND(2 AS ?order) BIND("Elements with allocated functions" AS ?check) BIND("Every element (or one of its configurations) has at least one allocated function." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:specializes ?k_x . ?k_x kerml:declaredName "Element" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
      OPTIONAL { { ?d a sysml:Allocation ; kerml:ownedEnd ?d_0, ?d_1 . ?d_0 kerml:index 0 ; kerml:references ?f . ?d_1 kerml:index 1 ; kerml:references ?x . } UNION { ?cfg kerml:specializes ?x . ?d5 a sysml:Allocation ; kerml:ownedEnd ?d5_0, ?d5_1 . ?d5_0 kerml:index 0 ; kerml:references ?f . ?d5_1 kerml:index 1 ; kerml:references ?cfg . } BIND(?x AS ?ok) }
    }
    }
  }
  UNION
  {
    BIND(3 AS ?order) BIND("Elements have defined interfaces" AS ?check) BIND("Every element participates in at least one interface." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:specializes ?k_x . ?k_x kerml:declaredName "Element" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
      OPTIONAL { ?i a sysml:Interface ; kerml:connectedTo ?end . ?end kerml:type ?x . BIND(?x AS ?ok) }
    }
    }
  }
}
ORDER BY ?order
```

## Logistics carriers and network services

```query
show: tree
title: Logistics carriers
description: The carrier types logistics are packaged in, and the representative mass allocation of a 2-ton pallet.
levels: carrier, share
SELECT ?carrier ?share ?description WHERE {
  ?c kerml:specializes/kerml:declaredName "LogisticsCarrier" ; kerml:declaredShortName ?carrier .
  OPTIONAL { ?c kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?description }
  OPTIONAL { ?c kerml:ownedFeature ?s . ?s kerml:declaredShortName ?share }
} ORDER BY ?carrier ?share
```

```query
title: Communications and navigation services by stage
description: The services the communications and navigation networks provide, and how they grow.
SELECT ?stage ?element ?description WHERE {
  ?s a sysml:Part ; kerml:declaredShortName ?stage . FILTER(STRSTARTS(?stage, "SS-"))
  OPTIONAL { ?s kerml:typedBy ?e . ?e kerml:declaredShortName ?element }
  OPTIONAL { ?s kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?description }
} ORDER BY ?element ?stage
```
