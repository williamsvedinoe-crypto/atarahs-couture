# Multi-Repository Organization Plan

This project is well suited to being split into three separate repositories under one organization.

## Recommended repository structure

1. **bip7lip8dap-frontend**
   - Contains the React + TypeScript app from part-1-frontend
   - Focus: user experience, wallet integration, onboarding, dashboards

2. **bip7lip8dap-contracts**
   - Contains the Soroban contract workspace from part-2-contracts
   - Focus: blockchain logic, storage, incentives, verification

3. **bip7lip8dap-bridge**
   - Contains the bridge server, scripts, and demo utilities from part-3-bridge
   - Focus: local services, integration helpers, deployment support

## Repository preparation checklist

### General
- Add a clear repository-specific README
- Add contribution guidelines
- Add issue and PR templates
- Add license and code of conduct
- Set a consistent project name and branding

### Frontend repo
- Rename package identity from scavngr-frontend to a neutral org name
- Add a clear product description and setup instructions
- Document environment variables and expected network configuration
- Add a public demo or preview section if available

### Contracts repo
- Keep the contract crate as the main package entry point
- Document build, test, and deployment commands clearly
- Add deployment examples for testnet and local networks
- Make the contract API documentation easy to browse

### Bridge repo
- Document the role of the bridge clearly as a supporting service
- Make setup and verification steps straightforward
- Include minimal demo instructions and expected outputs

## Suggested naming convention

Use a consistent prefix such as:
- org/bip7lip8dap-frontend
- org/bip7lip8dap-contracts
- org/bip7lip8dap-bridge

## Suggested organization-level README

The parent organization should have a single landing page that explains:
- the mission of the project,
- how the three repos fit together,
- links to each repository,
- and the overall roadmap.
