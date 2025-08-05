--Tansaction Deposit
SELECT Transaction_ID, Customer_ID, acc_no, Amount, Transaction_date, Transaction_type
FROM Transactions
WHERE Transaction_date BETWEEN '2023-07-01' AND '2023-07-31' and Transaction_type='Deposit';

--Tansaction Withrawal
SELECT Transaction_ID, Customer_ID, acc_no, Amount, Transaction_date, Transaction_type
FROM Transactions
WHERE Transaction_date BETWEEN '2023-07-01' AND '2023-07-31' and Transaction_type='Withdrawal';

SELECT SUM(CASE WHEN Transaction_type = 'Deposit' THEN Amount ELSE 0 END) AS Total_Deposits,
SUM(CASE WHEN Transaction_type = 'Withdrawal' THEN Amount ELSE 0 END) AS Total_Withdrawals
FROM Transactions WHERE Transaction_date BETWEEN '2023-07-01' AND '2023-07-31';

SELECT Accounts.acc_no, Accounts.sort_code, Customer.customer_name, 
Customer_Offer.status, Offer.description
FROM Accounts
JOIN Customer ON Accounts.Customer_ID = Customer.Customer_ID
JOIN Customer_Offer ON Customer.Customer_ID = Customer_Offer.Customer_ID
JOIN Offer ON Customer_Offer.Offer_ID = Offer.Offer_ID
where Customer_Offer.status='Expired';


CREATE PROCEDURE CustomerOffers
@Status VARCHAR(30) = NULL
AS BEGIN SELECT Accounts.acc_no, Accounts.sort_code, 
Customer.customer_name, Customer_Offer.status, Offer.description
FROM Accounts JOIN 
Customer ON Accounts.Customer_ID = Customer.Customer_ID JOIN 
Customer_Offer ON Customer.Customer_ID = Customer_Offer.Customer_ID JOIN 
Offer ON Customer_Offer.Offer_ID = Offer.Offer_ID WHERE 
(@Status IS NULL OR Customer_Offer.status = @Status);
END;

EXEC CustomerOffers @Status = 'Active';
EXEC CustomerOffers @Status = 'Expired';
EXEC CustomerOffers @Status = 'Redeemed';

DROP PROCEDURE GetCustomerOffers;


use master;
-- Disable all foreign key constraints
EXEC sp_MSforeachtable 'ALTER TABLE ? NOCHECK CONSTRAINT ALL';

-- Drop all tables
EXEC sp_MSforeachtable 'DROP TABLE ?';

-- Enable all foreign key constraints (if you need to re-enable them)
EXEC sp_MSforeachtable 'ALTER TABLE ? WITH CHECK CHECK CONSTRAINT ALL';
