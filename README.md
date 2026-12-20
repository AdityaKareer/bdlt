# BDLT: Blockchain Land Titles (RERA smart contract)

A Solidity smart contract prototype for recording property registrations and sales on-chain, inspired by India's RERA (Real Estate Regulatory Authority) framework. Ownership changes are public and tamper-evident, and every registration and sale emits an event that can be audited.

## Contract: `RERA.sol`

- `registerProperty(name, price)`: the caller registers a property and becomes its owner
- `registerBuyer(name)`: registers the caller as a buyer
- `buyProperty(id)`: pays at least the listed price; ownership moves to the buyer and the property is marked sold
- `getPropertyDetails(id)` and `getBuyerDetails(id)`: read the on-chain records
- Events: `PropertyRegistered`, `BuyerRegistered`, `PropertySold`

## Known limitations (prototype)

- The purchase payment stays in the contract instead of being forwarded to the seller
- No access control or verification of who may register a property

## Run it

Open the repo in [Remix IDE](https://remix.ethereum.org), compile `RERA.sol` with Solidity 0.8.x and deploy it to the Remix VM. `contracts/`, `scripts/` and `tests/` are the Remix workspace template.

## Stack

Solidity, Remix IDE, ethers.js / web3.js deploy scripts
