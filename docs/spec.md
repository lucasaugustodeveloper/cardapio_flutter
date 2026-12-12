# Digital Menu - Technical Specification

## Overview

This document describes the technical specification for the digital menu project, including the main entities, functionalities, and requirements.

## Main Entities

### Product

- **ID**: Unique identifier for the product (UUID).
- **Name**: Name of the product.
- **Description**: Detailed description of the product.
- **Price**: Positive BRL amount exposed by the API as a JSON number with at most two decimal places. Persisted as integer centavos from `1` through `2,147,483,647` centavos (`R$ 21.474.836,47`); zero and negative values are invalid for product creation and updates.
- **Price representation**: Prices are stored and used in calculations as integer centavos to avoid rounding errors from decimal floating-point arithmetic. This storage format does not dictate how a price is displayed: `1630` centavos means `R$ 16,30`, while `163` centavos means `R$ 1,63`. Product responses expose `price` in BRL (for example, `16.3`), which the client can format for display as `R$ 16,30`; order snapshot fields ending in `Cents` remain integer centavos in the API.
- **Category**: Category to which the product belongs.
- **Image**: URL of the product image.
- **Availability**: Indicates whether the product is available for sale (Boolean).

**Current public menu API contract:** `GET /categories` returns each category with its `products`. For public requests, nested products are limited to `available = true` and `deletedAt = null`; each product price is a BRL JSON number. The current API product response does not include an image URL, dietary/allergen tags, or translations, so the current public menu does not display those fields until the API supports them.

### Order

- **ID**: Unique identifier for the order (UUID).
- **Customer**: Reference to the customer who placed the order (optional).
- **Items**: Product references, quantities, and immutable name/price snapshots in integer centavos. Snapshot values describe the item when the order was created; the related product, when included, is the current catalog record.
- **Approval**: Approving staff user ID, role at approval time, and approval timestamp. These fields remain null for orders approved before attribution was introduced.
- **Status**: Status of the order following the workflow:
  - `PENDING_WAITRESS`: Awaiting waiter approval (initial status for client-submitted orders).
  - `SENT_TO_KITCHEN`: Sent to kitchen.
  - `PREPARING`: In preparation.
  - `READY`: Ready for delivery.
  - `DELIVERED`: Delivered to the customer.
  - `CANCELLED`: Cancelled.
- **Notes**: Additional notes (e.g., table number).
- **Subtotal and total**: Persisted as integer centavos. In the current contract, which has no discounts, taxes, or fees, both values are equal to the sum of item line totals. New orders must fit the signed 32-bit integer range; larger totals return `422 Unprocessable Entity` without creating an order.
- **Legacy pricing**: Orders created before snapshot support retain `null` for unknown item snapshots and order totals. The API does not infer historical values from the current product.

### Customer

- **ID**: Unique identifier for the customer.
- **Name**: Name of the customer.
- **Email**: Email address of the customer.
- **Phone**: Phone number of the customer.
- **Address**: Delivery address of the customer.

### Category

- **ID**: Unique identifier for the category.
- **Name**: Name of the category.
- **Description**: Description of the category.

### User (Admin Panel)

- **ID**: Unique identifier for the admin user.
- **Name**: Name of the user.
- **Email**: Unique email for login.
- **Role**: Role-Based Access Control (`OWNER`, `MANAGER`, `WAITER`, or `KITCHEN`).

## Guest Customer Order Tracking

Customers do not need an account or an administrative user record to place or follow an order. The customer receives a credential scoped to the order they created; it is separate from the admin JWT.

### API contract

1. Create an order anonymously with `POST /orders`.
2. Send requested products as `items` entries with `productId` and `quantity`. On success, the response includes the created order and its `items` with `productId`, `quantity`, `productNameSnapshot`, `unitPriceCents`, and `lineTotalCents`, plus `subtotalCents`, `totalCents`, and a unique, unpredictable `trackingToken`. A related `product` may also be present as current catalog data; snapshot fields remain authoritative.
3. The app keeps the tracking token for the current customer session and sends it in the `X-Order-Tracking-Token` header when requesting `GET /orders/{id}/tracking`.
4. The tracking response contains `id`, `status`, `createdAt`, `subtotalCents`, `totalCents`, and `items` with the snapshotted name (`name`), `quantity`, `unitPriceCents`, and `lineTotalCents`. Legacy unknown snapshots and totals are `null`. It does not include administrative actions or fields.
5. Missing, invalid, or mismatched tracking tokens return `404 Not Found`. The token does not authorize order updates, cancellation, order lists, or admin routes.

