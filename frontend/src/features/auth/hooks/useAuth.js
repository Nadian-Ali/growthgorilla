import mockAuth from "../data/mockAuth.json";

function useAuth() {
  // This hook centralizes mock-first auth state for UI prototyping.
  const getCurrentSession = () => mockAuth.session;
  const getUsers = () => mockAuth.users;

  return {
    getCurrentSession,
    getUsers,
  };
}

export default useAuth;
