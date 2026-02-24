# Genesis Lend

> Bitcoin-backed lending protocol on the Stacks blockchain — borrow against your STX, anchored to Bitcoin's security.

---

## Overview

Genesis Lend is a decentralized, non-custodial lending protocol built with Clarity on Stacks. Users deposit STX as collateral and receive **glUSD** (Genesis Lend USD) — a protocol-native stablecoin — in return. All logic is on-chain, trustless, and settled with Bitcoin finality.

---

## Features

- **Deposit STX as collateral** — Lock STX and unlock liquidity without selling your position
- **Borrow glUSD** — Mint protocol-native stablecoins up to 66.6% of your collateral value
- **Interest accrual** — 5% APR, calculated per Stacks block, rolled in transparently
- **Partial repayment** — Repay any amount at any time; interest is computed at repayment
- **Partial liquidation** — Undercollateralised positions (health factor < 120%) can be liquidated by any participant, with a 10% collateral bonus as incentive
- **Emergency pause** — Owner-controlled circuit breaker for safety
- **Protocol fee treasury** — 1% of interest collected on repayment; withdrawable by owner

---

## Protocol Parameters

| Parameter | Value |
|---|---|
| Collateral Ratio | 150% |
| Liquidation Threshold | 120% |
| Liquidation Penalty | 10% |
| Annual Interest Rate | ~5% APR |
| Max Borrow per Liquidation | 50% of debt |
| Stablecoin | glUSD (SIP-010) |

---

## Architecture
```
genesis-lend/
├── Clarinet.toml
├── contracts/
│   ├── genesis-lend.clar
│   └── genesis-lend-token.clar
├── tests/
│   └── genesis-lend_test.clar
└── README.md
```

---

## Getting Started

### Prerequisites

- Clarinet v2.x
- Node.js v18+
- Stacks Wallet

### Installation
```bash
git clone https://github.com/ogechi91/Genesis-Lend.git
cd genesis-lend
clarinet check
clarinet test
clarinet integrate
```

---

## Usage
```clarity
;; Deposit 10 STX
(contract-call? .genesis-lend deposit-collateral u10000000)

;; Borrow 5 glUSD
(contract-call? .genesis-lend borrow u5000000)

;; Check health factor
(contract-call? .genesis-lend get-health-factor tx-sender)

;; Repay 5 glUSD
(contract-call? .genesis-lend repay u5000000)

;; Withdraw 5 STX
(contract-call? .genesis-lend withdraw-collateral u5000000)
```

---

## Read-Only Views

| Function | Description |
|---|---|
| `get-position(user)` | Full position: collateral, debt, last block |
| `get-total-debt(user)` | Principal + accrued interest |
| `get-accrued-interest(user)` | Interest accrued since last update |
| `get-health-factor(user)` | Current health factor (>= 12000 = safe) |
| `get-max-borrow(user)` | Max glUSD borrowable against current collateral |
| `get-protocol-stats` | TVL, total borrowed, treasury, price, pause state |

---

## Error Codes

| Code | Meaning |
|---|---|
| `u200` | Owner only |
| `u201` | Zero amount |
| `u202` | No position found |
| `u204` | Borrow exceeds max allowed |
| `u205` | Insufficient collateral |
| `u206` | Position is healthy — cannot liquidate |
| `u209` | Collateral locked by active debt |
| `u210` | STX price not set |
| `u211` | Protocol is paused |
| `u212` | Cannot self-liquidate |

---

## Roadmap

- [ ] V1 — Core lending & borrowing (this release)
- [ ] V1.1 — Redstone oracle integration
- [ ] V1.2 — sBTC collateral support
- [ ] V2 — Governance token (GEN) + DAO
- [ ] V2.1 — Multi-asset collateral vault
- [ ] V3 — Cross-chain liquidity via sBTC bridge