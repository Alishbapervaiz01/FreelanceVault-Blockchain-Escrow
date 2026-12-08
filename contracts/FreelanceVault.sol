
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract FreelanceVault {

    uint public projectCounter;

    struct Project {
        uint id;
        string title;
        address client;
        address freelancer;
        uint totalAmount;
        bool paymentDeposited;
        bool exists;
    }

    struct Milestone {
        string description;
        uint amount;
        bool submitted;
        bool approved;
        bool paid;
    }

    mapping(uint => Project) public projects;

    mapping(uint => Milestone[]) private milestones;

    event ProjectCreated(
        uint projectId,
        address client,
        address freelancer
    );

    event PaymentDeposited(
        uint projectId,
        uint amount
    );

    event MilestoneSubmitted(
        uint projectId,
        uint milestoneIndex
    );

    event MilestoneApproved(
        uint projectId,
        uint milestoneIndex
    );

    event PaymentReleased(
        uint projectId,
        uint milestoneIndex,
        uint amount
    );

    event RevisionRequested(
        uint projectId,
        uint milestoneIndex
    );

    // 1. Client creates a project
    function createProject(
        string memory _title,
        address _freelancer,
        string[] memory _descriptions,
        uint[] memory _amounts
    ) public {

        require(_freelancer != address(0), "Invalid freelancer");
        require(_freelancer != msg.sender, "Client cannot be freelancer");
        require(bytes(_title).length > 0, "Title required");
        require(_descriptions.length > 0, "Add milestones");
        require(
            _descriptions.length == _amounts.length,
            "Milestone data mismatch"
        );

        uint total;

        for (uint i = 0; i < _amounts.length; i++) {
            require(_amounts[i] > 0, "Invalid milestone amount");
            total += _amounts[i];
        }

        projectCounter++;

        projects[projectCounter] = Project({
            id: projectCounter,
            title: _title,
            client: msg.sender,
            freelancer: _freelancer,
            totalAmount: total,
            paymentDeposited: false,
            exists: true
        });

        for (uint i = 0; i < _amounts.length; i++) {
            milestones[projectCounter].push(
                Milestone({
                    description: _descriptions[i],
                    amount: _amounts[i],
                    submitted: false,
                    approved: false,
                    paid: false
                })
            );
        }

        emit ProjectCreated(
            projectCounter,
            msg.sender,
            _freelancer
        );
    }

    // 2. Client deposits the full project payment
    function depositPayment(uint _projectId) public payable {

        Project storage p = projects[_projectId];

        require(p.exists, "Project does not exist");
        require(msg.sender == p.client, "Only client can deposit");
        require(!p.paymentDeposited, "Payment already deposited");
        require(msg.value == p.totalAmount, "Incorrect payment amount");

        p.paymentDeposited = true;

        emit PaymentDeposited(_projectId, msg.value);
    }

    // 3. Freelancer submits a milestone
    function submitMilestone(
        uint _projectId,
        uint _milestoneIndex
    ) public {

        Project storage p = projects[_projectId];

        require(p.exists, "Project does not exist");
        require(msg.sender == p.freelancer, "Only freelancer");
        require(p.paymentDeposited, "Payment not deposited");
        require(
            _milestoneIndex < milestones[_projectId].length,
            "Invalid milestone"
        );

        Milestone storage m = milestones[_projectId][_milestoneIndex];

        require(!m.paid, "Milestone already paid");
        require(!m.submitted, "Already submitted");

        m.submitted = true;

        emit MilestoneSubmitted(_projectId, _milestoneIndex);
    }

    // 4. Client approves a submitted milestone
    function approveMilestone(
        uint _projectId,
        uint _milestoneIndex
    ) public {

        Project storage p = projects[_projectId];

        require(p.exists, "Project does not exist");
        require(msg.sender == p.client, "Only client can approve");
        require(
            _milestoneIndex < milestones[_projectId].length,
            "Invalid milestone"
        );

        Milestone storage m = milestones[_projectId][_milestoneIndex];

        require(m.submitted, "Milestone not submitted");
        require(!m.paid, "Already paid");

        m.approved = true;

        emit MilestoneApproved(_projectId, _milestoneIndex);
    }

    // 5. Client requests a revision
    function requestRevision(
        uint _projectId,
        uint _milestoneIndex
    ) public {

        Project storage p = projects[_projectId];

        require(p.exists, "Project does not exist");
        require(msg.sender == p.client, "Only client can request revision");
        require(
            _milestoneIndex < milestones[_projectId].length,
            "Invalid milestone"
        );

        Milestone storage m = milestones[_projectId][_milestoneIndex];

        require(m.submitted, "Milestone not submitted");
        require(!m.paid, "Already paid");

        m.submitted = false;
        m.approved = false;

        emit RevisionRequested(_projectId, _milestoneIndex);
    }

    // 6. Release approved milestone payment
    function releasePayment(
        uint _projectId,
        uint _milestoneIndex
    ) public {

        Project storage p = projects[_projectId];

        require(p.exists, "Project does not exist");
        require(
            _milestoneIndex < milestones[_projectId].length,
            "Invalid milestone"
        );
        require(p.paymentDeposited, "Payment not deposited");

        Milestone storage m = milestones[_projectId][_milestoneIndex];

        require(m.approved, "Milestone not approved");
        require(!m.paid, "Payment already released");

        m.paid = true;

        (bool success, ) = payable(p.freelancer).call{
            value: m.amount
        }("");

        require(success, "Payment transfer failed");

        emit PaymentReleased(
            _projectId,
            _milestoneIndex,
            m.amount
        );
    }

    // 7. View milestone details
    function getMilestone(
        uint _projectId,
        uint _milestoneIndex
    ) public view returns (
        string memory description,
        uint amount,
        bool submitted,
        bool approved,
        bool paid
    ) {

        require(projects[_projectId].exists, "Project does not exist");
        require(
            _milestoneIndex < milestones[_projectId].length,
            "Invalid milestone"
        );

        Milestone storage m = milestones[_projectId][_milestoneIndex];

        return (
            m.description,
            m.amount,
            m.submitted,
            m.approved,
            m.paid
        );
    }

    // 8. View total number of milestones
    function getMilestoneCount(
        uint _projectId
    ) public view returns (uint) {

        require(projects[_projectId].exists, "Project does not exist");

        return milestones[_projectId].length;
    }
}
