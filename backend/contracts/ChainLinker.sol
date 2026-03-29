// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ChainLinker {
    struct Project {
        address owner;
        string title;
        string description;
        uint256 goal; 
        uint256 raisedAmount; 
        bool exists;
    }

    mapping(uint256 => Project) public projects;
    uint256 public nextProjectId;

    // Create a new project
    function createProject(string memory _title, string memory _description, uint256 _goal) public {
        projects[nextProjectId] = Project({
            owner: msg.sender,
            title: _title,
            description: _description,
            goal: _goal,
            raisedAmount: 0,
            exists: true
        });
        nextProjectId++;
    }

    // Function for donors to send ETH
    function donateToProject(uint256 _id) public payable {
        require(projects[_id].exists, "Project does not exist");
        require(msg.value > 0, "Must donate something");
        projects[_id].raisedAmount += msg.value;
    }

    // Function for owners to take their money
    function withdrawFunds(uint256 _id) public {
        Project storage project = projects[_id];
        require(msg.sender == project.owner, "Only the owner can withdraw");
        uint256 amount = project.raisedAmount;
        require(amount > 0, "No funds to withdraw");
        
        project.raisedAmount = 0;
        (bool success, ) = payable(msg.sender).call{value: amount}("");
        require(success, "Transfer failed");
    }

    // This allows the frontend to show the list of all projects
    function getAllProjects() public view returns (Project[] memory) {
        Project[] memory allProjects = new Project[](nextProjectId);
        for (uint256 i = 0; i < nextProjectId; i++) {
            allProjects[i] = projects[i];
        }
        return allProjects;
    }
}