The tracking token must not be placed in a URL or returned again by the tracking endpoint. An order ID alone is not proof of access.

### Guest order request validation

`POST /orders` requires a JSON body with a non-empty `customerName` and an `items` array containing 1–50 entries. The API trims surrounding whitespace from `customerName` and limits it to 120 characters. Each item must contain a UUID `productId` and an integer `quantity` from 1 through 99. Unknown properties at the body or item level are rejected. Invalid payloads return `400 Bad Request` and create no order or tracking token.

### Table QR ordering

Customers enter dine-in ordering by scanning the table's QR menu link at `/mesa/{token}`. The Android app resolves the token with `GET /tables/resolve/{token}`, displays the returned `{ "label": string }`, then loads `GET /categories` and displays its public products by category. The menu provides category chips and starts or resumes the shared table-order session; group checkout and confirmation follow the endpoints below. Unknown or inactive credentials return `404 Not Found`; the app explains the invalid link and does not load categories. The app keeps this table selected and does not offer manual table selection in this flow.

Each customer joins the table's shared order before adding items. `POST /table-order-sessions` accepts `{ "tableToken": string, "name": string }`; the name is required, trimmed, and limited to 120 characters. Success returns the session state and a participant credential. The participant credential is sent in the `X-Table-Participant-Token` header for `GET /table-order-sessions/{sessionId}`, `POST /table-order-sessions/{sessionId}/items`, `DELETE /table-order-sessions/{sessionId}/items/{itemId}`, `POST /table-order-sessions/{sessionId}/leave`, and `POST /table-order-sessions/{sessionId}/confirm`.

The session view includes the selected table, current participant names, each participant's items, the shared total, and the current revision. The app refreshes this view periodically so changes appear without restarting the app; the exact cadence is a UX decision. `POST .../items` sets a participant's quantity for a product (1–99); each participant can only edit or remove their own items. Joining, leaving, or changing an item advances the revision and clears every confirmation. Leaving removes that participant and their unsubmitted items from the session.

Checkout shows the complete shared order. A confirmation applies to the current revision only. `POST .../confirm` returns `{ "confirmed": true, "order": null }` while any listed participant has not confirmed. The final participant's confirmation creates exactly one table-bound order and returns it; an empty session cannot create an order. Only participants still listed count toward confirmation. `POST /orders` remains the tableless flow and rejects table tokens, table IDs, and table numbers, so it cannot bypass group confirmation. Authorized staff order list/detail responses include the table label, participant names, and item contribution snapshots; guest tracking does not expose table or participant credentials.

Only OWNER and MANAGER can manage tables. `POST /tables` accepts `{ "label": string }` (1–60 characters) and returns the new table with a `menuUrl`; `GET /tables` lists labels and active states without credentials; `PATCH /tables/{id}/deactivate` disables a table; and `PATCH /tables/{id}/qr-token` rotates its QR credential and returns a replacement `menuUrl`. Public table resolution returns only the label, never the credential.

### Unavailable products during order creation

Before creating an order, the API checks that every product referenced by `items` exists, is available, and is not soft-deleted. If one or more products are missing, unavailable, or soft-deleted, the API rejects the entire order with `409 Conflict`; it does not create an order, partial items, or a tracking token.

The error response uses the standard JSON error fields and includes `unavailableProductIds`. This array contains each missing, unavailable, or soft-deleted `productId` from the request once, in the order it first appeared, so the app can identify which products need to be removed or replaced.

Example error response:

```json
{
  "statusCode": 409,
  "message": "One or more products are unavailable",
  "error": "Conflict",
  "unavailableProductIds": [
    "7f8a1b2c-3d4e-5f60-7182-93a4b5c6d7e8",
    "8a9b0c1d-2e3f-4051-8293-a4b5c6d7e8f9"
  ]
}
```

Example tracking request:

```http
GET /orders/3e07.../tracking
X-Order-Tracking-Token: <trackingToken>
```

Example tracking response:

