pragma solidity ^0.4.24;

/// @title ZKHashTimeLock -- ZK-based Hashed Time-Locked Contract
/// @notice HTLC where the receiver submits a ZK proof of preimage knowledge
///         instead of revealing the preimage on-chain.
///         Also supports a fully privacy-preserving "stealth" mode where
///         neither the hash commitment nor the receiver identity appears
///         on-chain -- the proof alone authorizes redemption.
/// @dev    Uses the verhfProof precompile at address 0x14 (EVM built-in).
///         Circuit selectors (first byte of precompile input):
///           0x00 -- standard redeem  (hashLock  + proof)
///           0x04 -- stealth  redeem  (proof only)
contract ZKHashTimeLock {

    // ----------------- State -----------------

    address public owner;          // sender
    address public receiver;       // intended receiver (standard mode; zero in stealth mode)
    bytes32 public hashLock;       // H(preimage)          (standard mode; zero in stealth mode)
    uint256 public timelock;       // absolute timestamp, after which refund allowed
    uint256 public amount;         // locked wei
    bool    public redeemed;
    bool    public refunded;

    // ---- Stealth-mode state ----

    // Lock counter: each stealth lock gets a unique id.
    uint256 public stealthLockId;

    // Nullifier set: each stealth proof reveals a nullifier derived
    // from the preimage and lockId.  Once spent, the nullifier is
    // recorded here, preventing double-spend.
    mapping(bytes32 => bool) public nullifiers;

    // True if this contract instance was created via stealthLock
    bool public isStealth;

    // ----------------- Events -----------------

    event Locked(address indexed sender, address indexed receiver, bytes32 hashLock, uint256 timelock, uint256 amount);
    event StealthLocked(address indexed sender, uint256 lockId, uint256 timelock, uint256 amount);
    event Redeemed(address indexed receiver, bytes32 hashLock);
    event StealthRedeemed(uint256 lockId, bytes32 nullifier);
    event Refunded(address indexed sender, bytes32 hashLock);

    // ----------------- Modifiers -----------------

    modifier onlyOwner()    { require(msg.sender == owner);    _; }
    modifier onlyReceiver() { require(msg.sender == receiver); _; }
    modifier notRedeemed()  { require(!redeemed);              _; }
    modifier notRefunded()  { require(!refunded);              _; }
    modifier expired()      { require(block.timestamp >= timelock); _; }

    // ----------------- Constructor -----------------

    constructor() public payable {
        owner = msg.sender;
    }

    // ==================== Standard Lock ====================

    function lock(bytes32 _hashLock, uint256 _timelock, address _receiver)
        external
        payable
    {
        require(msg.value > 0);
        require(_timelock > block.timestamp);
        require(_receiver != address(0));
        require(_receiver != msg.sender);
        require(_hashLock != bytes32(0));

        owner    = msg.sender;
        receiver = _receiver;
        hashLock = _hashLock;
        timelock = _timelock;
        amount   = msg.value;

        emit Locked(msg.sender, _receiver, _hashLock, _timelock, msg.value);
    }

    // ==================== Stealth Lock ====================

    /// @notice Lock funds in fully privacy-preserving mode:
    ///         - No on-chain hashLock -- the commitment is embedded in the proof.
    ///         - No on-chain receiver -- anyone who produces a valid proof may claim.
    ///         The sender shares (lockId, hashLock) off-chain with the receiver.
    function stealthLock(uint256 _timelock)
        external
        payable
    {
        require(msg.value > 0);
        require(_timelock > block.timestamp);

        owner         = msg.sender;
        receiver      = address(0);
        hashLock      = bytes32(0);
        timelock      = _timelock;
        amount        = msg.value;
        stealthLockId = uint256(keccak256(abi.encodePacked(msg.sender, msg.value, block.number, _timelock)));
        isStealth     = true;

        emit StealthLocked(msg.sender, stealthLockId, _timelock, msg.value);
    }

    // ==================== Standard Redeem ====================

    function redeem(bytes _proof)
        external
        onlyReceiver
        notRedeemed
        notRefunded
    {
        // circuit selector 0x00 | hashLock | proof
        bytes memory proofInput = abi.encodePacked(bytes1(0x00), hashLock, _proof);
        require(_callVerhfProof(proofInput));

        redeemed = true;
        receiver.transfer(amount);
        emit Redeemed(receiver, hashLock);
    }

    // ==================== Stealth Redeem ====================

    /// @notice Redeem a stealth lock using only a ZK proof.
    ///         No on-chain hashLock.  No designated receiver.  Anyone who
    ///         can produce a valid proof can claim the funds -- the proof
    ///         itself encodes all the constraints (preimage knowledge,
    ///         lock binding, nullifier derivation).
    ///
    ///         The ZK circuit proves:
    ///           1.  I know x such that H(x) == hashLock
    ///           2.  nullifier == PRF(x, lockId, contract)
    ///           3.  The nullifier has not been used before.
    function stealthRedeem(bytes _proof, bytes32 _nullifier)
        external
        notRedeemed
        notRefunded
    {
        require(isStealth);
        require(!nullifiers[_nullifier]);

        // circuit selector 0x04 | lockId | nullifier | proof
        bytes memory proofInput = abi.encodePacked(
            bytes1(0x04),
            stealthLockId,
            _nullifier,
            address(this),
            _proof
        );

        require(_callVerhfProof(proofInput));

        nullifiers[_nullifier] = true;
        redeemed = true;
        msg.sender.transfer(amount);
        emit StealthRedeemed(stealthLockId, _nullifier);
    }

    // ==================== Refund ====================

    function refund()
        external
        onlyOwner
        expired
        notRedeemed
        notRefunded
    {
        refunded = true;
        owner.transfer(amount);
        emit Refunded(owner, hashLock);
    }

    // ==================== Precompile call ====================

    function _callVerhfProof(bytes memory _input) internal view returns (bool) {
        uint256[1] memory output;
        bool ok;
        assembly {
            ok := staticcall(gas, 0x14, add(_input, 0x20), mload(_input), output, 32)
        }
        return ok && output[0] == 1;
    }

    // ==================== Utility ====================

    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }

    function() external payable {}
}
