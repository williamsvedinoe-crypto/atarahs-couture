# Quick Setup & Run Guide

## Overview

The codebase is now organized into 3 independent, runnable parts:

```
📁 bip7lip8dap/
├── part-1-frontend/      ← React Frontend
├── part-2-contracts/     ← Soroban Smart Contracts
├── part-3-bridge/        ← Bridge Server & Services
└── ARCHITECTURE.md       ← Full documentation
```

---

## Part 1: Frontend (Keep Running) ✅

**Location:** `part-1-frontend/`

### Start Frontend Dev Server

```bash
cd part-1-frontend
npm install
npm run dev
```

**Output:**
```
Local:   http://localhost:5173/
```

### Build for Production
```bash
npm run build
npm run preview
```

### Other Commands
```bash
npm run lint      # Check code style
npm run test      # Run tests
npm run format    # Auto-format code
```

---

## Part 2: Smart Contracts

**Location:** `part-2-contracts/`

### Build Contracts

```bash
cd part-2-contracts
cargo build --target wasm32-unknown-unknown --release
```

### Run Tests
```bash
cargo test
cargo test -- --nocapture  # With output
```

### Optimize for Deployment
```bash
soroban contract optimize \
  --wasm target/wasm32-unknown-unknown/release/stellar_bip7lip8dap_contract.wasm
```

---

## Part 3: Bridge & Services

**Location:** `part-3-bridge/`

### Run Bridge Server

```bash
cd part-3-bridge/bridge
node server.mjs
```

### Verify Setup
```bash
cd part-3-bridge
./scripts/verify-setup.sh
```

### Build WASM
```bash
./scripts/build-wasm.sh
```

---

## 🚀 Run Everything Locally

**Open 3 Terminals:**

**Terminal 1 - Frontend:**
```bash
cd part-1-frontend
npm install
npm run dev
```
→ http://localhost:5173

**Terminal 2 - Bridge Server:**
```bash
cd part-3-bridge/bridge
node server.mjs
```
→ http://localhost:3000 (or configured port)

**Terminal 3 - Contract Tests:**
```bash
cd part-2-contracts
cargo watch -x test
```

---

## 📋 Checklist

- [ ] **Frontend:** Running on localhost:5173
- [ ] **Contracts:** Building without errors
- [ ] **Bridge:** Server started on configured port
- [ ] **Tests:** All passing

---

## 🔍 Verify Installation

### Frontend
```bash
cd part-1-frontend
npm list | head -20
```

### Contracts
```bash
cd part-2-contracts
rustc --version
soroban --version
```

### Services
```bash
cd part-3-bridge
node --version
```

---

## 📚 Documentation

- **Full Architecture:** See `ARCHITECTURE.md`
- **Frontend Details:** See `part-1-frontend/README.md`
- **Contract Details:** See `part-2-contracts/README.md`
- **Services Details:** See `part-3-bridge/README.md`
- **API Docs:** See `part-3-bridge/docs/CONTRACT_API.md`

---

## ⚡ Next Steps

1. **Start frontend:** `cd part-1-frontend && npm run dev`
2. **Read architecture:** Open `ARCHITECTURE.md`
3. **Run services:** Follow instructions above
4. **Check tests:** Run tests in each part
5. **Deploy:** See deployment guides in each part's README

---

## ❓ Troubleshooting

### Frontend won't start
```bash
cd part-1-frontend
rm -rf node_modules package-lock.json
npm install
npm run dev
```

### Contract build fails
```bash
cd part-2-contracts
rustup update
rustup target add wasm32-unknown-unknown
cargo clean
cargo build --target wasm32-unknown-unknown --release
```

### Bridge server won't start
```bash
cd part-3-bridge/bridge
node server.mjs
```

---

**All set! Start with Part 1 (Frontend) 🎉**
