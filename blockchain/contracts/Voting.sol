// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Voting {
    // 候选人结构体
    struct Candidate {
        uint256 id;
        string name;
        uint256 voteCount;
    }

    // 合约管理员
    address public admin;
    // 候选人数组列表
    Candidate[] public candidates;
    // 记录已投票的地址
    mapping(address => bool) public hasVoted;

    // 事件
    event CandidateAdded(uint256 id, string name);
    event Voted(address indexed voter, uint256 candidateId);

    // 修饰器：仅管理员
    modifier onlyAdmin() {
        require(msg.sender == admin, "Only admin can call this function");
        _;
    }

    // 构造函数：设置合约管理员
    constructor() {
        admin = msg.sender;
    }

    // 添加候选人函数
    function addCandidate(string memory name) public onlyAdmin {
        uint256 candidateId = candidates.length;
        candidates.push(Candidate({
            id: candidateId,
            name: name,
            voteCount: 0
        }));
        emit CandidateAdded(candidateId, name);
    }

    // 投票函数
    function vote(uint256 candidateId) public {
        require(!hasVoted[msg.sender], "you have already voted");
        require(candidateId < candidates.length, "Invalid candidate ID");
        candidates[candidateId].voteCount++;
        hasVoted[msg.sender] = true;
        emit Voted(msg.sender, candidateId);
    }

    // 获取所有候选人信息
    function getCandidates() public view returns (Candidate[] memory) {
        return candidates;
    }

    // 获取候选人数量
    function getCandidateCount() public view returns (uint256) {
        return candidates.length;
    }

    // 获取单个候选人信息
    function getCandidate(uint256 candidateId) public view returns (Candidate memory) {
        require(candidateId < candidates.length, "Invalid candidate ID");
        return candidates[candidateId];
    }

    // 检查地址是否已投票
    function checkIsVoted(address voter) public view returns (bool) {
        return hasVoted[voter];
    }
}