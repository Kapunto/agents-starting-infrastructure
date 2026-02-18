# SECURITY.md

## Baseline
All changes must meet this minimum security standard regardless of stack.

## Rules
1. Never hardcode secrets.
2. Never commit credentials, tokens, or private keys.
3. Validate and sanitize untrusted input.
4. Use least privilege for external integrations.
5. Prefer parameterized queries over string interpolation in data access.
6. Avoid exposing internal error details to end users.
7. Keep dependencies current and pin versions where practical.

## Secret Management
- Use environment variables or secret managers.
- Document required environment variables in `README.md`.
- Provide safe defaults for local development where possible.

## Dependency Hygiene
- Run dependency audits supported by your stack.
- Record unresolved vulnerabilities with mitigation notes.

## Security Checklist
- [ ] No secrets in code or logs.
- [ ] Input validation present for changed paths.
- [ ] Auth/authz implications reviewed.
- [ ] Dependency risks reviewed.
