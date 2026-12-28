# Shipping ledger

Records shipped-item totals and fires one-time script events when item or full-ledger thresholds are crossed.

- `0x0801DA68`: [SettleShippingAndQueueReport](ShippingLedger_SettleShippingAndQueueReport.c). Captures the shipped value before settling shipping and enqueues script 0x3DB with that value in queue 1.
