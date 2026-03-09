# Billing Feature

## Feature Description
Billing domain for invoices, subscriptions, and payment-related UI states.

## Components
- `components/Placeholder.jsx`: starter layout for billing UX sketches.

## Hooks
- `hooks/useBilling.js`: mock-first data access for subscriptions and invoices.

## Mock Data Files and Schema
- `data/mockBilling.json`
- Schema:
  - `subscriptions[]`: `id`, `plan_name`, `status`, `price_monthly`
  - `invoices[]`: `id`, `amount`, `currency`, `status`

## Types/Interfaces
- `types/billingTypes.js`: reference shape for billing entities.

## User Flows
- Review plan cards, invoice history, and payment status indicators.
- Iterate billing UX with mock objects before API wiring.

## Backend Requirements
### Endpoints
- `GET /billing/subscriptions`
- `POST /billing/subscriptions`
- `GET /billing/invoices`
- `POST /billing/checkout-session`

### Request/Response Shapes
- Subscription create request: `plan_id`, `payment_method_id`
- Subscription response: `id`, `plan_name`, `status`, `current_period_end`
- Invoice list response: `invoices[]`

### Expected Tables and Fields
- `subscriptions`: `id`, `account_id`, `plan_id`, `status`, `started_at`, `ended_at`
- `invoices`: `id`, `account_id`, `amount`, `currency`, `status`, `issued_at`, `paid_at`
- `payments`: `id`, `invoice_id`, `provider`, `provider_ref`, `status`, `created_at`
