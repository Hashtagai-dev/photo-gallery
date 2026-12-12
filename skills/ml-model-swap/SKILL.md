---
name: ml-model-swap
description: Change or upgrade the search (CLIP) or face model in the photo gallery safely - compare quality on a labelled sample, migrate the vector columns, re-index in the background, and switch without mixing vectors from two models.
---

# Swap an ML model

1. **Evaluate first** on a labelled sample (≥ 200 photos):
   - **search:** 30 queries with the expected results → recall@20;
   - **faces:** 10 known people → precision/recall of the clustering.
   Compare with the current model, and the speed per image on the target CPU.
2. **Schema:** a new table/column for the new vectors (the dimension may change); an HNSW index
   built after the backfill.
3. **Re-index job:**
   - all assets with the new model in the background;
   - the progress in the admin jobs page;
   - the old vectors still serve the searches until done.
4. **Switch:**
   - one setting flips the search to the new column/table;
   - for faces, re-cluster, but **keep the manual assignments** (`source = manual`) and the
     people names by matching the clusters to the old people (majority vote of the faces).
5. **Clean up:** drop the old vectors after a week.
6. Record the evaluation numbers in the release notes.
