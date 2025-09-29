# 💰 Account Savings - Solidity Project - BA - B2Final

**Account Savings** is a project that simulates a user's savings account.  

It was built in **Solidity** and tested using **Remix IDE**.  

The contract allows users to **deposit, withdraw and send money** while applying modifiers to validate business logic.

---

## 🚀 Features

- ✅ Developed in **Solidity**  
- 🛠️ Compiled & tested in **Remix**  
- 🔐 Includes **modifiers** to validate rules  
- 📜 Keeps a **history of movements** using an internal array  

---

## ⚙️ Modifiers

| Modifier | Description |
|----------|-------------|
| `checkAmount` | Ensures that the entered amount is valid (greater than 0). |
| `canWithdrawOrSendMoney` | Checks that the user has enough balance before withdrawing or sending money. |

---

## 📌 Main Methods

| Method | Visibility | Description |
|--------|-------------|-------------|
| `depositMoney(int amount)` | `public` | Allows the user to deposit money into their account. |
| `withdrawMoney(int amount)` | `public` | Allows the user to withdraw money, validating that there is enough balance. |
| `sendMoney(int amount)` | `public` | Simulates send money to another account, checking balance with modifiers. |
| `registerAccountMovement(int amount)` | `private` | Internal method to record every movement (deposit, withdrawal, send) into the history. |

---

## 📊 Example Flow

1. User **deposits** 100.  
2. User tries to **withdraw** 50 → ✅ allowed.  
3. User tries to **send** 70 but only has 50 → ❌ rejected by `canWithdrawOrSendMoney`.  
4. All movements are logged into the history array.  

---

## 🛠️ Tools Used

- [Solidity ^0.8.24](https://docs.soliditylang.org/)  
- [Remix IDE](https://remix.ethereum.org/)  

---

## ✨ Author

This project was created for educational purposes to demostrate:  
- Use of **modifiers** and **functions**  
- Handling of **data types** (`int`, `uint`, `string`, `bool`)  

---
by **Julioce98**

**Blockchain Accelerator**