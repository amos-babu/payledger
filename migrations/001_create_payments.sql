CREATE TABLE payments (
    id UUID PRIMARY KEY,
    merchant_id UUID NOT NULL,

    amount_minor BIGINT NOT NULL
        CHECK (amount_minor > 0),

    currency VARCHAR(3) NOT NULL,
    provider VARCHAR(30) NOT NULL,
    merchant_reference VARCHAR(100),

    idempotency_key VARCHAR(255) NOT NULL,
    request_fingerprint TEXT NOT NULL,

    status VARCHAR(20) NOT NULL
        CHECK (
            status IN (
                'pending',
                'processing',
                'successful',
                'failed',
                'cancelled',
                'expired'
            )
        ),

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT unique_merchant_idempotency
        UNIQUE (merchant_id, idempotency_key)
);