# Business Central Backend Template for Web, Portal, and App Clients

Build a single integration backend in Business Central that can serve:

- Web applications
- Customer or partner portals
- Mobile or desktop apps

This template gives you a clean request pipeline, centralized response formatting, and extension points for authentication and business logic.

---

## Why This Template

Most external clients need the same backend capabilities:

- A stable API entry point
- Health and configuration endpoints
- Authentication checks
- A consistent JSON response format
- Clear routing to business logic handlers

This project provides that skeleton so you can focus on your domain logic instead of rebuilding boilerplate.

---

## What You Get

### Core Request Pipeline

`App Web Service TPE` (`70250000`) orchestrates every request:

1. Parse incoming request
2. Run unauthenticated handlers (for public endpoints)
3. Run authentication check
4. Run authenticated global handlers
5. Route to feature-specific request handling
6. Return serialized JSON response

### Built-in Endpoint Patterns

Current template includes examples for:

- `HealthCheck` (public)
- `Settings` (compounding multi route)
- `GlobalSettings` (authenticated)

### Parser Separation

- `Request Parser TPE` handles request parsing concerns
- `Response Parser TPE` builds and serializes JSON output

This separation keeps endpoint handlers simple and readable.

### User Source Modeling

`App User Source Type TPE` enum is extensible and ships with:

- Customer
- Contact
- Vendor
- Employee

---

## Architecture Overview

```mermaid
flowchart TD
		A[Incoming Request Text] --> B[Request Parser TPE]
		B --> C[Unauthenticated Handlers]
		C --> D[Authentication Management]
		D --> E[Global Authenticated Handlers]
		E --> F[Feature Request Handlers]
		F --> G[Response Parser TPE]
		G --> H[JSON Response Text]
```
---

## Request/Response Contract (Template)

### Request

The current implementation accepts request input as `Text`.

The parser currently has placeholder extraction logic (`GetFunctionName()`), so this is the first place to adapt to your real contract (JSON payload, query pattern, operation token, etc.).

### Response

Responses are generated through `Response Parser TPE` and returned as serialized JSON text.

Typical fields you can standardize:

- `authenticated`
- `status`
- `code`
- `message`
- `data`

---

## How to Extend

### 1. Implement Real Request Parsing

In `RequestParser.codeunit.al`:

- Parse JSON payload
- Extract operation/function name
- Add helpers for tokens, user ids, tenant identifiers, filters, paging, etc.

### 2. Implement Authentication

In `AppAuthenticationMgmt.codeunit.al`:

- Validate token/key/session
- Resolve external identity to BC user/contact/vendor/employee model
- Set authentication state in response (for example `authenticated = true`)

### 3. Add Handlers

In `AppWebServiceHandlers.codeunit.al`:

- Public endpoints in `UnAuthenticatedHandlers(...)`
- Shared authenticated endpoints in `GlobalHandlers(...)`
- Feature-specific routing in `HandleRequest(...)`

### 4. Add Domain Logic

Create new codeunits for your business operations and call them from handlers.

Keep handlers thin and move heavy logic into dedicated service codeunits.

### 5. Standardize Error Strategy

Use a consistent envelope so all clients (web, portal, mobile) can handle errors uniformly.

## Technical Metadata

- App: `MauiApp`
- Publisher: `TransPerEn` //70249925..70250924
- Runtime: `17.0`
- Application: `28.0.0.0`
- Platform: `1.0.0.0`
- Object range used by this app: `70250000..70250099`

---

## Template Purpose

This template is designed to be the backend foundation for external experiences connected to Business Central.

Use it as a starting point for:

- B2C customer apps
- B2B partner/vendor portals
- Internal service portals
- Cross-platform mobile and desktop clients