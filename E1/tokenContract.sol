// SPDX-License-Identifier: Unlicenced
pragma solidity 0.8.30;
contract TokenContract {
    address public owner;
    struct Receivers {
        string name;
        uint256 tokens;
    }
    mapping(address => Receivers) public users;

    modifier onlyOwner() {
        require(msg.sender == owner);
        _;
    }

    constructor() {
        owner = msg.sender;
        users[owner].tokens = 100;
    }

    function double(uint _value) public pure returns (uint) {
        return _value * 2;
    }

    function register(string memory _name) public {
        users[msg.sender].name = _name;
    }

    function giveToken(address _receiver, uint256 _amount) public onlyOwner {
        require(users[owner].tokens >= _amount);
        users[owner].tokens -= _amount;
        users[_receiver].tokens += _amount;
      }

    function buyTokens(uint256 _amount) external payable {
        uint token_price = 5 ether;
        require(_amount > 0, "Amount must be greater than 0");
        uint256 required = token_price * _amount;
        require(msg.value >= required, "Insufficient funds");
        users[owner].tokens -= _amount;
        users[msg.sender].tokens += _amount;
    }
     function contractBalance() public view returns (uint256) {
        return address(this).balance;
    }