# Security

## Zero Tolerance Policy

### FORBIDDEN — Security Violations

- NO hardcoded secrets — use environment variables ONLY
- NO string concatenation for SQL queries or system commands
- NO custom encryption — use established libraries
- NO direct user input in file paths or system commands
- NO sensitive data in logs — never log passwords, tokens, or personal data
- NO outdated dependencies — keep all packages updated

## Security Checklist

- Validate **all** inputs at the boundary: presence, size, character set, format, semantics.
- Enforce least privilege: minimum DB permissions per service, minimum open ports, minimum user access.
- Use TLS for all external traffic.
- Use strong encryption (RSA >= 2048-bit, SHA-2 >= 256-bit, AES >= 128-bit). Never use MD5 or SHA-1.
- Store secrets in env vars or secrets manager; add `.env` to `.gitignore`; maintain a `.env.example` with dummy values.
- Fail fast at startup if required env vars are missing.
- Monitor third-party dependency vulnerabilities regularly.
- Run `bandit` (Python) and `eslint-plugin-security` (JS/TS) in CI.

## Secrets Management

- Store ALL secrets in `.env` files.
- Add `.env` to `.gitignore` immediately when creating a project.
- Use `python-dotenv` (Python) or `dotenv` (Node) to load secrets.
- Never commit secrets, even temporarily.

## Input Validation

- Validate ALL user inputs at entry points.
- Use parameterized queries for databases.
- Sanitize inputs based on context (HTML, SQL, Shell).
- Never trust external data.

## Dependency Security

- Regularly check for vulnerabilities: `pip-audit` (Python), `npm audit` (Node).
- Keep dependencies updated.
- Review security advisories for used packages.

## File Operations

- Always validate file paths with `pathlib` (Python) or `path` (Node).
- Never use user input directly in paths.
- Restrict file operations to specific directories.

## External APIs/LLMs

- Never send personal/sensitive data.
- Always use API keys from environment variables.
- Implement proper error handling without exposing internal details.
- Use HTTPS for all external communications.

## Security Validation Commands

```bash
# Python
pip-audit                    # Check for known vulnerabilities
bandit -r src/               # Static security analysis

# Node.js
npm audit                    # Check for known vulnerabilities
```
