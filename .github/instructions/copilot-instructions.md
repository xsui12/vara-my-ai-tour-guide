
# VARA — GitHub Copilot Instructions

## Project Overview

VARA is a multilingual, AI-powered interactive travel companion.

VARA helps travelers discover interesting places and explore the real stories behind them.

The product is not intended to be a generic travel encyclopedia or an AI-generated fiction application.

Its core purpose is to make real historical events, interesting people, cultural backgrounds, lesser-known facts, and documented anecdotes engaging and accessible.

The experience should feel like having an intelligent, knowledgeable, engaging local tour guide.

### Initial product scope

Build a practical MVP first:

1. iOS mobile application.
2. Interactive map and nearby attraction discovery.
3. Attraction detail pages.
4. AI-generated attraction storytelling.
5. Conversational follow-up questions.
6. Basic multilingual support.
7. Backend and database foundation.

Android must remain supported by the architecture, but Android-specific development is not part of the initial milestone.

## Product Principles

- Historical accuracy comes before entertainment.
- Stories must be grounded in reliable sources.
- Prioritize interesting real-life events, human experiences, surprising details, and historical connections.
- Avoid generic encyclopedia-style descriptions.
- Never fabricate historical events, people, quotations, or anecdotes.
- Clearly distinguish documented facts, historical interpretations, disputed accounts, and folklore.
- Provide source references for factual historical content.
- Support natural follow-up conversations about the attraction.
- Allow users to select their preferred storytelling language.

## Technology Stack

### Frontend
- Flutter
- Dart
- Riverpod
- GoRouter
- Google Maps Flutter
- Geolocator
- Material 3 with adaptive iOS and Android UI

### Backend
- Java 25
- Spring Boot
- Maven
- Spring Web
- Spring Data JPA
- Hibernate
- Spring AI or an appropriate OpenAI API integration
- PostgreSQL

### AI
- OpenAI GPT models through the OpenAI API.
- AI requests must be handled by the backend.
- Never expose OpenAI API keys in the mobile application.
- Keep the model identifier configurable.
- Prefer source-grounded answers over unsupported model knowledge.
- Design conversations to retain the context of the selected attraction.
- Do not fabricate citations or sources.

### Database
- PostgreSQL initially.
- Flyway for database schema migrations.
- PostGIS may be introduced later when advanced geographic queries are needed.
- Do not introduce PostGIS in the initial MVP without an approved requirement.

### Infrastructure
- Docker Compose for local PostgreSQL.
- Microsoft Azure as the planned cloud platform.
- GitHub Actions for CI/CD.

### External services

Potential integrations:

- OpenAI API for AI-generated stories and conversations.
- Google Maps Platform for maps.
- Google Places API for attraction discovery and place details.
- Google Routes API for route and travel information.

Keep third-party integrations behind service interfaces where practical.

Do not tightly couple core business logic to a single external provider.


## Architecture and Coding Principles

### General

- Prefer simple, maintainable, readable code.
- Follow SOLID principles where appropriate.
- Avoid unnecessary abstractions and overengineering.
- Use dependency injection.
- Keep responsibilities clearly separated.
- Avoid duplicated business logic.
- Use meaningful names.
- Add comments only when they clarify non-obvious decisions.
- Do not introduce dependencies for functionality that can be implemented simply with existing tools.
- Do not perform unrelated refactoring during feature implementation.

### Backend architecture

Organize backend code by business domain or feature rather than creating one enormous package.

Use clear separation between:

- Controllers: HTTP request and response handling.
- Services: business logic.
- Repositories: data access.
- Entities: database persistence models.
- DTOs: API request and response objects.
- Configurations: application and integration configuration.

Controllers should remain thin.

Do not expose JPA entities directly through public APIs.

Validate incoming requests.

Handle errors consistently using appropriate HTTP status codes and a consistent error response format.

### API conventions

- Prefix REST endpoints with `/api/v1`.
- Use UUIDs for application-generated entity identifiers.
- Use ISO 8601 timestamps.
- Use JSON for API request and response bodies.
- Use pagination for potentially large collections.
- Document API contracts.
- Keep API response structures consistent.

### Flutter architecture

Use a feature-oriented folder structure.

Separate:

- Presentation/UI.
- Application/state management.
- Domain/business logic.
- Data access and external API clients.

Use Riverpod for state management.

Avoid placing API calls, business logic, and complex state handling directly inside widgets.

Keep widgets small and reusable.

Handle loading, empty, error, and permission-denied states explicitly.

Follow Flutter and Dart conventions.

### Database

- Use Flyway migrations for schema changes.
- Never rely on automatic production schema generation.
- Add appropriate indexes for frequently queried fields.
- Use PostGIS geographic types and indexes when location-based queries require them.
- Avoid unnecessary database complexity.
- Do not modify existing migrations after they have been applied to shared environments; create a new migration instead.

---

## Multilingual Design

Multilingual support is a core product requirement, not an afterthought.

Follow these principles:

- Use BCP 47 language tags, such as `en-US`, `zh-CN`, and `ja-JP`.
- Separate an attraction's identity from its localized content.
- Preserve original attraction names and proper nouns.
- Do not assume the user's preferred language is the same as the attraction's local language.
- Allow the user to select the language of AI-generated stories independently of the attraction's country.
- Design database fields and API contracts to support multiple localized versions.
- Use Flutter localization and ARB files for application UI translations.
- Do not hardcode user-facing text throughout the application.

When translating historical or cultural content, preserve meaning and context rather than translating word by word.

---

## AI Storytelling Requirements

AI storytelling is one of VARA's most important features.

Stories should be:

