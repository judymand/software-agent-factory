---
paths: ["src/api/**"]
---

# API rules

- Validate all input with Pydantic models. Do not accept a raw `dict` or parse the request body by hand.
- Declare a `response_model` and the correct status code for each endpoint.
- Return clear errors: raise `HTTPException` with a fitting 4xx status and a helpful `detail`. Never expose stack traces or internal details.
- Keep route handlers thin: no business logic. Parse the input, call a service function, return the result.