```json
{
  "id": "3e07...",
  "status": "SENT_TO_KITCHEN",
  "createdAt": "2026-11-24T18:30:00.000Z",
  "subtotalCents": 1299,
  "totalCents": 1299,
  "items": [
    { "name": "Hambúrguer", "quantity": 1, "unitPriceCents": 1299, "lineTotalCents": 1299 }
  ]
}
```

All order price fields use integer centavos: `unitPriceCents` is the saved product price per unit, `lineTotalCents` is `unitPriceCents * quantity`, and order subtotal/total are the sum of line totals. New order snapshots are captured transactionally with the availability check. Administrative list/detail responses and guest tracking expose the stored snapshots. For pre-existing orders, `productNameSnapshot`, `unitPriceCents`, `lineTotalCents`, `subtotalCents`, and `totalCents` remain `null`; no current catalog value is copied into historical snapshot fields.

### Admin API separation

Admin sign-in is `POST /auth/login` with JSON `{ "email": string, "password": string }`. It does not require a bearer token. Success returns `200` with `{ "accessToken": string, "tokenType": "Bearer", "expiresIn": number }` and sets a refresh token in an `HttpOnly` cookie scoped to `/auth`; the refresh token is never returned in JSON. `AUTH_COOKIE_SAME_SITE` selects `strict` for same-site deployments or `none` for cross-site deployments; `none` requires HTTPS and the cookie is marked `Secure` in production. Malformed input returns `400`, and unknown email, missing password hash, and wrong password share the same `401` response. Access tokens last 15 minutes. The app sends the access token as Bearer. Refresh tokens rotate on each use, have a 7-day idle lifetime and 30-day absolute lifetime. `POST /auth/refresh` and `POST /auth/logout` require an `Origin` included in `CORS_ORIGINS`; the Android app must provide the environment's allowed value and retain the HttpOnly cookie between requests. Logout revokes the current refresh-token family and clears the cookie. If refresh fails because the session expired, was revoked, or token reuse was detected, the app returns to sign-in. Password hashes are never returned.

| Route or capability | Access |
|---|---|
| `GET /categories`, `GET /products` | Public menu reads |
| `POST /orders` | Public guest order creation |
| `GET /tables/resolve/{token}` | Public resolution of an active table QR credential; returns its label |
| `POST /table-order-sessions`, `GET /table-order-sessions/{id}`, session item/leave/confirm routes | Matching table participant credential in `X-Table-Participant-Token` after joining |
| `GET /tables`, `POST /tables`, `PATCH /tables/{id}/deactivate`, `PATCH /tables/{id}/qr-token` | OWNER or MANAGER |
| `GET /orders/{id}/tracking` | Matching per-order tracking token; read-only |
| `GET /orders`, `GET /orders/{id}` | OWNER/MANAGER: all orders; WAITER: `PENDING_WAITRESS`; KITCHEN: `SENT_TO_KITCHEN` and `PREPARING` |
| `PATCH /orders/{id}/status` to `SENT_TO_KITCHEN` | WAITER, OWNER, or MANAGER; only from `PENDING_WAITRESS` |
| `PATCH /orders/{id}/status` to `PREPARING` | KITCHEN, OWNER, or MANAGER; only from `SENT_TO_KITCHEN` |
| `PATCH /orders/{id}/status` to `READY` | KITCHEN, OWNER, or MANAGER; only from `PREPARING` |
| `PATCH /orders/{id}/status` to `DELIVERED` | WAITER; only from `READY` |
| `PATCH /orders/{id}/status` to `CANCELLED` | WAITER, OWNER, or MANAGER; from `PENDING_WAITRESS`, `SENT_TO_KITCHEN`, `PREPARING`, or `READY` |
| `GET /orders/approvals/summary` | OWNER or MANAGER |
| Category/product create, update, delete | OWNER or MANAGER |

`OWNER` has all capabilities except marking orders delivered, which is reserved for `WAITER`; owners and managers can cancel orders before delivery. `MANAGER` can manage the menu, access all orders, send pending orders to the kitchen, mark orders as preparing and ready, cancel orders before delivery, and read waiter approval counts. `WAITER` sees the shared queue of pending orders, can send them to the kitchen, deliver ready orders, and cancel orders before delivery. `KITCHEN` sees the shared queue of orders sent to the kitchen or being prepared, can mark them as preparing, then mark them ready; a ready order leaves the kitchen queue. List and detail reads enforce the same status filter, and detail requests outside a role's scope return `404`. Orders are not assigned to individual staff users in this version.

