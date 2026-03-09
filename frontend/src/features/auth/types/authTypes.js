export const authTypes = {
  user: {
    id: "string",
    email: "string",
    full_name: "string",
    role: "string",
  },
  session: {
    is_authenticated: "boolean",
    token: "string|null",
  },
};
