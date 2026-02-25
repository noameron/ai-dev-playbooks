# Logging & Monitoring

## Logging

- Use structured JSON logging with levels (`debug`, `info`, `warn`, `error`).
- Include timestamps, correlation IDs, and user IDs in every log line.
- Write logs to stdout; let infrastructure handle routing to files/cloud.
- Never log sensitive data — sanitize logs to remove secrets automatically.
- Use `logging` module (Python) or structured loggers (Node) — never bare `print()`/`console.log` in production.

## Monitoring

- Expose a `/health` endpoint that checks DB connectivity and critical dependencies.
- Use telemetry spans (OpenTelemetry) for tracing execution times across endpoints, event handlers, and DB queries.
- Monitor: connectivity, response time, error rate, CPU/memory, storage.

## Log Levels

| Level | Use For |
|-------|---------|
| `debug` | Detailed debugging info (disabled in production) |
| `info` | Normal operations, state transitions |
| `warn` | Recoverable issues, deprecation notices |
| `error` | Failures requiring attention |