An order transition request uses JSON `{ "status": "SENT_TO_KITCHEN" }`, `{ "status": "PREPARING" }`, `{ "status": "READY" }`, `{ "status": "DELIVERED" }`, or `{ "status": "CANCELLED" }` and returns `200` with `{ "id": string, "status": string }`. Missing or unsupported transition targets return `400`; a recognized transition attempted by the wrong role returns `403`; a transition attempted from the wrong current status returns `409`; a missing order returns `404`. The source-status check and update are atomic. Kitchen work follows `SENT_TO_KITCHEN -> PREPARING -> READY`; delivery is allowed only from `READY`; cancellation is allowed only before delivery. When an order first moves to `SENT_TO_KITCHEN`, the API records the actor ID, role snapshot, and timestamp. Later transitions preserve that approval attribution.

`GET /orders/approvals/summary` returns rows `{ "waiterId": string, "waiterName": string, "approvedCount": number }`. Optional ISO 8601 `from` and `to` query parameters filter by approval timestamp with `from` inclusive and `to` exclusive; either boundary can be omitted, and omitting both returns all-time counts. The report includes current waiters with zero approvals and former waiters with recorded approvals in the selected period. Only approvals performed while the actor's role was `WAITER` count; approvals by `OWNER` or `MANAGER` do not. Historical orders with no approval attribution are excluded. Invalid dates or `from >= to` return `400`.

The app uses the roles returned at sign-in: `OWNER`, `MANAGER`, `WAITER`, and `KITCHEN`. The current API has no public account creation or password-reset routes; users receive their accounts through the existing account-provisioning process.

## Main Functionalities

### Product & Category Management

- Add, edit, and remove products and categories.
- Update availability and prices.

Category administration uses `GET /categories` (Bearer token attached when an
admin session exists), `POST /categories` with `{ "name": string }`, and
`PUT /categories/{id}` with `{ "name": string }`. Category names are required;
the API trims surrounding whitespace and returns validation errors as JSON.
Read responses include products; create and update responses return the
category without products. Only OWNER and MANAGER can create or update.

### Order Workflow

- Public digital menu allows clients to place orders.
- Orders start with `PENDING_WAITRESS` status so the waitstaff can review/approve them before sending them to the kitchen (`SENT_TO_KITCHEN`).
- Kitchen staff changes orders from `SENT_TO_KITCHEN` to `PREPARING`, then to `READY`. Waiters can move ready orders to `DELIVERED`; waiters, owners, and managers can cancel orders before delivery.
- The approval report counts each waiter's successful transition into `SENT_TO_KITCHEN` by the approval timestamp.
- Track the full order status lifecycle up to delivery.

### Admin Panel & RBAC

- Authentication for administrative staff.
- Role-based permissions for `OWNER`, `MANAGER`, `WAITER`, and `KITCHEN`, with status-scoped waiter and kitchen order queues.
- Guest customer order tracking uses a per-order read-only credential and never grants administrative access.

## Technical Requirements

### API consumida pelo aplicativo

- A API está pronta e é consumida pelo app Android através dos endpoints descritos nesta especificação.
- Autenticação administrativa usa access token Bearer e refresh cookie conforme o contrato acima.
- Pedidos públicos usam credencial individual de acompanhamento, separada da sessão administrativa.

### Aplicativo Android

- **Framework**: Flutter
- **Linguagem**: Dart
- **Plataforma**: Android (celulares e tablets)
- **Áreas**: cardápio e pedidos do cliente, administração, salão/garçom e cozinha
- **Estado**: Riverpod (`flutter_riverpod`)
- **Navegação**: GoRouter
- **HTTP**: Dio
- **Modelos JSON imutáveis**: Freezed (`freezed_annotation`, `freezed`) com `json_serializable` e `build_runner`
- **Armazenamento seguro de credenciais/tokens**: Flutter Secure Storage
- **UI e análise**: Flutter SDK, `material_ui`, `flutter_lints`
- **Geração**: `dart run build_runner build --delete-conflicting-outputs`

## App implementation

Desenvolver o aplicativo Flutter Android para cliente e operação seguindo os contratos desta especificação.
