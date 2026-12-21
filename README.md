# postgresql-production-toolkit

Inspect PostgreSQL lock waits and rehearse a bounded maintenance transaction.

## Run and test

Use a clean checkout. CI runs the same commands.

```sh
sudo -u postgres psql -X -d postgres -v ON_ERROR_STOP=1 < test.sql
```

## Example

Start a disposable PostgreSQL service on Ubuntu. The check lists blocked process IDs without exposing SQL text, then applies local timeouts and verifies a temporary index can be rolled back. Adapt the read-only SELECT separately for monitoring.

## Limitations

The local test uses the postgres operating-system account on an isolated runner. For monitoring, use a least-privilege role. Never terminate sessions automatically from this report.

[Contribute](CONTRIBUTING.md) · [Security](SECURITY.md) · [MIT](LICENSE)
