# chula-dush - Stellar Recycling Platform (3-Part Architecture)

This repository has been reorganized into 3 independent parts for modular development, deployment, and scaling.

## 📦 Project Parts

### Part 1: Frontend (Keep Running)
**Directory:** `part-1-frontend/`

React/TypeScript frontend application for the chula-dush platform.

**Quick Start:**
```bash
cd part-1-frontend
npm install
npm run dev
```

**Features:**
- Participant dashboard
- Waste tracking interface
- Incentive management
- Real-time updates
- Offline support
- Responsive design

**See:** [part-1-frontend/README.md](part-1-frontend/README.md)

---

### Part 2: Smart Contracts
**Directory:** `part-2-contracts/`

Soroban smart contracts running on Stellar blockchain.

**Quick Start:**
```bash
cd part-2-contracts
cargo build --target wasm32-unknown-unknown --release
cargo test
```

**Structure:**
- `stellar-contract/` - Main contract implementation (canonical)
- `contracts/` - Additional contracts

**Includes:**
- Participant management
- Waste tracking
- Incentive system
- Role-based access control
- Event emissions

**See:** [part-2-contracts/README.md](part-2-contracts/README.md)

---

### Part 3: Bridge & Supporting Services
**Directory:** `part-3-bridge/`

Node.js bridge server, scripts, documentation, and demo configurations.

**Quick Start:**
```bash
cd part-3-bridge/bridge
node server.mjs
```

**Includes:**
- Bridge API server
- Build and verification scripts
- Comprehensive documentation
- Demo configurations
- Test coverage reports

**See:** [part-3-bridge/README.md](part-3-bridge/README.md)

---

## 🚀 Development Workflow

### Run All Services Locally

**Terminal 1 - Frontend:**
```bash
cd part-1-frontend
npm install
npm run dev
```

**Terminal 2 - Bridge Server:**
```bash
cd part-3-bridge/bridge
node server.mjs
```

**Terminal 3 - Contract Development:**
```bash
cd part-2-contracts
cargo test --release
```

### Build for Production

**Frontend:**
```bash
cd part-1-frontend
npm run build
```

**Contracts:**
```bash
cd part-2-contracts
cargo build --target wasm32-unknown-unknown --release
soroban contract optimize --wasm target/wasm32-unknown-unknown/release/stellar_chula-dush_contract.wasm
```

---

## 📚 Documentation

- **Frontend:** [part-1-frontend/README.md](part-1-frontend/README.md)
- **Contracts:** [part-2-contracts/README.md](part-2-contracts/README.md)
- **Services:** [part-3-bridge/README.md](part-3-bridge/README.md)
- **Detailed Docs:** `part-3-bridge/docs/`

---


## 📋 System Requirements

### Frontend (Part 1)
- Node.js 18+
- npm or yarn

### Contracts (Part 2)
- Rust 1.70+
- Soroban CLI
- `wasm32-unknown-unknown` target

### Services (Part 3)
- Node.js 18+
- Rust (optional, for building contracts)
- Soroban CLI (optional, for deployment)

---

## 🤝 Contributing

Each part can be developed and deployed independently. See individual README files for contribution guidelines.

---

## 📄 License

MIT License - See LICENSE file

---

## 🔗 Links

- **Repository:** https://github.com/drips-network/bip7lip8dap
- **Stellar Documentation:** https://developers.stellar.org/
- **Soroban Documentation:** https://soroban.stellar.org/
