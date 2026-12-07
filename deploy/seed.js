// Prints SQL that creates the two demo login accounts (password: 123456).
// Run inside the backend container so bcryptjs is available.
const bcrypt = require('bcryptjs');
const hash = bcrypt.hashSync('123456', 10);

console.log(
  "INSERT INTO Employees (name,email,password,role,pto_balance,createdAt,updatedAt) VALUES " +
    "('Oshadi','oshadidaminda@gmail.com','" + hash + "','Employee',12,NOW(),NOW())," +
    "('Manager','manager@attendease.com','" + hash + "','Manager',20,NOW(),NOW());"
);
