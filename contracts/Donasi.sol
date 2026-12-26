// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Donasi {
    address public penyelenggara = msg.sender;
    uint256 public immutable target = 0.02 ether;
    uint256 public immutable batasWaktu = block.timestamp + 30 minutes;
    uint256 public terkumpul;

    // Buku catatan: alamat siapa menyumbang berapa
    mapping(address => uint256) public sumbangan;

    function donasi() external payable {
        require(block.timestamp < batasWaktu, "Donasi sudah ditutup");
        sumbangan[msg.sender] += msg.value;
        terkumpul += msg.value;
    }

    // Penyelenggara mengambil, hanya kalau target tercapai
    function cairkan() external {
        require(msg.sender == penyelenggara, "Bukan penyelenggara");
        require(terkumpul >= target, "Target belum tercapai");
        (bool ok, ) = penyelenggara.call{value: address(this).balance}("");
        require(ok, "Gagal kirim");
    }

    // Penyumbang mengambil kembali, hanya kalau target gagal
    function mintaKembali() external {
        require(block.timestamp >= batasWaktu, "Belum lewat batas waktu");
        require(terkumpul < target, "Target tercapai");
        uint256 jumlah = sumbangan[msg.sender];
        require(jumlah > 0, "Tidak ada sumbangan");
        sumbangan[msg.sender] = 0;
        (bool ok, ) = msg.sender.call{value: jumlah}("");
        require(ok, "Gagal kirim");
    }
}