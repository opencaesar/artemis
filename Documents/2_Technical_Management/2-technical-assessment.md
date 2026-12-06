# Technical Assessment

Technology assessment compares the capabilities the architecture needs with the state of the art, and identifies the information the architecture lacks. The ADD records these as architecture-driven technology gaps and data gaps.

```query
title: How technology gaps are prioritized
description: The four metrics the ADD ranks technology gaps by, in their order of weight, and the method.
SELECT ?metric ?definition WHERE {
  ?k kerml:declaredName "TechnologyGap" . ?tl kerml:declaredName "ADDTailoring" ; kerml:ownedMember ?k .
  ?k kerml:ownedFeature ?a . ?a kerml:declaredName ?n ; kerml:ownedMember ?d . ?d a kerml:Doc ; kerml:body ?text .
  VALUES (?n ?rank) { ("criticality" 1) ("urgency" 2) ("breadth" 3) ("depth" 4) }
  BIND(STRBEFORE(?text, " — ") AS ?metric) BIND(STRAFTER(?text, " — ") AS ?definition)
} ORDER BY ?rank
```

```query
show: scatter
title: Technology gaps by priority
description: Each gap at its overall priority rank (1 = highest) and the sub-architecture view addressing it (by ID), colored by the priority lists (Moon Base, Mars) that include it.
x: priority
y: subarch
label: gap
color: priorityList
colors: Moon Base list = s1, Mars list = s2, Both lists = s3, Neither = neutral
SELECT ?gap ?priority ?bin ?subarch ?priorityList WHERE {
  ?g kerml:typedBy ?k_g . ?k_g kerml:declaredName "TechnologyGap" . ?tl_g kerml:ownedMember ?k_g ; kerml:declaredName "ADDTailoring" .
  ?g kerml:declaredShortName ?gap .
  OPTIONAL { ?sa kerml:ownedMember ?_vp . ?_vp sysml:frame ?_f . ?_f (kerml:subsets|kerml:references) ?g . ?sa kerml:declaredShortName ?subarch . }
  OPTIONAL { ?g kerml:ownedFeature ?_p . FILTER(eval:name(?_p) = "priority") BIND(xsd:integer(eval:value(?_p)) AS ?priority) }
  OPTIONAL { ?g kerml:ownedFeature ?_b . FILTER(eval:name(?_b) = "bin") BIND(xsd:integer(eval:value(?_b)) AS ?bin) }
  OPTIONAL { ?g kerml:ownedFeature ?_l . FILTER(eval:name(?_l) = "priorityLists") BIND(STR(eval:value(?_l)) AS ?lists) }
  BIND(COALESCE(?lists, "") AS ?l)
  BIND(IF(CONTAINS(?l, "Moon Base") && CONTAINS(?l, "Mars"), "Both lists", IF(CONTAINS(?l, "Moon Base"), "Moon Base list", IF(CONTAINS(?l, "Mars"), "Mars list", "Neither"))) AS ?priorityList)
}
ORDER BY ?priority
```

```query
show: tiles
title: Technology readiness
description: The Handbook assesses each technology’s maturity (TRL) and the difficulty of advancing it (AD²). No gap has been scored yet.
SELECT (COUNT(DISTINCT ?g) AS ?technologyGaps) (COUNT(DISTINCT ?rated) AS ?ratedForReadiness) WHERE {
  ?g kerml:typedBy ?k_g . ?k_g kerml:declaredName "TechnologyGap" . ?tl_g kerml:ownedMember ?k_g ; kerml:declaredName "ADDTailoring" .
  OPTIONAL { ?g kerml:ownedFeature ?_r . FILTER(eval:name(?_r) = "trl") BIND(?g AS ?rated) }
}
```

```query
show: bars
title: Information needs: data gaps by tier
description: Data the architecture needs but no existing information provides, by tier (1 = most impactful and urgent) and destination.
label: tier
value: dataGaps
series: destination
colors: Moon = s1, Mars = s2, Moon & Mars = s3, Unspecified = neutral
sort: none
SELECT ?tier ?destination (COUNT(DISTINCT ?g) AS ?dataGaps) WHERE {
  ?g kerml:typedBy ?k_g . ?k_g kerml:declaredName "DataGap" . ?tl_g kerml:ownedMember ?k_g ; kerml:declaredName "ADDTailoring" .
  ?g kerml:ownedFeature ?_t . FILTER(eval:name(?_t) = "tier") BIND(CONCAT("Tier ", STR(xsd:integer(eval:value(?_t)))) AS ?tier)
  OPTIONAL { ?g kerml:ownedFeature ?_d . FILTER(eval:name(?_d) = "destinations") BIND(STR(eval:value(?_d)) AS ?dests) }
  BIND(COALESCE(?dests, "") AS ?d)
  BIND(IF(CONTAINS(?d, "Moon") && CONTAINS(?d, "Mars"), "Moon & Mars", IF(CONTAINS(?d, "Moon"), "Moon", IF(CONTAINS(?d, "Mars"), "Mars", "Unspecified"))) AS ?destination)
}
GROUP BY ?tier ?destination
ORDER BY ?tier ?destination
```

```query
show: bars
title: Data gaps by location
description: How many data gaps call for data collected at each location (a gap can name several).
label: location
value: dataGaps
SELECT ?location (COUNT(DISTINCT ?g) AS ?dataGaps) WHERE {
  VALUES ?location { "Lunar South Pole" "Lunar Surface" "Moon" "Mars Surface" "Mars Atmosphere" "Mars" "Moon And Mars" }
  ?g kerml:typedBy ?k_g . ?k_g kerml:declaredName "DataGap" . ?tl_g kerml:ownedMember ?k_g ; kerml:declaredName "ADDTailoring" .
  ?g kerml:ownedFeature ?_l . FILTER(eval:name(?_l) = "location")
  FILTER(CONTAINS(STR(eval:value(?_l)), CONCAT("\"", ?location, "\"")))
}
GROUP BY ?location
```

```query
show: bars
title: Data gaps by data type
description: How many data gaps call for each kind of data (a gap can name several).
label: dataType
value: dataGaps
SELECT ?dataType (COUNT(DISTINCT ?g) AS ?dataGaps) WHERE {
  VALUES ?dataType { "Direct Sensing" "Direct Monitoring" "Remote Sensing" "Remote Monitoring" "Sample Return" "Post Processing" "Human Assessment" }
  ?g kerml:typedBy ?k_g . ?k_g kerml:declaredName "DataGap" . ?tl_g kerml:ownedMember ?k_g ; kerml:declaredName "ADDTailoring" .
  ?g kerml:ownedFeature ?_l . FILTER(eval:name(?_l) = "dataType")
  FILTER(CONTAINS(STR(eval:value(?_l)), CONCAT("\"", ?dataType, "\"")))
}
GROUP BY ?dataType
```

```query
title: Technology gap check
show: checks
label: check
detail: description
SELECT ?check ?description ?total ?passing WHERE {
  {
    BIND(1 AS ?order) BIND("Technology gaps trace to use cases or functions" AS ?check) BIND("Every technology gap traces to the use cases or functions it was derived from (needs the technology-gap spreadsheet)." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:typedBy ?k_x . ?k_x kerml:declaredName "TechnologyGap" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
      OPTIONAL { ?d kerml:client ?x ; kerml:supplier ?t ; kerml:ownedMember/kerml:typedBy/kerml:declaredName "DerivedFrom" . BIND(?x AS ?ok) }
    }
    }
  }
}
ORDER BY ?order
```
