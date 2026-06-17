# zkCross: A Novel Architecture for Cross-Chain Privacy-Preserving Auditing

Implementation of the zkCross architecture from USENIX Security 2024.

> Yihao Guo, Minghui Xu, Xiuzhen Cheng, Dongxiao Yu, Wangjie Qiu, Gang Qu, Weibing Wang, Mingming Song.
> *33rd USENIX Security Symposium (USENIX Security 24)*, 2024, pp. 6219-6235.

## Overview

zkCross extends the Ethereum Virtual Machine with native Zero-Knowledge Proof verification at the protocol level, replacing expensive EVM-bytecode ZKP verification with dedicated precompiled contracts that call into libsnark directly.

## Architecture

```
xJsnark Circuits (zkCross, zkRollup)
    |
    v
libsnark (C++) -- R1CS compilation, proof generation/verification
    |
    +-- CGO --> EVM Precompile (0x14: verhfProof)
                      |
                      v
            Solidity Contracts (ZKHashTimeLock, ZKSPVVerifier, ZKRollupVerifier)
```

## Repository Structure


| Directory                                           | Description                                                      |
| --------------------------------------------------- | ---------------------------------------------------------------- |
| `geth_solidity/go-ethereum/core/vm/contracts.go`    | Native ZK precompiled contracts added to the EVM                 |
| `geth_solidity/go-ethereum/zktx/`                   | CGO bridge to libsnark for proof verification                    |
| `geth_solidity/Solidity/src/`                       | Solidity contracts invoking ZK precompiles                       |
| `xjsnark/languages/xjsnark/sandbox/models/xjsnark/` | zk-SNARK circuit definitions (zkcross, zkrollup1, zksnarkverify) |

## Solidity Contracts

- **ZKHashTimeLock** -- Privacy-preserving HTLC. The receiver proves preimage knowledge via ZKP without revealing it on-chain. A "stealth" mode hides even the hash commitment and receiver identity.
- **ZKSPVVerifier** -- Cross-chain light client that verifies block headers and transaction inclusion via ZK proofs, without storing full block headers. Supports a stealth mode where the specific transaction and block remain hidden.
- **ZKRollupVerifier** -- Privacy-preserving aggregated auditing. Multiple audit records across chains are batched and verified in a single ZK proof, advancing a cumulative audit state root without exposing individual audit details on-chain.

## Dependencies

- Go-Ethereum (custom fork)
- Solidity Compiler 0.4.24 (custom fork)
- xJsnark (JetBrains MPS 3.3.5)
- libsnark

## Citation

```bibtex
@inproceedings{guo2024zkcross,
  title     = {{zkCross}: A Novel Architecture for {Cross-Chain} {Privacy-Preserving} Auditing},
  author    = {Guo, Yihao and Xu, Minghui and Cheng, Xiuzhen and Yu, Dongxiao and Qiu, Wangjie and Qu, Gang and Wang, Weibing and Song, Mingming},
  booktitle = {33rd USENIX Security Symposium (USENIX Security 24)},
  pages     = {6219--6235},
  year      = {2024},
  publisher = {USENIX Association}
}
```
