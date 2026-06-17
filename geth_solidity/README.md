
> A customized execution layer (Go-Ethereum) and Solidity compiler natively supporting Zero-Knowledge Proof (ZKP) verification.

## Background

As the blockchain ecosystem expands, interoperability between different networks and Layer-2 scaling solutions have become critical. In these complex interactions, Zero-Knowledge Proofs (ZKPs) serve as the foundational cryptographic tool to ensure data validity and security.

However, verifying ZKPs purely at the application layer (via EVM bytecode) is notoriously inefficient and gas-heavy. This project addresses this bottleneck by extending the EVM ecosystem with native ZK verification capabilities.

**Core Application Scenarios:**
* **Cross-Chain Interoperability:** Natively verify heterogeneous light client states, cross-chain communication packets, and state roots directly on the EVM.
* **Cross-Chain Atomic Swaps:** Provide low-cost, trustless cryptographic verification for decentralized cross-chain asset exchanges.
* **State Channels:** Enable complex off-chain state computations with rapid, low-cost ZK settlements on-chain.

## Features & Design

Instead of relying on complex and expensive mathematical operations within standard smart contracts, this project optimizes the architecture by pushing the verification logic down to the protocol level:

* **ZK Precompiled Contract (Geth Modification):** We introduced a dedicated precompiled smart contract within the EVM state machine. This precompile contains the underlying cryptographic logic required for ZKP verification, allowing the node to execute it natively and efficiently.
* **Native Solidity Support (Solc Modification):** We simultaneously extended the Solidity compiler. Developers can now interact with the new precompiled contract using a standard, straightforward interface, enabling them to verify proofs directly within their smart contracts without dealing with low-level assembly or complex memory management.
