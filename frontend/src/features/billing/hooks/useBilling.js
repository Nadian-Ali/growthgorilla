import mockBilling from "../data/mockBilling.json";

function useBilling() {
  // Mock accessors keep UI work moving while backend contracts stabilize.
  const getSubscriptions = () => mockBilling.subscriptions;
  const getInvoices = () => mockBilling.invoices;

  return {
    getSubscriptions,
    getInvoices,
  };
}

export default useBilling;
