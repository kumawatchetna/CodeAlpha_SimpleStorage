# CodeAlpha – Simple Storage Smart Contract (Task 1)

A beginner-friendly Solidity project that stores an unsigned integer and allows a user to increment or decrement it by one.

## Requirements covered

- Declares an integer state variable (`storedValue`).
- Provides `increment()` to add 1.
- Provides `decrement()` to subtract 1.
- Exposes the value through the automatically generated public getter `storedValue()`.
- Can be compiled, deployed, and tested in Remix IDE.

## Project structure

```text
CodeAlpha_SimpleStorage/
├── contracts/
│   └── SimpleStorage.sol
├── README.md
├── LICENSE
└── .gitignore
```

## Technology

- Solidity `^0.8.20`
- Remix IDE
- Ethereum Virtual Machine (EVM)

## Run and deploy using Remix IDE

1. Open https://remix.ethereum.org/.
2. In the File Explorer, create a folder named `contracts` if it does not already exist.
3. Create `SimpleStorage.sol` inside `contracts`.
4. Copy the complete code from `contracts/SimpleStorage.sol` in this project into the Remix file.
5. Open the **Solidity Compiler** tab.
6. Select compiler version `0.8.20` (or a compatible 0.8.x version) and click **Compile SimpleStorage.sol**.
7. Open **Deploy & Run Transactions**.
8. For a simple local test, select **Remix VM** as the environment.
9. Select `SimpleStorage` in the contract dropdown and click **Deploy**.
10. Under **Deployed Contracts**, expand the deployed contract to see its functions.

## Test the contract

The initial value is `0`.

| Step | Action | Expected `storedValue()` |
|---|---|---:|
| 1 | Read `storedValue` | 0 |
| 2 | Click `increment` | 1 |
| 3 | Click `increment` again | 2 |
| 4 | Click `decrement` | 1 |
| 5 | Click `decrement` again | 0 |

The `storedValue` button is the public getter. Click it after each transaction to read the current value.

### Boundary test

When `storedValue` is `0`, click `decrement`. The transaction should revert with:

`SimpleStorage: value is already zero`

This prevents the unsigned integer from going below zero.

## Important notes

- `increment()` and `decrement()` change blockchain state, so they are transactions.
- `storedValue()` only reads state and does not require a state-changing transaction.
- Remix VM is a local development environment. It is suitable for demonstrating and testing this task; it does not publish the contract to a public Ethereum network.
- Do not use real funds for a beginner project. If deploying to a public testnet, use a test network and test ETH only.

## Submission checklist

- [ ] Solidity file compiles successfully.
- [ ] Contract is deployed in Remix VM.
- [ ] Increment test works.
- [ ] Decrement test works.
- [ ] Public getter displays the updated value.
- [ ] Decrement at zero reverts as expected.
- [ ] Source code is uploaded to a GitHub repository named `CodeAlpha_SimpleStorage`.

## GitHub upload

Create a repository named `CodeAlpha_SimpleStorage`, then upload the contents of this project folder. Include the Solidity source and README.

## Project objective

This project demonstrates basic Solidity state variables, public visibility, functions, arithmetic operations, and deployment/testing using Remix IDE.
