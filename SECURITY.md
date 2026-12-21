# Security

Use the Security tab for private reporting when enabled, or request a private channel from the maintainer. Include the affected commit, runtime and a minimal synthetic example. Remove credentials, customer data and logs with identifiers.

## Deployment boundaries

The local test uses the postgres operating-system account on an isolated runner. For monitoring, use a least-privilege role. Never terminate sessions automatically from this report.
