# apps/ml

Python FastAPI service, called only by the worker and the API (internal network).

| Endpoint | Does |
|---|---|
| `POST /predict` | multipart image (the preview) + `tasks` → `{ clip?: number[512], faces?: [{ box, score, embedding }] }` |
| `POST /predict/text` | `{ text }` → `{ clip: number[512] }` |
| `GET /health` | Models loaded |

- **Models:** ONNX; downloaded to `/cache` on the first use; the names configured by the admin.
- **Concurrency:** one model session per process; scale by processes.
