import mockLlms from "../data/mockLlms.json";

function useLlms() {
  // Keep hook output stable so swapping mock data to API calls is low friction.
  const getPrompts = () => mockLlms.prompts;
  const getCompletions = () => mockLlms.completions;
  const getEmbeddings = () => mockLlms.embeddings;

  return {
    getPrompts,
    getCompletions,
    getEmbeddings,
  };
}

export default useLlms;
