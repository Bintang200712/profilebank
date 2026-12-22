//SPDX-License-Identifier: MIT
pragma solidity >=0.8.34 <0.10.0;

contract profilebank{
    address private _owner;
    mapping (address => uint256) private balances;
    mapping (address => string) private name;
    mapping (address => uint256) private calculation;
    event name_change (address indexed, string, string);
    event deposit_notification (address indexed, uint);
    event withdraw_notification (address indexed, uint);

    constructor () {
        _owner = msg.sender;
    }

    function getowner () public view returns (address) {
        return _owner;
    }

    function setname (string memory _setname) public {
        name [msg.sender] = _setname;
        require (bytes (name[msg.sender]).length > 0, "daftarkan nama terlebih dahulu");
    }

    function rename (string memory newname) public {
        name [msg.sender] = newname;
        emit name_change (msg.sender, name [msg.sender], newname);
    }

    function deposit () public payable {
        require (msg.value > 0, "masukan total saldo anda");
        require (bytes (name[msg.sender]).length > 0, "daftarkan nama terlebih dahulu");
        calculation [msg.sender] += 1;
        balances [msg.sender] += msg.value;
        emit deposit_notification (msg.sender, balances [msg.sender]);
    }

    function withdraw (uint256 _amount) public {
        require (_amount > 0, "masukan total penarikan anda");
        require (balances [msg.sender] >= _amount, "saldo anda tidak cukup");
        calculation [msg.sender] += 1;
        balances [msg.sender] -= _amount;
        (bool success, ) = payable(msg.sender).call {value:_amount}("");
        require (success, "transaksi gagal");
        emit withdraw_notification (msg.sender, _amount);
    }

    function reset () public {
        require (msg.sender == _owner, "hanya owner");
        calculation [msg.sender] = 0;
    }

    function getsummary () public view returns (string memory nama, uint saldo, uint berapaxtransaksi) {
        return (name [msg.sender], balances [msg.sender], calculation [msg.sender]);
    }

    function total () public view returns (uint) {
        return balances [msg.sender];
    }
}