# 003: Search and faces

**Status:** accepted

- **The ML service** (Python, FastAPI, ONNX Runtime):
  - `POST /predict` with the image (the preview, not the original) and the tasks:
    `clip-visual`, `clip-text`, `face-detect+embed`;
  - models downloaded once, cached on disk;
  - CPU by default, CUDA/OpenVINO optional.
- **Content search:**
  - **index:** the preview → the CLIP image embedding (512-d) → `smart_search(asset_id,
    embedding vector(512))` with an HNSW index (cosine);
  - **query:** the text → the CLIP text embedding → the nearest neighbours filtered by the
    owner/visibility + the optional filters (date, place, person, type);
  - a multilingual model if users search in many languages.
- **Faces:**
  - **detect:** boxes + 512-d embeddings in `asset_faces`; minimum score 0.7, minimum size.
  - **cluster** (incremental):
    - a new face → the nearest existing faces within distance 0.5;
    - if ≥ 3 of them belong to one person → assign;
    - otherwise leave unassigned, and a periodic job groups the unassigned faces into new
      people when they form dense groups (≥ 3 faces).
  - **The user's corrections are final:** assign, merge people, remove a face, hide a person.
- **Model changes:** a different model → new vectors (another dimension) → re-run the job;
  never mix vectors from two models.
- **Admin settings:** enable/disable, the models, the thresholds, the concurrency.
