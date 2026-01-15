CREATE SCHEMA Session11_DB;
USE Session11_DB;
-- BẢNG ACCOUNT
CREATE TABLE accounts(
`accountID`	INT AUTO_INCREMENT PRIMARY KEY,
`customerName` VARCHAR(100),
`balance` decimal(10,2)
);
DROP TABLE accounts;
DROP TABLE transactions;

-- BẢNG TRANSACTION
CREATE TABLE transactions(
`transactionID` INT AUTO_INCREMENT PRIMARY KEY,
`amount` DECIMAL(10,2),
`transactionDate` datetime,
`fromAccountID` INT,
FOREIGN KEY (fromAccountID) REFERENCES accounts(accountID),
`toAccountID` INT,
FOREIGN KEY (toAccountID) REFERENCES accounts(accountID)
);

INSERT INTO accounts (customerName, balance) VALUES
('Nguyen Van An', 5000000.00),
('Tran Thi Binh', 12000000.50),
('Le Quang Huy', 3000000.00),
('Pham Minh Chau', 8500000.75),
('Hoang Duc Long', 15000000.00),
('Do Thi Mai', 2200000.00),
('Vu Thanh Tung', 9800000.25),
('Bui Ngoc Linh', 4300000.00),
('Dang Tien Dat', 7600000.00),
('Nguyen Thi Hoa', 20000000.00);


-- Cộng thêm 1.000.000 VNĐ vào tài khoản có account_id = 1
-- Nếu không có lỗi, lưu thay đổi bằng COMMIT
-- Kiểm tra số dư trước và sau khi giao dịch

START TRANSACTION;
-- Kiểm tra số dư trước khi khi chuyển tiền 
SELECT customerName,balance 
FROM accounts
WHERE accountID = 1;
-- Cộng thêm 1.000.000 VNĐ vào tài khoản có account_id = 1
UPDATE accounts
SET balance = balance + 1000000
WHERE accountID = 1;
-- Commit
COMMIT;
-- Kiểm tra số dư sau khi chuyển khoản 
SELECT customerName,balance 
FROM accounts
WHERE accountID = 1;