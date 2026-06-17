pragma solidity ^0.4.24;

/// @title ZKSPVVerifier -- ZK-based cross-chain SPV verification oracle
/// @notice Acts as a gas-efficient cross-chain light client. Verifies block
///         headers and transaction inclusion using ZK proofs instead of storing
///         full block headers or Merkle paths on-chain.
///
///         Also supports a privacy-preserving "stealth" mode where transaction
///         verification reveals nothing about the specific transaction, block,
///         or source chain -- the proof alone demonstrates that some transaction
///         on some registered chain is valid.
///
/// @dev    Uses the verhfProof precompile at 0x14.
///         Circuit selectors:
///           0x01 -- block header verification   (chainId + public inputs + proof)
///           0x02 -- transaction inclusion       (chainId + blockHash + txHash + proof)
///           0x05 -- stealth tx verification     (proof only)
contract ZKSPVVerifier {

    struct ChainState {
        bytes32 latestBlockHash;
        bytes32 latestStateRoot;
        uint256 latestHeight;
        bool    initialized;
    }

    address public owner;
    mapping(uint256 => ChainState) public chains;
    mapping(bytes32 => bool) public verifiedBlocks;
    mapping(bytes32 => bool) public nullifiers;

    event ChainRegistered(uint256 indexed chainId, bytes32 genesisBlock);
    event BlockVerified(uint256 indexed chainId, uint256 height, bytes32 blockHash, bytes32 stateRoot);
    event TransactionVerified(uint256 indexed chainId, bytes32 indexed txHash, bytes32 blockHash);
    event StealthTransactionVerified(bytes32 nullifier);

    constructor() public {
        owner = msg.sender;
    }

    modifier onlyOwner() { require(msg.sender == owner); _; }

    // ==================== Chain Registration ====================

    function registerChain(uint256 _chainId, bytes32 _genesisBlock, bytes32 _genesisRoot)
        external
        onlyOwner
    {
        require(!chains[_chainId].initialized);
        require(_genesisBlock != bytes32(0));

        chains[_chainId] = ChainState({
            latestBlockHash: _genesisBlock,
            latestStateRoot: _genesisRoot,
            latestHeight:    0,
            initialized:     true
        });

        emit ChainRegistered(_chainId, _genesisBlock);
    }

    // ==================== Standard Block Verification ====================

    function submitBlockHeader(
        bytes   _proof,
        uint256 _chainId,
        bytes32 _blockHash,
        bytes32 _stateRoot,
        uint256 _height
    )
        external
    {
        require(chains[_chainId].initialized);
        require(!verifiedBlocks[_blockHash]);
        require(_height == chains[_chainId].latestHeight + 1);

        bytes memory proofInput = abi.encodePacked(
            bytes1(0x01),
            _chainId,
            chains[_chainId].latestBlockHash,
            chains[_chainId].latestStateRoot,
            _blockHash,
            _stateRoot,
            _height,
            _proof
        );

        require(_callVerhfProof(proofInput));

        chains[_chainId].latestBlockHash = _blockHash;
        chains[_chainId].latestStateRoot = _stateRoot;
        chains[_chainId].latestHeight    = _height;
        verifiedBlocks[_blockHash]       = true;

        emit BlockVerified(_chainId, _height, _blockHash, _stateRoot);
    }

    // ==================== Standard Transaction Verification ====================

    function verifyTransaction(
        bytes   _proof,
        uint256 _chainId,
        bytes32 _txHash,
        bytes32 _blockHash
    )
        external
        returns (bool)
    {
        require(chains[_chainId].initialized);
        require(verifiedBlocks[_blockHash]);

        bytes memory proofInput = abi.encodePacked(
            bytes1(0x02),
            _chainId,
            _blockHash,
            _txHash,
            _proof
        );

        bool valid = _callVerhfProof(proofInput);
        if (valid) {
            emit TransactionVerified(_chainId, _txHash, _blockHash);
        }
        return valid;
    }

    // ==================== Stealth Transaction Verification ====================

    /// @notice Verify a transaction WITHOUT revealing txHash, blockHash, or
    ///         chainId on-chain.  The proof alone demonstrates that some
    ///         transaction on some registered chain is valid.
    ///
    ///         The ZK circuit proves:
    ///           1.  txHash is in the Merkle tree of a verified block
    ///               on a registered chain.
    ///           2.  The block has been verified (prevBlockHash + prevStateRoot
    ///               match on-chain state).
    ///           3.  nullifier = PRF(txHash, blockHash, chainId, contract).
    function stealthVerifyTransaction(bytes _proof, bytes32 _nullifier)
        external
        returns (bool)
    {
        require(!nullifiers[_nullifier]);

        bytes memory proofInput = abi.encodePacked(
            bytes1(0x05),
            _nullifier,
            address(this),
            _proof
        );

        bool valid = _callVerhfProof(proofInput);
        if (valid) {
            nullifiers[_nullifier] = true;
            emit StealthTransactionVerified(_nullifier);
        }
        return valid;
    }

    // ==================== Queries ====================

    function getLatestStateRoot(uint256 _chainId) external view returns (bytes32, uint256) {
        ChainState memory cs = chains[_chainId];
        require(cs.initialized);
        return (cs.latestStateRoot, cs.latestHeight);
    }

    function isBlockVerified(bytes32 _blockHash) external view returns (bool) {
        return verifiedBlocks[_blockHash];
    }

    function isNullifierSpent(bytes32 _nullifier) external view returns (bool) {
        return nullifiers[_nullifier];
    }

    // ==================== Internal ====================

    function _callVerhfProof(bytes memory _input) internal view returns (bool) {
        uint256[1] memory output;
        bool ok;
        assembly {
            ok := staticcall(gas, 0x14, add(_input, 0x20), mload(_input), output, 32)
        }
        return ok && output[0] == 1;
    }
}
