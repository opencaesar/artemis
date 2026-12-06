# Source Consistency

Where the source documents disagree with each other or with themselves, leave something out, or cite something they do not define: every inconsistency found in the ADD volumes and their supplement workbooks, so each can be corrected at its source. Many of these are found by comparing the same information across documents, which is checked again whenever any of them changes.

```query
show: bars
title: Inconsistencies by kind
description: How many inconsistencies of each kind the documents have.
SELECT ?category (COUNT(*) AS ?count) WHERE {
  ?x kerml:typedBy/kerml:declaredName "SourceDiscrepancy" .
  OPTIONAL { ?x kerml:ownedFeature ?c . FILTER(eval:name(?c) = "category") BIND(REPLACE(STR(eval:value(?c)), "^\"|\"$", "") AS ?cat) }
  BIND(COALESCE(?cat, "Uncategorized") AS ?category)
}
GROUP BY ?category ORDER BY DESC(?count)
```

```query
switch: category
title: The inconsistencies
description: Each inconsistency, the document it is in (or the documents compared), and what is wrong.
SELECT ?category ?discrepancy ?where ?description WHERE {
  ?x kerml:typedBy/kerml:declaredName "SourceDiscrepancy" ; kerml:declaredShortName ?discrepancy .
  OPTIONAL { ?x kerml:ownedFeature ?c . FILTER(eval:name(?c) = "category") BIND(REPLACE(STR(eval:value(?c)), "^\"|\"$", "") AS ?cat) }
  OPTIONAL { ?x kerml:ownedMember ?md . ?md kerml:typedBy/kerml:declaredName "Source" ; kerml:ownedFeature ?f . FILTER(eval:name(?f) = "document") BIND(REPLACE(STR(eval:value(?f)), "^\"|\"$", "") AS ?doc) }
  OPTIONAL { ?x kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?body . ?x kerml:declaredName ?name . FILTER(?body != ?name) }
  BIND(COALESCE(?body, "") AS ?description)
  BIND(COALESCE(?cat, "Uncategorized") AS ?category)
  BIND(IF(!BOUND(?doc) || ?doc = "Model build", "Workbooks and volumes, compared", ?doc) AS ?where)
}
ORDER BY ?category ?discrepancy
```

```query
title: Element presence by phase: do the documents agree?
description: Configuration consistency between the volumes (which Moon Base phases list each element) and the workbook (which phases allocate functions to it). Conflicts are documents that disagree. The cell number is the functions allocated in that phase; Vol 02’s “Phase Three+” is read as Phase 3 and Beyond.
show: grid
rows: element
columns: phase
value: functions
color: state
colors: Both agree = s1, Volumes only = s3, Workbook only (conflict) = s2, Workbook; volumes silent = neutral
order: PH-1, PH-2, PH-3, PH-B
SELECT ?element ?phase ?state ?functions WHERE {
  {
  SELECT ?element ?phase ?inVolumes ?volumesStatePhases ?functions WHERE {
    ?p kerml:typedBy ?k_p . ?k_p kerml:declaredName "MoonBasePhase" . ?tl_p kerml:ownedMember ?k_p ; kerml:declaredName "ADDTailoring" .
    ?p kerml:declaredShortName ?phase .
    ?e kerml:specializes ?k_e . ?k_e kerml:declaredName "Element" . ?tl_e kerml:ownedMember ?k_e ; kerml:declaredName "ADDTailoring" .
    ?e kerml:declaredShortName ?element .
    OPTIONAL { ?p kerml:ownedFeature ?d1 ; kerml:typedBy/kerml:declaredName "MoonBasePhase" . ?d1 a sysml:Part ; kerml:typedBy ?e . BIND(true AS ?active) }
    OPTIONAL { SELECT ?e (COUNT(?d4) AS ?statedPhases) WHERE { ?anyPhase kerml:ownedFeature ?d4 ; kerml:typedBy/kerml:declaredName "MoonBasePhase" . ?d4 a sysml:Part ; kerml:typedBy ?e . } GROUP BY ?e }
    OPTIONAL {
      SELECT ?e ?phase (COUNT(DISTINCT ?f) AS ?allocated) WHERE {
        ?pk_d2 kerml:ownedFeature ?d2 ; kerml:typedBy/kerml:declaredName "MoonBasePhase" ; kerml:declaredShortName ?phase .
        ?d2 a sysml:Allocation ; kerml:ownedEnd ?d2_0, ?d2_1 . ?d2_0 kerml:index 0 ; kerml:references ?f . ?d2_1 kerml:index 1 ; kerml:references ?t .
        { ?t kerml:specializes ?k_t . ?k_t kerml:declaredName "Element" . ?tl_t kerml:ownedMember ?k_t ; kerml:declaredName "ADDTailoring" . BIND(?t AS ?e) } UNION { ?t kerml:specializes ?k_t . ?k_t kerml:declaredName "ElementConfiguration" . ?tl_t kerml:ownedMember ?k_t ; kerml:declaredName "ADDTailoring" . ?t kerml:specializes ?e . }
      } GROUP BY ?e ?phase
    }
    BIND(COALESCE(?active, false) AS ?inVolumes)
    BIND(COALESCE(?statedPhases, 0) > 0 AS ?volumesStatePhases)
    BIND(COALESCE(?allocated, 0) AS ?functions)
  }
  }
  BIND(IF(?inVolumes && ?functions > 0, "Both agree", IF(?inVolumes, "Volumes only", IF(?functions > 0, IF(?volumesStatePhases, "Workbook only (conflict)", "Workbook; volumes silent"), "Absent"))) AS ?state)
  FILTER(?state != "Absent")
}
ORDER BY ?element ?phase
```
