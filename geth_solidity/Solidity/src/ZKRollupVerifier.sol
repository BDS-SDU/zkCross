pragma solidity ^0.4.24;

/// @title ZKRollupVerifier -- On-chain ZK-rollup state transition verifier
/// @notice Accepts rollup batches and verifies state transitions using ZK proofs
///         via the native verhfProof precompile (0x14).
/// @dev    The zkRollup1 circuit proves: "applying batchData to prevStateRoot
///         yields newStateRoot, and all transactions in the batch are valid."
contract ZKRollupVerifier {

    struct Batch {
        bytes32 prevStateRoot;
        bytes32 newStateRoot;
        bytes32 batchDataHash;
        uint256 submissionTime;
        address submitter;
    }

    address public owner;
    bytes32 public stateRoot;
    uint256 public batchIndex;
    Batch[] public batches;
    bool    public initialised;

    event GenesisState(bytes32 stateRoot);
    event BatchSubmitted(
        uint256 indexed batchId,
        address indexed submitter,
        bytes32 prevStateRoot,
        bytes32 newStateRoot,
        bytes32 batchDataHash
    );
    event BatchVerified(uint256 indexed batchId, bytes32 newStateRoot);

    constructor() public {
        owner = msg.sender;
    }

    modifier onlyOwner() { require(msg.sender == owner); _; }
    modifier active()     { require(initialised);         _; }

    function initGenesis(bytes32 _genesisStateRoot)
        external
        onlyOwner
    {
        require(!initialised);
        require(_genesisStateRoot != bytes32(0));
        stateRoot   = _genesisStateRoot;
        initialised = true;
        emit GenesisState(_genesisStateRoot);
    }

    function submitBatch(
        bytes   _proof,
        bytes32 _prevStateRoot,
        bytes32 _newStateRoot,
        bytes32 _batchDataHash
    )
        external
        active
    {
        require(_prevStateRoot == stateRoot);
        require(_newStateRoot  != bytes32(0));
        require(_newStateRoot  != _prevStateRoot);

        bytes memory proofInput = abi.encodePacked(
            bytes1(0x03),
            _prevStateRoot,
            _newStateRoot,
            _batchDataHash,
            _proof
        );

        require(_callVerhfProof(proofInput));

        uint256 id = batchIndex;
        batches.push(Batch({
            prevStateRoot:  _prevStateRoot,
            newStateRoot:   _newStateRoot,
            batchDataHash:  _batchDataHash,
            submissionTime: block.timestamp,
            submitter:      msg.sender
        }));

        stateRoot  = _newStateRoot;
        batchIndex = id + 1;

        emit BatchSubmitted(id, msg.sender, _prevStateRoot, _newStateRoot, _batchDataHash);
        emit BatchVerified(id, _newStateRoot);
    }

    function getStateRoot()  external view returns (bytes32)   { return stateRoot; }
    function getBatchCount() external view returns (uint256)    { return batches.length; }

    function getBatch(uint256 _id)
        external
        view
        returns (bytes32 prevRoot, bytes32 newRoot, bytes32 dataHash, uint256 ts, address sub)
    {
        require(_id < batches.length);
        Batch memory b = batches[_id];
        return (b.prevStateRoot, b.newStateRoot, b.batchDataHash, b.submissionTime, b.submitter);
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

    function() external payable {}
}
