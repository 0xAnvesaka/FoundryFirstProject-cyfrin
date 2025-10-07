# 🏗️ Fund Me — Decentralized Crowdfunding Smart Contract

A transparent and trustless crowdfunding smart contract built using **Foundry**, inspired by **Cyfrin Updraft’s Fund Me Project**.  
This dApp enables users to fund a project with ETH, while only the contract owner can withdraw the accumulated balance — all secured by price feed oracles.

---

## 🚀 Features

- 💰 **Decentralized Funding:** Anyone can contribute ETH directly to the contract.
- 🔒 **Secure Withdrawals:** Only the contract owner can withdraw collected funds.
- 🧮 **Price Feed Integration:** Uses Chainlink price feeds for real-time ETH/USD conversions.
- ⚡ **Gas Optimized:** Developed and tested with Foundry for efficient gas usage.
- 🧠 **Fully Tested:** Includes unit and integration tests with mocks and local deployments.

---

## 🧱 Tech Stack

- **Language:** Solidity (`^0.8.x`)
- **Framework:** Foundry (Forge & Cast)
- **Oracle:** Chainlink Price Feeds
- **Network:** Local Anvil / Sepolia / Mainnet fork

---

## 📂 Project Structure

foundry-fund-me/
├── src/
│ ├── FundMe.sol # Core crowdfunding contract
│ └── PriceConverter.sol # Library for ETH/USD conversions
│
├── script/
│ ├── DeployFundMe.s.sol # Deployment script
│ └── HelperConfig.s.sol # Helper for multiple networks
│
├── test/
│ ├── FundMeTest.t.sol # Unit & integration tests
│ └── MockV3Aggregator.sol # Mock Chainlink contract for testing
│
└── foundry.toml # Foundry configuration file

yaml
Copy code

---

## ⚙️ Setup & Deployment

### 1️⃣ Clone the Repository
```bash
git clone https://github.com/<your-username>/foundry-fund-me.git
cd foundry-fund-me
2️⃣ Install Dependencies
bash
Copy code
forge install
3️⃣ Compile Contracts
bash
Copy code
forge build
4️⃣ Run Tests
bash
Copy code
forge test -vv
5️⃣ Deploy Locally
bash
Copy code
forge script script/DeployFundMe.s.sol --fork-url http://127.0.0.1:8545 --broadcast
🧪 Testing Highlights
✅ Minimum funding value (in USD) enforced via Chainlink oracle

✅ Fallback and receive functions tested

✅ Owner-only withdrawal logic validated

✅ Mocks used for deterministic local tests

📖 Learning Outcomes
Hands-on experience with Foundry smart contract testing

Understanding price feed oracles integration

Gained expertise in gas optimization and Solidity best practices

Learned deployment scripting & testing frameworks

👤 Author
Amaan (a.k.a. Poison | 0xPoison)
🧠 Web3 Security Researcher | Smart Contract Auditor | Blockchain Developer
🔗 GitHub • Twitter

🪙 Acknowledgements
Special thanks to Cyfrin Updraft and Patrick Collins for their incredible educational content and open-source frameworks that empower blockchain builders.