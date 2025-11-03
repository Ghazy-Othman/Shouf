from typing import List, Optional
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel, Field
from sentence_transformers import SentenceTransformer
import numpy as np

# To run the app use : uvicorn main:app --reload --port=8080

# ---------- configuration ----------
MODEL_NAME = "all-MiniLM-L6-v2"
DEFAULT_THRESHOLD = 0.65
# -----------------------------------

app = FastAPI(title="Tag Deduplication API")

# Load model at startup
model: Optional[SentenceTransformer] = None


@app.on_event("startup")
def load_model():
    global model
    model = SentenceTransformer(MODEL_NAME)


# ---------- request / response models ----------
class CheckTagRequest(BaseModel):
    existing_tags: List[str] = Field(..., example=[])
    new_tag: str = Field(..., example="phone")
    threshold: Optional[float] = Field(
        None,
        description="Cosine similarity threshold (0..1).",
    )


class MatchInfo(BaseModel):
    tag: str
    score: float


class CheckTagResponse(BaseModel):
    add: bool  # true if the new tag should be added
    matched_tags: List[MatchInfo] = []
    top_match: Optional[MatchInfo] = None
    threshold_used: float


# ---------- helpers ----------
def embed_texts(texts: List[str]) -> np.ndarray:
    """Return L2-normalized embeddings (n, d) as numpy array."""
    if model is None:
        raise RuntimeError("Embedding model is not loaded.")
    emb = model.encode(texts, convert_to_numpy=True)
    norms = np.linalg.norm(emb, axis=1, keepdims=True)
    norms[norms == 0] = 1e-8
    emb = emb / norms
    return emb


# ---------- main endpoint ----------
@app.post("/check-tag", response_model=CheckTagResponse)
def check_tag(req: CheckTagRequest):
    if not req.new_tag:
        raise HTTPException(
            status_code=400, detail="new_tag must be a non-empty string."
        )

    #
    existing_list = [t for t in req.existing_tags if t is not None and t != ""]

    # If no existing tags -> always add
    if len(existing_list) == 0:
        return CheckTagResponse(
            add=True,
            matched_tags=[],
            top_match=None,
            threshold_used=req.threshold or DEFAULT_THRESHOLD,
        )

    # Texts for embedding
    texts_to_embed = existing_list + [req.new_tag]

    # Embed and normalize
    emb = embed_texts(texts_to_embed)
    emb_existing = emb[:-1]  # shape (n_existing, d)
    emb_new = emb[-1].reshape(1, -1)  # shape (1, d)

    # Compute cosine similarities (dot product since embeddings normalized)
    sims = (emb_existing @ emb_new.T).squeeze()  # shape (n_existing,)

    # Build matched list based on threshold
    threshold = req.threshold or DEFAULT_THRESHOLD
    matched = []
    for i, score in enumerate(sims):
        if float(score) >= threshold:
            matched.append(MatchInfo(tag=existing_list[i], score=float(score)))

    # top match info
    top_idx = int(np.argmax(sims))
    top_score = float(sims[top_idx])
    top_tag_display = existing_list[top_idx]
    top_info = MatchInfo(tag=top_tag_display, score=top_score)

    should_add = len(matched) == 0

    return CheckTagResponse(
        add=should_add,
        matched_tags=matched,
        top_match=top_info,
        threshold_used=threshold,
    )


# Test endpoint
@app.get("/test")
def health():
    return {"status": "ok"}
