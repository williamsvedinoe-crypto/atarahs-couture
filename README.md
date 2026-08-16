# chula-dush - Stellar Recycling Platform

chula-dush is a decentralized recycling platform built on Stellar using Soroban smart contracts. It connects recyclers, collectors, manufacturers, and administrators in a transparent supply chain for waste tracking and incentive distribution.

## What this project includes

- A modern frontend experience for participants and admins
- Soroban smart contracts for registration, waste tracking, transfers, and incentives
- A bridge layer and demo tooling for local development and testing
- CI workflows for automated validation

## Repository structure

```
chula-dush/
├── part-1-frontend/      # React + TypeScript application
├── part-2-contracts/     # Soroban contract workspace
├── part-3-bridge/        # Local bridge and demo utilities
├── .github/              # CI and contribution templates
├── CONTRIBUTING.md       # Contributor guidance
├── CODE_OF_CONDUCT.md    # Community expectations
└── README.md
```

## Key features

- Role-based participant system for recyclers, collectors, and manufacturers
- On-chain participant management and role validation
- Waste submission, transfer, and verification flows
- Incentive creation and reward distribution logic
- Frontend support for local and testnet deployment scenarios

## Prerequisites

- Rust 1.70+ with `wasm32-unknown-unknown` target
- Soroban CLI
- Stellar account with XLM (for deployment)

## Quick start

### Frontend

```bash
cd part-1-frontend
npm install
npm run dev
```

### Contracts

```bash
cd part-2-contracts
cargo test
```

### Prerequisites

- Rust 1.70+ with the WASM target installed
- Node.js 20+
- Soroban CLI for contract deployment

## Build

```bash
# Build the contract
cd part-2-contracts/stellar-contract
cargo build --release

# Build WASM
cargo build --target wasm32-unknown-unknown --release

# Optimize WASM
soroban contract optimize \
  --wasm target/wasm32-unknown-unknown/release/stellar_chula-dush_contract.wasm
```

## Testing

```bash
# Run all tests
cargo test

# Run tests with output
cargo test -- --nocapture
```

## Deployment

### Local (Standalone Network)

```bash
# Start Stellar standalone
docker run --rm -it -p 8000:8000 \
  stellar/quickstart:latest --standalone --enable-soroban-rpc

# Deploy contract
soroban contract deploy \
  --wasm target/wasm32-unknown-unknown/release/stellar_chula-dush_contract.wasm \
  --source <YOUR_SECRET_KEY> \
  --network standalone
```

### Testnet

```bash
# Generate keypair
soroban keys generate testnet-deployer

# Fund account


# Deploy
soroban contract deploy \
  --wasm target/wasm32-unknown-unknown/release/stellar_chula-dush_contract.optimized.wasm \
  --source testnet-deployer \
  --network testnet
```

## Contract API

### ParticipantRole Enum

```rust
pub enum ParticipantRole {
    Recycler = 0,      // Can collect and process recyclables
    Collector = 1,     // Can collect materials
    Manufacturer = 2,  // Can manufacture products
}
```

### Functions

**Admin**
- `initialize_admin(admin)` - Initialize contract admin (once)
- `transfer_admin(current_admin, new_admin)` - Transfer admin rights
- `set_charity_contract(admin, charity_address)` - Set charity address
- `set_token_address(admin, token_address)` - Set reward token address
- `set_percentages(admin, collector_pct, owner_pct)` - Set reward split percentages

**Participants**
- `register_participant(address, role, name, lat, lon)` - Register participant
- `get_participant(address)` - Get participant info
- `get_participant_info(address)` - Get participant + stats
- `update_role(address, new_role)` - Update participant role
- `deregister_participant(address)` - Deregister participant
- `is_participant_registered(address)` - Check registration

**Waste / Materials**
- `submit_material(submitter, waste_type, weight, lat, lon)` - Submit waste
- `submit_materials_batch(submitter, materials)` - Batch submit
- `verify_material(material_id, verifier)` - Verify a material
- `transfer_waste(waste_id, from, to, lat, lon, note)` - Transfer waste
- `confirm_waste_details(waste_id, confirmer)` - Confirm waste
- `reset_waste_confirmation(waste_id, owner)` - Reset confirmation
- `deactivate_waste(admin, waste_id)` - Deactivate waste
- `get_waste(waste_id)` / `get_material(material_id)` - Get waste by ID
- `get_participant_wastes(participant)` - List participant's waste IDs
- `get_waste_transfer_history(waste_id)` - Get transfer history

