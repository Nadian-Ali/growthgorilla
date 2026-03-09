export const billingTypes = {
  subscription: {
    id: "string",
    plan_name: "string",
    status: "string",
    price_monthly: "number",
  },
  invoice: {
    id: "string",
    amount: "number",
    currency: "string",
    status: "string",
  },
};
