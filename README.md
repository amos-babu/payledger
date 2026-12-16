# PayLedger

An immutable, double-entry payment ledger designed for accurate financial tracking, concurrency safety, and complete auditability.

### Key Features

- **Double-Entry Bookkeeping:** Every transaction enforces balanced debits and credits.
- **Append-Only Audit Trail:** Transactions are immutable; corrections are handled via offsetting reversals.
- **Idempotency:** Built-in protection against duplicate network requests and double-charging.
- **Precision Arithmetic:** Stores amounts in smallest currency units (`BIGINT`) to eliminate floating-point rounding errors.
