# Technical Risk

The Handbook identifies technical risks with their consequence and likelihood and records them as risk statements. The ADD’s data gaps are risk drivers: each states the impact of missing information and how severe it is. Likelihood is not given, so tier (impact and urgency) stands in for it here.

```query
show: grid
title: Risk matrix: consequence × tier
description: Data gaps placed by the worst consequence of their impact drivers and by tier. Choose a cell to narrow the risk register to it.
filter: register
rows: tier
columns: consequence
value: dataGaps
order: Not rated, Minor, Moderate, Major
SELECT ?tier ?consequence (COUNT(DISTINCT ?g) AS ?dataGaps) WHERE {
  ?g kerml:typedBy ?k_g . ?k_g kerml:declaredName "DataGap" . ?tl_g kerml:ownedMember ?k_g ; kerml:declaredName "ADDTailoring" .
  ?g kerml:ownedFeature ?_t . FILTER(eval:name(?_t) = "tier") BIND(CONCAT("Tier ", STR(xsd:integer(eval:value(?_t)))) AS ?tier)
  OPTIONAL { ?g kerml:ownedFeature ?_i . FILTER(eval:name(?_i) = "impactDrivers") BIND(STR(eval:value(?_i)) AS ?imp) }
  BIND(COALESCE(?imp, "") AS ?i)
  BIND(IF(CONTAINS(?i, ": Major"), "Major", IF(CONTAINS(?i, ": Moderate"), "Moderate", IF(CONTAINS(?i, ": Minor"), "Minor", "Not rated"))) AS ?consequence)
}
GROUP BY ?tier ?consequence
ORDER BY ?tier
```

```query
show: grid
title: Need drivers by severity
description: Areas where missing data causes impacts, or where having it brings benefits, by rated severity: each cell counts the data gaps.
rows: driver
columns: rating
value: dataGaps
order: Impact: Minor, Impact: Moderate, Impact: Major, Benefit: Minor, Benefit: Moderate, Benefit: Major
SELECT ?driver ?rating (COUNT(DISTINCT ?g) AS ?dataGaps) WHERE {
  VALUES ?driver { "Architecture Analysis" "Operational Performance" "Resource Exploration" "Risk Characterization" "Scientific Advancement" "Technology Development" }
  VALUES ?severity { "Minor" "Moderate" "Major" }
  VALUES (?attribute ?side) { ("impactDrivers" "Impact") ("benefitDrivers" "Benefit") }
  ?g kerml:typedBy ?k_g . ?k_g kerml:declaredName "DataGap" . ?tl_g kerml:ownedMember ?k_g ; kerml:declaredName "ADDTailoring" .
  ?g kerml:ownedFeature ?_d . FILTER(eval:name(?_d) = ?attribute)
  FILTER(CONTAINS(STR(eval:value(?_d)), CONCAT("\"", ?driver, ": ", ?severity, "\"")))
  BIND(CONCAT(?side, ": ", ?severity) AS ?rating)
}
GROUP BY ?driver ?rating
ORDER BY ?driver
```

```query
title: Risk register
id: register
description: Each data gap as a risk statement: what information is missing, its tier, the worst consequence and the drivers, the stated impact of not having it, and the objectives it enables or supports.
SELECT ?gap ?tier ?consequence ?impactDrivers ?impactStatement ?objectives WHERE {
  { SELECT ?g ?gap (GROUP_CONCAT(DISTINCT ?o; SEPARATOR=", ") AS ?objectives) WHERE {
    ?g kerml:typedBy ?k_g . ?k_g kerml:declaredName "DataGap" . ?tl_g kerml:ownedMember ?k_g ; kerml:declaredName "ADDTailoring" .
    ?g kerml:declaredShortName ?gap .
    OPTIONAL { ?ob sysml:frame ?_f . ?_f kerml:subsets ?g ; kerml:ownedMember/kerml:typedBy/kerml:declaredName ?rel . FILTER(?rel IN ("Enables", "Supports")) ?ob kerml:declaredShortName ?o . }
  } GROUP BY ?g ?gap }
  OPTIONAL { ?g kerml:ownedFeature ?_t . FILTER(eval:name(?_t) = "tier") BIND(xsd:integer(eval:value(?_t)) AS ?n) BIND(CONCAT("Tier ", STR(?n)) AS ?tier) }
  OPTIONAL { ?g kerml:ownedFeature ?_i . FILTER(eval:name(?_i) = "impactDrivers") BIND(STR(eval:value(?_i)) AS ?imp) }
  OPTIONAL { ?g kerml:ownedFeature ?_s . FILTER(eval:name(?_s) = "impactStatement") BIND(REPLACE(STR(eval:value(?_s)), "^\"|\"$", "") AS ?impactStatement) }
  BIND(COALESCE(?imp, "") AS ?i)
  BIND(IF(CONTAINS(?i, ": Major"), "Major", IF(CONTAINS(?i, ": Moderate"), "Moderate", IF(CONTAINS(?i, ": Minor"), "Minor", "Not rated"))) AS ?consequence)
  BIND(REPLACE(?i, "[()\"]", "") AS ?impactDrivers)
}
ORDER BY ?n ?gap
```

```query
title: Data gap check
show: checks
label: check
detail: description
SELECT ?check ?description ?total ?passing WHERE {
  {
    BIND(1 AS ?order) BIND("Data gaps trace to objectives" AS ?check) BIND("Every data gap enables or supports at least one objective." AS ?description)
    {
    SELECT (COUNT(DISTINCT ?x) AS ?total) (COUNT(DISTINCT ?ok) AS ?passing) WHERE {
      ?x kerml:typedBy ?k_x . ?k_x kerml:declaredName "DataGap" . ?tl_x kerml:ownedMember ?k_x ; kerml:declaredName "ADDTailoring" .
      OPTIONAL { ?o sysml:frame ?_f . ?_f kerml:subsets ?x ; kerml:ownedMember/kerml:typedBy/kerml:declaredName ?_r . FILTER(?_r IN ("Enables", "Supports")) BIND(?x AS ?ok) }
    }
    }
  }
}
ORDER BY ?order
```