**Incentives**
- `create_incentive(rewarder, waste_type, reward_points, budget)` - Create incentive
- `update_incentive(incentive_id, rewarder, reward_points, budget)` - Update incentive
- `deactivate_incentive(incentive_id, rewarder)` - Deactivate incentive
- `get_incentive_by_id(incentive_id)` - Get incentive
- `get_incentives(waste_type)` - Get active incentives by waste type
- `get_active_incentives()` - Get all active incentives
- `get_active_mfr_incentive(manufacturer, waste_type)` - Best incentive for manufacturer
- `distribute_rewards(waste_id, incentive_id, manufacturer)` - Distribute supply chain rewards

**Stats & Metrics**
- `get_metrics()` - Global metrics (total wastes, total tokens)
- `get_stats(participant)` - Participant recycling stats
- `get_supply_chain_stats()` - Global supply chain stats

## Environment Variables

Copy `part-1-frontend/.env.example` to `part-1-frontend/.env` and fill in the values.

| Variable | Required | Description |
|---|---|---|
| `VITE_CONTRACT_ID` | ✅ | Deployed Soroban contract ID |
| `VITE_NETWORK` | ✅ | Stellar network: `TESTNET`, `MAINNET`, `FUTURENET`, or `STANDALONE` |
| `VITE_RPC_URL` | ✅ | Soroban RPC endpoint URL |
| `VITE_FIREBASE_API_KEY` | ✅ | Firebase project API key |
| `VITE_FIREBASE_AUTH_DOMAIN` | ✅ | Firebase auth domain |
| `VITE_FIREBASE_PROJECT_ID` | ✅ | Firebase project ID |
| `VITE_FIREBASE_STORAGE_BUCKET` | ✅ | Firebase storage bucket |
| `VITE_FIREBASE_MESSAGING_SENDER_ID` | ✅ | Firebase messaging sender ID |
| `VITE_FIREBASE_APP_ID` | ✅ | Firebase app ID |
| `VITE_FIREBASE_MEASUREMENT_ID` | ✅ | Firebase measurement ID |

The app validates `VITE_CONTRACT_ID`, `VITE_NETWORK`, and `VITE_RPC_URL` at startup and will throw a clear error if any are missing or invalid.

## Development notes

```bash
# Format Rust code
cargo fmt

# Lint Rust code
cargo clippy

# Run frontend checks
cd part-1-frontend
npm run lint
npm run test
```

## CI/CD

GitHub Actions automatically runs quality checks on all pushes and pull requests:

### Rust Checks
- Code formatting (`cargo fmt`)
- Linting with Clippy (`cargo clippy`)
- Unit and integration tests
- WASM build verification
- Security audit with RustSec

### Frontend Checks
- Code formatting with Prettier
- ESLint linting (max 0 warnings)
- TypeScript type checking
- Production build verification
- npm security audit

### Branch Protection
Pull requests must pass all CI checks before merging. Configure branch protection rules:
1. Go to Settings > Branches
2. Add rule for `main` branch
3. Enable "Require status checks to pass before merging"
4. Select: `Rust Quality Checks`, `Frontend Quality Checks`, `Security Audit`
5. Enable "Require branches to be up to date before merging"

## Contributing

Please see [CONTRIBUTING.md](CONTRIBUTING.md) for setup guidance, contribution expectations, and good first issues.

## Three linked parts

1. Frontend
   - React app in [part-1-frontend](part-1-frontend)
   - Start it with `cd part-1-frontend && npm install && npm run dev`

2. Contract adapter
   - Soroban contract in [part-2-contracts/stellar-contract](part-2-contracts/stellar-contract)
   - The frontend talks to it through [part-1-frontend/src/api/client.ts](part-1-frontend/src/api/client.ts)

3. Local bridge
   - Lightweight fallback service in [part-3-bridge/bridge/server.mjs](part-3-bridge/bridge/server.mjs)
   - The frontend proxies `/api/bridge/stats` to this service via Vite

## License

MIT License - see LICENSE file for details