//Licence
//SPDX-License-Identifier: MIT

//Version
pragma solidity 0.8.24;

//Contract
contract AccountSavings {
    //Variables

    //Represents the total account money
    int public currentMoney = 0;
    //Represents the account history
    int[] public history;

    //Modifiers

    //Modifier that check if the user wrote a valid amount
    modifier checkAmount(int amount_) {
        if (amount_ < 0) revert();
        _;
    }

    //Modifier that check if the user can withdraw or send money
    modifier canWithdrawOrSendMoney(int amount_) {
        if (amount_ < 0 || (currentMoney - amount_) < 0) revert();
        _;
    }

    //Events
    event onActionEvent(
        string action,
        int moneyBeforeAction,
        int amount,
        int currentMoney
    );

    //Functions
    //External

    //Method that allows the user Deposit money to the account
    function depositMoney(int amount_) public checkAmount(amount_) {
        int moneyBeforeAction = currentMoney;
        currentMoney += amount_;
        emit onActionEvent("add", moneyBeforeAction, amount_, currentMoney);
        registerAccountMovement(amount_);
    }

    //Method that allows the user Withdraw money of the account
    function withdrawMoney(int amount_) public canWithdrawOrSendMoney(amount_) {
        int moneyBeforeAction = currentMoney;
        substractMoney("Withdraw", moneyBeforeAction, amount_);
    }

    //Method that allows the user Send money
    function sendMoney(int amount_) public canWithdrawOrSendMoney(amount_) {
        int moneyBeforeAction = currentMoney;
        substractMoney("Send", moneyBeforeAction, amount_);
    }

    //Internal

    //Method that subtracts internally a money amount
    function substractMoney(
        string memory actionType,
        int moneyBeforeAction,
        int amount_
    ) private {
        currentMoney -= amount_;
        emit onActionEvent(
            actionType,
            moneyBeforeAction,
            amount_,
            currentMoney
        );
        registerAccountMovement(-amount_);
    }

    //Method that registers the user movement
    function registerAccountMovement(int amount_) private {
        history.push(amount_);
    }
}
