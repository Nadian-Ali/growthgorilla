# LLMs Feature

## Feature Description
LLM domain for prompt management, completions, and embeddings-oriented UX.

## Components
- `components/Placeholder.jsx`: starter page area for llms flows.

## Hooks
- `hooks/useLlms.js`: mock-first selectors for prompts, completions, embeddings.

## Mock Data Files and Schema
- `data/mockLlms.json`
- Schema:
  - `prompts[]`: `id`, `title`, `model`, `temperature`
  - `completions[]`: `id`, `prompt_id`, `status`, `output_preview`
  - `embeddings[]`: `id`, `provider`, `dimensions`, `status`

## Types/Interfaces
- `types/llmsTypes.js`: reference shape for llms entities.

## User Flows
- Draft prompt templates and preview completion outputs.
- Visualize embedding job state for data workflows.

## Backend Requirements
### Endpoints
- `GET /llms/prompts`
- `POST /llms/prompts`
- `POST /llms/completions`
- `GET /llms/completions/{id}`
- `POST /llms/embeddings`

### Request/Response Shapes
- Prompt create request: `title`, `content`, `model`, `temperature`
- Completion request: `prompt_id`, `input`
- Completion response: `id`, `status`, `output`, `token_usage`
- Embedding response: `id`, `status`, `dimensions`

### Expected Tables and Fields
- `llm_prompts`: `id`, `title`, `content`, `model`, `temperature`, `created_at`
- `llm_completions`: `id`, `prompt_id`, `input`, `output`, `status`, `token_usage`, `created_at`
- `llm_embeddings`: `id`, `source_ref`, `provider`, `dimensions`, `status`, `created_at`
