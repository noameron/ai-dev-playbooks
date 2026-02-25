# API Design

## API Design DOs

- Use consistent HTTP methods: `GET` read, `POST` create, `PUT/PATCH` update, `DELETE` remove.
- Return appropriate status codes: `201 Created`, `200 OK`, `204 No Content`, `4xx` client errors, `5xx` server errors.
- Always version endpoints (`/api/v1/resource`).
- Document every endpoint with OpenAPI/Swagger — include descriptions, examples, request/response models, and error responses.
- Always support **pagination** on list endpoints; never return all rows.
- For list endpoints, return only the fields needed for listing; reserve full payloads for single-resource reads.
- Implement **rate limiting**, especially on auth endpoints.
- Use RESTful path naming with consistent variable names to enable dependency reuse.

## API Design DON'Ts

- **DON'T** create N+1 query patterns in list endpoints — use explicit joins or batch loading.
- **DON'T** skip input validation. Validate: existence -> size -> lexical -> syntax -> semantics (cheapest checks first).
- **DON'T** accept input without size limits (potential DoS vector).
- **DON'T** pass sensitive data in query parameters.
- **DON'T** mix concerns — keep routes thin, business logic in service layer, DB access in models/repository.
