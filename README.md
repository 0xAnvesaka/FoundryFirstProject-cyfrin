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

## ⚙️ Setup & Deployment

### 1️⃣ Clone the Repository
```bash

git clone https://github.com/<your-username>/foundry-fund-me.git

cd foundry-fund-me

forge install

forge build

forge test -vv

forge script script/DeployFundMe.s.sol --fork-url http://127.0.0.1:8545 --broadcast


---

## 🧪 Testing Highlights

- ✅ Minimum funding value (in USD) enforced via Chainlink oracle  
- ✅ Fallback and receive functions tested  
- ✅ Owner-only withdrawal logic validated  
- ✅ Mocks used for deterministic local tests  

---

## 📖 Learning Outcomes

- Gained hands-on experience with **Foundry smart contract testing**
- Understood **Chainlink price feed oracle** integration
- Improved knowledge of **gas optimization and Solidity best practices**
- Learned **deployment scripting & testing workflows**

---

## 👤 Author

**Amaan (a.k.a. anvesaka | 0xPoison)**  
🧠 *Web3 Security Researcher | Smart Contract Auditor | Blockchain Developer*  
🔗 [Twitter](https://twitter.com/amaan_shk2)

---

## 🪙 Acknowledgements

Special thanks to **Cyfrin Updraft** and **Patrick Collins** for their incredible educational content and open-source frameworks that empower blockchain builders.

---

> 💬 “Build. Break. Learn. Repeat.” — 0xPoison
