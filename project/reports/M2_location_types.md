# M2 Task 5 — Location type changes and ranking comparisons

**Project:** Analyzing Traffic Collisions and Road Safety in Edmonton (DATA 220, Team 3)
**Purpose:** document the location type change and the decision for comparing rankings across years.
**Data snapshot:** City of Edmonton Open Data API, dataset `mf6n-s5ts` (Top Collision Locations).

---

## 1. What changed

The Top Collision Locations dataset changes its `location_type` values starting in 2022.

| Years          | Location type values in the data                        |
|----------------|---------------------------------------------------------|
| 2019–2021      | `Intersection` (or `INTERSECTION`), `Midblock`          |
| 2022–2023      | `INTERSECTION`, `MID AVENUE`, `MID STREET`, `SOUTH OF INTERSECTION` |

**[VERIFIED]** From the raw API data (`data/sample/locations/page_001.json`):
- 2019–2021: 52–54 Intersection rows, 0 MID AVENUE/MID STREET rows, 0–77 `Midblock` rows.
- 2022–2023: 0 Intersection rows, 0 Midblock rows, 28–55 `INTERSECTION` rows, 23–38 `MID AVENUE` rows, 13–23 `MID STREET` rows, 1 `SOUTH OF INTERSECTION` row.

The City split the published category names in 2022 into `MID AVENUE`, `MID STREET`, and also added `SOUTH OF INTERSECTION`. The data, however, show that the **midblock ranking remains a combined ranking across these split labels**: ranks repeat across MID AVENUE and MID STREET and continue the same ranked list, rather than restarting as a separate rank sequence for each label. The intersection ranking is separate and restarts in 2022.

---

## 2. Cleaning decision

In `03_transform.R` and `04_validate.R` we standardize all values with `standardize_text(case = "title")`, producing the labels `Intersection`, `Midblock`, `Mid Street`, `Mid Avenue`, `South Of Intersection`.

**Decision:** We keep the cleaned labels as-is in the processed table, while recognizing that they are subtypes within one combined midblock ranking. We do **not** use the split labels as independent midblock rank sequences. For Q1, the safest comparison is to treat `Midblock`/`Mid Avenue`/`Mid Street`/`South Of Intersection` as non-intersection location rows that belong to the combined midblock list.

---

## 3. Ranking comparison decision (for Q1)

**Problem:** Intersections and midblock locations use separate rankings. The 2022 split changed midblock labels, but the post-2022 midblock rows appear in a combined rank sequence across MID AVENUE and MID STREET.

**Decision for Q1:** We compare rankings **within intersections** and **within the combined midblock list**.

- **Intersection vs Intersection:** valid comparison across all years (after standardizing `Intersection`/`INTERSECTION`/`Midblock` to their cleaned forms). In 2019–2021 only the `Intersection` category exists; in 2022–2023 only `INTERSECTION` exists. After standardizing both to `Intersection`, the ranks are comparable within that category.
- **Midblock across 2021 and 2022+:** use the combined midblock list for 2022–2023. Do not treat MID AVENUE and MID STREET as separate rankings, because rank values and duplicate ranks show they share one rank sequence. Preserve the original cleaned subtype for display but group them together for the post-2022 midblock leader.
- **Summary ranking across intersections and midblocks:** not meaningful as one combined location list, because the two lists answer different road configurations and are reported on separate scales.

**How Q1 handles it in practice:**
1. Filter to `Intersection` rows for the intersection cross-year comparison.
2. Treat every non-intersection post-2022 subtype as part of the combined midblock ranking.
3. Do not merge intersections and midblocks into one ranked list.
4. Document the change explicitly in any text describing the results.

---

## 4. Why this matters

If we naively combined intersections and midblocks into one ranked list:
- A road segment ranked #3 in the midblock list would appear beside an intersection ranked #3 in a separate ranking, even though the lists do not share a consistent denominator.
- A reader could mistake a change in published location labels for a change in the underlying road environment.

By comparing within categories, we avoid misleading readers about location-level changes that are actually just **labeling changes**, not real changes in collision patterns.

---

## 5. Limitations

- `SOUTH OF INTERSECTION` (1 row, 2022) has no predecessor in 2019–2021, so it cannot be compared to earlier years.
- The City's reason for splitting `Midblock` into `MID AVENUE` and `MID STREET` is not documented in the dataset metadata.
- The top-50 list is not a census -- locations ranked #51+ are never visible, so a location could drop out of the list due to a rank restart even if its collision count is unchanged.
