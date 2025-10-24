# PayNeu Contracts

Smart contracts for the PayNeu payment and orderbook settlement system built on Base Sepolia network.

## Overview

PayNeu is a decentralized payment and trading platform that facilitates:
- ERC-20 token transfers with reward processing
- Orderbook-based trading for both ERC-20 and ERC-1155 tokens
- Settlement of trades with signature verification

## Contracts

### PayNeuPayment.sol
Core payment contract that handles token transfers with future reward processing capabilities.

### Settlement.sol
Orderbook settlement contract that:
- Executes trades between multiple buyers and sellers
- Supports both ERC-20 and ERC-1155 tokens
- Includes signature verification for order validation
- Handles batch settlement of asks and bids

## Setup

1. Install dependencies:
```bash
yarn install
```

2. Copy environment configuration:
```bash
cp .env.example .env
```

3. Configure your `.env` file:
- `RPC_URL`: Base Sepolia RPC endpoint
- `ETHERSCAN_API_KEY`: Your Etherscan API key for contract verification
- `DEPLOYER_PK`: Private key for deployment (never commit actual keys)

## Development

### Compilation
```bash
npx hardhat compile
```

### Testing
```bash
npx hardhat test
```

### Deployment
Deploy scripts are located in the `deploy/` directory:
- `bazed-token.deploy.ts` - Deploy Bazed mock token
- `musd-token.deploy.ts` - Deploy MockUSD token
- `payment.deploy.ts` - Deploy PayNeuPayment contract
- `settlement.deploy.ts` - Deploy Settlement contract

### Verification
Verify deployed contracts on Etherscan:
```bash
yarn verify
```

## Project Structure

```
contracts/
├── PayNeuPayment.sol          # Main payment contract
├── orderbook/
│   ├── Settlement.sol         # Trade settlement contract
│   └── lib/
│       └── SettlementLib.sol  # Settlement library with types
└── tokens/                    # Mock tokens for testing
    ├── Bazed.mock.sol
    ├── MockUSD.mock.sol
    └── PayNeu.mock.sol

deploy/                        # Deployment scripts
deployments/                   # Deployed contract artifacts
generated/                     # Auto-generated TypeScript bindings
test/                         # Test files
```

## Deployed Contracts (Base Sepolia)

Contract addresses and ABIs are available in the `deployments/baseSepolia/` directory.

## Contributing

Built by [@sleepbuildrun](https://x.com/sleepbuildrun)

## License

Copyright 2025 PayNeu. All rights reserved.