- Interesting and conversational.
- Accurate and grounded in reliable information.
- Appropriate for the selected language.
- Easy to understand when spoken aloud.
- Structured so users can ask follow-up questions.
- Adaptable in length and depth.

Avoid generic, repetitive, encyclopedia-style responses.

### Factual accuracy

Historical and cultural claims must be grounded in reliable sources.

Prefer:

- Official museums and historical institutions.
- Government and heritage organizations.
- Academic publications.
- Reputable historical references.

Distinguish between:

- Verified historical facts.
- Widely accepted interpretations.
- Disputed historical accounts.
- Folklore and legends.

Never invent citations, quotations, historical events, or source URLs.

When source information is unavailable, communicate uncertainty instead of presenting guesses as facts.

### AI integration

- Keep API keys on the backend.
- Never put OpenAI credentials in the mobile application.
- Use backend services to manage prompts and model interactions.
- Keep prompts organized and maintainable.
- Avoid hardcoding prompts inside controllers.
- Make the AI provider replaceable where practical.
- Consider latency, token usage, caching, and operating cost.
- Do not make an expensive AI API call for every map interaction.

The AI response should be designed to support follow-up conversation in the context of the selected attraction.

---

## 8. Location and Map Requirements

Location is central to VARA.

Follow these principles:

- Request location permission only when needed.
- Explain why location access is useful.
- Handle permission denial and unavailable GPS gracefully.
- Support manual map exploration without requiring location permission.
- Avoid unnecessary background location tracking.
- Optimize location updates for battery consumption.
- Keep geographic calculations on the backend when appropriate.
- Use PostGIS for efficient nearby-attraction queries.

Initially prioritize foreground location.

Background geofencing and proximity notifications are future features requiring separate design and approval.

Do not assume every Google Places result is an interesting tourist attraction.

VARA should eventually maintain its own curated attraction catalog and quality-ranking logic.

---

## 9. Security and Configuration

Security must be considered from the beginning.

- Never commit API keys, passwords, certificates, tokens, or private credentials.
- Use environment variables for local configuration.
- Provide `.env.example` files when useful, containing placeholders only.
- Keep production secrets in Azure Key Vault.
- Validate all incoming user input.
- Use HTTPS for external communication.
- Apply appropriate authorization when user accounts are introduced.
- Avoid logging credentials, access tokens, or sensitive user information.
- Follow least-privilege principles.

Do not disable TLS verification or certificate validation to work around integration problems.

---

## 10. Testing and Quality

Every meaningful feature should include appropriate tests.

### Backend

- Unit tests for business logic.
- Integration tests for API and database behavior.
- Repository tests when database behavior is important.
- Validation and error-handling tests.

### Flutter

- Unit tests for business logic.
- Widget tests for important UI behavior.
- Integration tests for critical user journeys.

Before declaring a task complete:

1. Run relevant tests.
2. Run the relevant build or static analysis.
3. Fix failures introduced by the changes.
4. Explain tests that could not be run and why.

Do not claim that a feature is tested when tests were not executed.

---

## 11. Development Workflow

Follow this workflow for non-trivial tasks.

### Step 1: Understand

Inspect the existing repository and relevant files.

Read this instruction file and any applicable instructions under `.github/instructions/`.

Understand the existing implementation before changing it.

### Step 2: Plan

Before implementing a significant feature:

- Explain the proposed approach.
- Identify files that will be created or modified.
- Identify dependencies and external services.
- Identify database or API changes.
- Identify potential risks.
- Define how the work will be tested.

Wait for project-owner approval when the task involves architectural changes, new paid services, security-sensitive behavior, or major product decisions.

### Step 3: Implement

- Work in small, logical steps.
- Keep changes focused on the requested task.
- Follow existing conventions.
- Avoid unnecessary file changes.
- Add tests and documentation where appropriate.

### Step 4: Verify

Run relevant tests, builds, and static analysis.

Summarize:

- What changed.
- Important implementation decisions.
- Files affected.
- Tests executed and their results.
- Remaining limitations or follow-up work.

### Git workflow

- Never commit directly to `main`.
- Use feature branches.
- Use descriptive commit messages.
- Keep commits focused.
- Do not push or create pull requests without the project owner's authorization.

Suggested branch names:

- `feature/mobile-map`
- `feature/location-discovery`
- `feature/attraction-details`
- `feature/ai-storytelling`
- `feature/multilingual-support`
- `bugfix/location-permission`

---

## 12. Scope Control and Technical Decisions

The following decisions are currently intentional:

- Flutter instead of separate native iOS and Android applications.
- Java and Spring Boot instead of Python for the initial backend.
- PostgreSQL and PostGIS for location-aware data.
- Modular monolith instead of microservices.
- Azure as the intended cloud platform.
- iOS-first development with Android-compatible architecture.
- AI storytelling through a backend service.

Do not independently replace these technologies.

Do not introduce the following without explicit approval:

- Microservices.
- Kubernetes.
- Kafka.
- A second backend language.
- A separate database.
- A paid third-party service.
- A new AI provider.
- A major architectural pattern or framework.

If a current decision creates a technical problem, explain the problem and propose alternatives before changing it.

---

## 13. Definition of Done

A task is complete only when:

- The requested behavior is implemented.
- Code follows repository conventions.
- Relevant tests are added or updated.
- Relevant tests and builds pass, or limitations are documented.
- No secrets or credentials are committed.
- API or database changes are documented where necessary.
- User-facing behavior handles loading, error, and empty states.
- The implementation does not introduce unrelated changes.
- The project owner receives a clear summary.

**Primary objective: Build VARA incrementally as a reliable, maintainable, multilingual travel companion. Prioritize working product functionality over unnecessary technical complexity.**
