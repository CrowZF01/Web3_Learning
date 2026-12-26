// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Celengan {
    address public pemilik = msg.sender;

    // Siapa saja boleh menabung
    function nabung() external payable {}

    function saldo() external view returns (uint256) {
        return address(this).balance;
    }

    // Hanya pemilik yang boleh mengambil
    function ambil() external {
        require(msg.sender == pemilik, "Bukan pemilik");
        (bool ok, ) = pemilik.call{value: address(this).balance}("");
        require(ok, "Gagal kirim");
    }
}