# Overview
- Flutter app targeting the CWA 今明36小時 forecast (`/v1/rest/datastore/F-C0032-001`)
- MVVM + Repository architecture with Dio planned for networking
- Focus on input normalization (city aliases 台／臺) and resilient UI states

# User Stories
- As a commuter, I want to view the 36-hour forecast for my city so I can plan travel.
- As a user entering 台/臺 aliases, I want the app to resolve them so I get results regardless of variant.
- As a user without connectivity, I want informative errors so I know why data is unavailable.
- As a developer, I want clear separation of core, data, domain, and presentation layers to extend features safely.

# Non-Functional Requirements
- Support iOS simulator first while keeping UI responsive (60fps target).
- Maintain modular code with clear dependency boundaries to aid testing.
- Prepare for localization and basic accessibility with future tasks.

# Architecture
- MVVM with repositories mediating between data sources and domain models.
- `core` holds shared utilities and error definitions; `data` owns DTOs, services, repositories, mappers; `domain` keeps pure models and contracts; `presentation` owns viewmodels, state objects, and widgets.
- Dio will handle networking when implemented; services expose async methods returning DTOs for mapping.

# API Contract
- Base URL: `https://opendata.cwa.gov.tw/api/v1/rest/datastore/F-C0032-001`
- Required query params (future work): `Authorization`, normalized `locationName`, optional `sort`.
- Responses include `records.location[]` with `weatherElement` arrays; mapping layer extracts temperature, weather description, and precipitation probability.

# States
- `Loading` while fetching or normalizing input.
- `ContentReady` when data maps correctly to domain models.
- `EmptyResult` when the API returns no matching location.
- `Error` with categories: InvalidInput, Network, Parse, NotFound, Unknown.

# Error Strategy
- Centralize error definitions under `core/errors`.
- Map transport/parse issues to domain-level errors for consistent UI handling.
- Surface user-actionable messaging in presentation layer while logging technical details.

# Test Plan
- Unit tests for mappers, repositories, and viewmodels (mock services).
- Integration tests later for service + mapper once networking is in place.
- Widget tests validating each UI state rendering.

# Env Setup
- Use Flutter 3.x on the stable channel.
- Add Dio to `pubspec.yaml` when networking work begins.
- Validate via iOS simulator; add Android once the iOS flow stabilizes.
