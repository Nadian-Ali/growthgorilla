export const llmsTypes = {
  prompt: {
    id: "string",
    title: "string",
    model: "string",
    temperature: "number",
  },
  completion: {
    id: "string",
    prompt_id: "string",
    status: "string",
    output_preview: "string",
  },
  embedding: {
    id: "string",
    provider: "string",
    dimensions: "number",
    status: "string",
  },
};
