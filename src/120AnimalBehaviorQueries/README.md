# AnimalBehaviorQueries

Shared behavior queries; callers in several later updates use these routines. They do not constitute an additional class.

| Address | Function | Evidence |
|---|---|---|
| `0x08038EC8` | `AnimalBehaviorQueries_FindNearestEligibleAnimalSlot` | scans slots 46 through 69 for a matching map and eligibility predicate and ranks by squared distance |
| `0x08038F54` | `AnimalBehaviorQueries_IsInDirectionalOverrideRegion` | checks two coordinate regions used to override steering in multiple behavior updates |
