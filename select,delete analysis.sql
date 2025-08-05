SELECT * FROM customer;
SELECT * FROM branch;
SELECT * FROM departments;
SELECT * FROM atm;
SELECT * FROM lockers;
SELECT * FROM accounts;
SELECT * FROM employee;
SELECT * FROM card_info;-- can have 2 cards as well
SELECT * FROM loan;
SELECT * FROM transactions;
SELECT * FROM Audit; --- can be inserted,deleeted and altered
SELECT * FROM Role; -- Fixed
SELECT * FROM Permission; --
SELECT * FROM Role_Permission; -- max 100
SELECT * FROM [User];--
SELECT * FROM Service;
SELECT * FROM Service_Transaction;--
SELECT * FROM Offer;
SELECT * FROM Customer_Offer;--
SELECT * FROM customer;
SELECT * FROM accounts;



------------------------------------------------------------


---- Disable foreign key checks to avoid constraint violations
--EXEC sp_MSForEachTable 'ALTER TABLE ? NOCHECK CONSTRAINT ALL';
--DELETE FROM ATM;

---- Delete all records from all tables
----DELETE FROM Customer
--DELETE FROM Offer;
--DELETE FROM Service_Transaction;
--DELETE FROM Service;
--DELETE FROM [User];
--DELETE FROM Role_Permission;
--DELETE FROM Permission;
--DELETE FROM Role;
--DELETE FROM Audit;
--DELETE FROM Transactions;
--DELETE FROM Loan;
--DELETE FROM Card_Info;
--DELETE FROM Employee;
--DELETE FROM Accounts;
--DELETE FROM Lockers;
--DELETE FROM ATM;
--DELETE FROM Departments;
--DELETE FROM Branch;
--DELETE FROM Customer_Offer;



---- Re-enable foreign key checks
--EXEC sp_MSForEachTable 'ALTER TABLE ? WITH CHECK CHECK CONSTRAINT ALL';



-------------------------------------------------------------------------
