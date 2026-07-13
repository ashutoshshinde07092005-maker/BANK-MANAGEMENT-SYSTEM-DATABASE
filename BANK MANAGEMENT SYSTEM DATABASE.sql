-- ==========================================
-- BANK MANAGEMENT SYSTEM DATABASE
-- ==========================================

CREATE DATABASE Bank_Management_System;
USE Bank_Management_System;

-- ==========================================
-- 1. BRANCHES
-- ==========================================
CREATE TABLE branches (
    branch_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    branch_code VARCHAR(20) UNIQUE NOT NULL,
    address VARCHAR(200),
    city VARCHAR(50),
    state VARCHAR(50),
    phone VARCHAR(15)
);

-- ==========================================
-- 2. CUSTOMERS
-- ==========================================
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),
    gender ENUM('Male','Female','Other'),
    dob DATE,
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE,
    address VARCHAR(200),
    city VARCHAR(50),
    state VARCHAR(50),
    pincode VARCHAR(10),
    aadhaar_no VARCHAR(12) UNIQUE,
    pan_no VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- 3. ACCOUNT TYPES
-- ==========================================
CREATE TABLE account_types (
    account_type_id INT AUTO_INCREMENT PRIMARY KEY,
    account_type_name VARCHAR(50) NOT NULL,
    minimum_balance DECIMAL(12,2),
    interest_rate DECIMAL(5,2)
);

-- ==========================================
-- 4. ACCOUNTS
-- ==========================================
CREATE TABLE accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    account_number BIGINT UNIQUE NOT NULL,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    account_type_id INT NOT NULL,
    balance DECIMAL(15,2) DEFAULT 0,
    open_date DATE,
    status ENUM('Active','Inactive','Closed') DEFAULT 'Active',

    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id),
    FOREIGN KEY (account_type_id) REFERENCES account_types(account_type_id)
);

-- ==========================================
-- 5. EMPLOYEES
-- ==========================================
CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_id INT NOT NULL,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    designation VARCHAR(50),
    salary DECIMAL(12,2),
    hire_date DATE,
    phone VARCHAR(15),
    email VARCHAR(100),

    FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);

-- ==========================================
-- 6. TRANSACTIONS
-- ==========================================
CREATE TABLE transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT NOT NULL,
    transaction_type ENUM('Deposit','Withdrawal','Transfer'),
    amount DECIMAL(15,2) NOT NULL,
    transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    remarks VARCHAR(200),

    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);

-- ==========================================
-- 7. CARDS
-- ==========================================
CREATE TABLE cards (
    card_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT NOT NULL,
    card_number BIGINT UNIQUE,
    card_type ENUM('Debit','Credit'),
    issue_date DATE,
    expiry_date DATE,
    status ENUM('Active','Blocked','Expired') DEFAULT 'Active',

    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);

-- ==========================================
-- 8. BENEFICIARIES
-- ==========================================
CREATE TABLE beneficiaries (
    beneficiary_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    beneficiary_name VARCHAR(100),
    beneficiary_account BIGINT,
    bank_name VARCHAR(100),
    ifsc_code VARCHAR(20),

    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- ==========================================
-- 9. LOANS
-- ==========================================
CREATE TABLE loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    loan_type VARCHAR(50),
    loan_amount DECIMAL(15,2),
    interest_rate DECIMAL(5,2),
    tenure_months INT,
    start_date DATE,
    status ENUM('Active','Closed','Pending') DEFAULT 'Pending',

    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- ==========================================
-- 10. EMI PAYMENTS
-- ==========================================
CREATE TABLE emi_payments (
    emi_id INT AUTO_INCREMENT PRIMARY KEY,
    loan_id INT NOT NULL,
    emi_amount DECIMAL(15,2),
    payment_date DATE,
    payment_status ENUM('Paid','Pending','Missed') DEFAULT 'Pending',

    FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);

INSERT INTO account_types
(account_type_name, minimum_balance, interest_rate)
VALUES
('Savings', 1000.00, 3.50),
('Current', 5000.00, 0.00),
('Salary', 0.00, 3.00),
('Fixed Deposit', 10000.00, 6.75),
('Recurring Deposit', 500.00, 6.25);

INSERT INTO customers
(first_name, last_name, gender, dob, phone, email, address, city, state, pincode, aadhaar_no, pan_no)
VALUES
('Rahul','Sharma','Male','1998-05-15','9876543210','rahul.sharma@gmail.com','MG Road','Mumbai','Maharashtra','400001','123456789012','ABCDE1234F'),
('Priya','Patel','Female','1995-09-20','9876543211','priya.patel@gmail.com','SG Highway','Ahmedabad','Gujarat','380001','123456789013','BCDEF2345G'),
('Amit','Verma','Male','1992-03-12','9876543212','amit.verma@gmail.com','Civil Lines','Delhi','Delhi','110001','123456789014','CDEFG3456H'),
('Sneha','Kulkarni','Female','1999-07-08','9876543213','sneha.k@gmail.com','FC Road','Pune','Maharashtra','411001','123456789015','DEFGH4567J'),
('Arjun','Singh','Male','1996-11-25','9876543214','arjun.singh@gmail.com','Hazratganj','Lucknow','Uttar Pradesh','226001','123456789016','EFGHI5678K'),
('Neha','Joshi','Female','1997-08-18','9876543215','neha.joshi@gmail.com','Tilak Road','Nagpur','Maharashtra','440001','123456789017','FGHIJ6789L'),
('Rohit','Mehta','Male','1993-04-10','9876543216','rohit.mehta@gmail.com','Ring Road','Surat','Gujarat','395003','123456789018','GHIJK7890M'),
('Pooja','Nair','Female','1998-02-21','9876543217','pooja.nair@gmail.com','Marine Drive','Kochi','Kerala','682001','123456789019','HIJKL8901N'),
('Karan','Malhotra','Male','1994-12-14','9876543218','karan.m@gmail.com','Sector 17','Chandigarh','Chandigarh','160017','123456789020','IJKLM9012P'),
('Anjali','Desai','Female','1996-10-05','9876543219','anjali.desai@gmail.com','Ellis Bridge','Ahmedabad','Gujarat','380006','123456789021','JKLMN0123Q'),
('Vikas','Yadav','Male','1991-06-11','9876543220','vikas.yadav@gmail.com','Aliganj','Lucknow','Uttar Pradesh','226024','123456789022','KLMNO1234R'),
('Meera','Iyer','Female','1997-09-29','9876543221','meera.iyer@gmail.com','T Nagar','Chennai','Tamil Nadu','600017','123456789023','LMNOP2345S'),
('Suresh','Reddy','Male','1995-01-17','9876543222','suresh.reddy@gmail.com','Banjara Hills','Hyderabad','Telangana','500034','123456789024','MNOPQ3456T'),
('Kavita','Gupta','Female','1999-03-08','9876543223','kavita.gupta@gmail.com','Rajendra Nagar','Indore','Madhya Pradesh','452001','123456789025','NOPQR4567U'),
('Deepak','Chauhan','Male','1992-07-27','9876543224','deepak.c@gmail.com','Vaishali Nagar','Jaipur','Rajasthan','302021','123456789026','OPQRS5678V'),
('Nikita','Shah','Female','1998-11-30','9876543225','nikita.shah@gmail.com','Satellite','Ahmedabad','Gujarat','380015','123456789027','PQRST6789W'),
('Manoj','Kumar','Male','1993-05-03','9876543226','manoj.kumar@gmail.com','Patna City','Patna','Bihar','800001','123456789028','QRSTU7890X'),
('Riya','Kapoor','Female','1997-12-22','9876543227','riya.kapoor@gmail.com','Model Town','Ludhiana','Punjab','141001','123456789029','RSTUV8901Y'),
('Harsh','Agarwal','Male','1996-08-16','9876543228','harsh.a@gmail.com','Malviya Nagar','Jaipur','Rajasthan','302017','123456789030','STUVW9012Z'),
('Aisha','Khan','Female','1999-04-09','9876543229','aisha.khan@gmail.com','Park Street','Kolkata','West Bengal','700016','123456789031','TUVWX0123A');

INSERT INTO branches
(branch_name, branch_code, address, city, state, phone)
VALUES
('Mumbai Main Branch', 'MUM001', 'Nariman Point', 'Mumbai', 'Maharashtra', '02223456789'),
('Pune Branch', 'PUN001', 'Shivaji Nagar', 'Pune', 'Maharashtra', '02023456789'),
('Ahmedabad Branch', 'AHD001', 'CG Road', 'Ahmedabad', 'Gujarat', '07923456789'),
('Delhi Branch', 'DEL001', 'Connaught Place', 'Delhi', 'Delhi', '01123456789'),
('Lucknow Branch', 'LKO001', 'Hazratganj', 'Lucknow', 'Uttar Pradesh', '05222345678'),
('Hyderabad Branch', 'HYD001', 'Banjara Hills', 'Hyderabad', 'Telangana', '04023456789'),
('Chennai Branch', 'CHE001', 'Anna Salai', 'Chennai', 'Tamil Nadu', '04423456789'),
('Bengaluru Branch', 'BLR001', 'MG Road', 'Bengaluru', 'Karnataka', '08023456789'),
('Kolkata Branch', 'KOL001', 'Park Street', 'Kolkata', 'West Bengal', '03323456789'),
('Jaipur Branch', 'JPR001', 'Vaishali Nagar', 'Jaipur', 'Rajasthan', '01412345678');

INSERT INTO accounts
(account_number, customer_id, branch_id, account_type_id, balance, open_date, status)
VALUES
(1000000001, 1, 1, 1, 25000.00, '2022-01-10', 'Active'),
(1000000002, 2, 2, 2, 80000.00, '2022-02-15', 'Active'),
(1000000003, 3, 3, 1, 15000.00, '2022-03-20', 'Active'),
(1000000004, 4, 4, 3, 12000.00, '2022-04-05', 'Active'),
(1000000005, 5, 5, 1, 45000.00, '2022-05-18', 'Active'),
(1000000006, 6, 6, 2, 100000.00, '2022-06-12', 'Active'),
(1000000007, 7, 7, 4, 250000.00, '2022-07-01', 'Active'),
(1000000008, 8, 8, 5, 60000.00, '2022-07-25', 'Inactive'),
(1000000009, 9, 9, 1, 18000.00, '2022-08-14', 'Inactive'),
(1000000010, 10, 10, 2, 90000.00, '2022-09-09', 'Active'),
(1000000011, 11, 1, 3, 22000.00, '2022-10-11', 'Active'),
(1000000012, 12, 2, 1, 34000.00, '2022-11-22', 'Active'),
(1000000013, 13, 3, 2, 150000.00, '2022-12-15', 'Active'),
(1000000014, 14, 4, 1, 12000.00, '2023-01-10', 'Closed'),
(1000000015, 15, 5, 4, 300000.00, '2023-02-05', 'Closed'),
(1000000016, 16, 6, 5, 75000.00, '2023-03-12', 'Active'),
(1000000017, 17, 7, 1, 28000.00, '2023-04-18', 'Inactive'),
(1000000018, 18, 8, 2, 65000.00, '2023-05-20', 'Inactive'),
(1000000019, 19, 9, 3, 40000.00, '2023-06-15', 'Active'),
(1000000020, 20, 10, 1, 50000.00, '2023-07-01', 'Active'),
(1000000021, 1, 2, 2, 125000.00, '2023-07-15', 'Active'),
(1000000022, 2, 3, 1, 18000.00, '2023-08-10', 'Active'),
(1000000023, 3, 4, 5, 55000.00, '2023-09-05', 'Active'),
(1000000024, 4, 5, 4, 210000.00, '2023-10-08', 'Active'),
(1000000025, 5, 6, 1, 27000.00, '2023-11-14', 'Closed'),
(1000000026, 6, 7, 3, 32000.00, '2023-12-20', 'Closed'),
(1000000027, 7, 8, 2, 95000.00, '2024-01-18', 'Active'),
(1000000028, 8, 9, 1, 14000.00, '2024-02-22', 'Active'),
(1000000029, 9, 10, 5, 85000.00, '2024-03-10', 'Active'),
(1000000030, 10, 1, 4, 400000.00, '2024-04-05', 'Active');

INSERT INTO employees
(branch_id, first_name, last_name, designation, salary, hire_date, phone, email)
VALUES
(1,'Rajesh','Patil','Branch Manager',85000,'2019-01-15','9000000001','rajesh.patil@bank.com'),
(1,'Anita','Sharma','Cashier',35000,'2021-03-10','9000000002','anita.sharma@bank.com'),
(2,'Vikram','Singh','Branch Manager',82000,'2018-06-20','9000000003','vikram.singh@bank.com'),
(2,'Pooja','Mehta','Customer Executive',38000,'2022-02-15','9000000004','pooja.mehta@bank.com'),
(3,'Suresh','Reddy','Branch Manager',84000,'2017-11-05','9000000005','suresh.reddy@bank.com'),
(3,'Neha','Joshi','Cashier',36000,'2021-08-12','9000000006','neha.joshi@bank.com'),
(4,'Amit','Verma','Branch Manager',86000,'2018-09-18','9000000007','amit.verma@bank.com'),
(4,'Sneha','Kulkarni','Loan Officer',42000,'2022-05-11','9000000008','sneha.kulkarni@bank.com'),
(5,'Rohit','Gupta','Branch Manager',83000,'2019-04-22','9000000009','rohit.gupta@bank.com'),
(5,'Priya','Patel','Cashier',34000,'2023-01-18','9000000010','priya.patel@bank.com'),
(6,'Deepak','Chauhan','Branch Manager',85000,'2018-12-30','9000000011','deepak.chauhan@bank.com'),
(6,'Kavita','Shah','Customer Executive',39000,'2022-06-25','9000000012','kavita.shah@bank.com'),
(7,'Harish','Nair','Branch Manager',84500,'2020-02-14','9000000013','harish.nair@bank.com'),
(7,'Meera','Iyer','Cashier',35500,'2023-04-08','9000000014','meera.iyer@bank.com'),
(8,'Karan','Malhotra','Branch Manager',85500,'2019-07-19','9000000015','karan.malhotra@bank.com'),
(8,'Riya','Kapoor','Loan Officer',43000,'2022-09-15','9000000016','riya.kapoor@bank.com'),
(9,'Manoj','Kumar','Branch Manager',83500,'2018-05-17','9000000017','manoj.kumar@bank.com'),
(9,'Aisha','Khan','Cashier',34500,'2023-03-22','9000000018','aisha.khan@bank.com'),
(10,'Arjun','Singh','Branch Manager',86000,'2017-10-10','9000000019','arjun.singh@bank.com'),
(10,'Nikita','Desai','Customer Executive',40000,'2022-11-05','9000000020','nikita.desai@bank.com');

INSERT INTO transactions
(account_id, transaction_type, amount, transaction_date, remarks)
VALUES
(1,'Deposit',10000,'2024-01-05 10:30:00','Cash Deposit'),
(2,'Withdrawal',5000,'2024-01-06 11:00:00','ATM Withdrawal'),
(3,'Deposit',8000,'2024-01-07 09:15:00','Salary Credit'),
(4,'Transfer',2500,'2024-01-08 14:20:00','Fund Transfer'),
(5,'Deposit',12000,'2024-01-09 10:45:00','Cheque Deposit'),
(6,'Withdrawal',7000,'2024-01-10 12:00:00','Cash Withdrawal'),
(7,'Deposit',20000,'2024-01-11 13:30:00','Online Transfer'),
(8,'Transfer',4000,'2024-01-12 15:15:00','NEFT Transfer'),
(9,'Deposit',6000,'2024-01-13 09:45:00','Cash Deposit'),
(10,'Withdrawal',3500,'2024-01-14 11:10:00','ATM Withdrawal'),
(11,'Deposit',9000,'2024-01-15 10:00:00','Salary Credit'),
(12,'Transfer',5000,'2024-01-16 16:00:00','IMPS Transfer'),
(13,'Deposit',15000,'2024-01-17 09:30:00','Cheque Deposit'),
(14,'Withdrawal',4500,'2024-01-18 11:45:00','Cash Withdrawal'),
(15,'Deposit',25000,'2024-01-19 13:00:00','Online Deposit'),
(16,'Transfer',3500,'2024-01-20 14:30:00','UPI Transfer'),
(17,'Deposit',7000,'2024-01-21 10:20:00','Cash Deposit'),
(18,'Withdrawal',6000,'2024-01-22 12:40:00','ATM Withdrawal'),
(19,'Deposit',9500,'2024-01-23 09:10:00','Salary Credit'),
(20,'Transfer',8000,'2024-01-24 15:00:00','RTGS Transfer'),
(21,'Deposit',18000,'2024-01-25 10:10:00','Cash Deposit'),
(22,'Withdrawal',4000,'2024-01-26 11:50:00','ATM Withdrawal'),
(23,'Deposit',5000,'2024-01-27 09:40:00','Cheque Deposit'),
(24,'Transfer',6500,'2024-01-28 14:10:00','Fund Transfer'),
(25,'Deposit',10000,'2024-01-29 10:25:00','Online Deposit'),
(26,'Withdrawal',3000,'2024-01-30 12:15:00','Cash Withdrawal'),
(27,'Deposit',8500,'2024-01-31 13:20:00','Salary Credit'),
(28,'Transfer',4500,'2024-02-01 15:40:00','UPI Transfer'),
(29,'Deposit',11000,'2024-02-02 09:35:00','Cash Deposit'),
(30,'Withdrawal',5500,'2024-02-03 11:30:00','ATM Withdrawal'),
(1,'Transfer',2000,'2024-02-04 14:00:00','NEFT Transfer'),
(2,'Deposit',9000,'2024-02-05 10:50:00','Cash Deposit'),
(3,'Withdrawal',2500,'2024-02-06 12:20:00','ATM Withdrawal'),
(4,'Deposit',7000,'2024-02-07 09:15:00','Online Deposit'),
(5,'Transfer',5000,'2024-02-08 15:10:00','Fund Transfer'),
(6,'Deposit',13000,'2024-02-09 10:35:00','Salary Credit'),
(7,'Withdrawal',6000,'2024-02-10 11:45:00','Cash Withdrawal'),
(8,'Deposit',14000,'2024-02-11 09:50:00','Cheque Deposit'),
(9,'Transfer',3000,'2024-02-12 14:25:00','IMPS Transfer'),
(10,'Deposit',8000,'2024-02-13 10:15:00','Cash Deposit'),
(11,'Withdrawal',5000,'2024-02-14 12:30:00','ATM Withdrawal'),
(12,'Deposit',12000,'2024-02-15 09:20:00','Salary Credit'),
(13,'Transfer',4500,'2024-02-16 15:05:00','UPI Transfer'),
(14,'Deposit',9000,'2024-02-17 10:40:00','Online Deposit'),
(15,'Withdrawal',7000,'2024-02-18 11:55:00','Cash Withdrawal'),
(16,'Deposit',10000,'2024-02-19 09:45:00','Cheque Deposit'),
(17,'Transfer',3500,'2024-02-20 14:35:00','Fund Transfer'),
(18,'Deposit',7500,'2024-02-21 10:30:00','Cash Deposit'),
(19,'Withdrawal',4500,'2024-02-22 12:10:00','ATM Withdrawal'),
(20,'Deposit',16000,'2024-02-23 09:00:00','Salary Credit');

INSERT INTO cards
(account_id, card_number, card_type, issue_date, expiry_date, status)
VALUES
(1, 5200000000000001, 'Debit',  '2023-01-15', '2028-01-14', 'Active'),
(2, 5200000000000002, 'Credit', '2023-02-10', '2028-02-09', 'Active'),
(3, 5200000000000003, 'Debit',  '2023-03-12', '2028-03-11', 'Blocked'),
(4, 5200000000000004, 'Debit',  '2023-04-08', '2028-04-07', 'Active'),
(5, 5200000000000005, 'Credit', '2023-05-20', '2028-05-19', 'Active'),
(6, 5200000000000006, 'Debit',  '2023-06-18', '2028-06-17', 'Expired'),
(7, 5200000000000007, 'Debit',  '2023-07-25', '2028-07-24', 'Active'),
(8, 5200000000000008, 'Credit', '2023-08-14', '2028-08-13', 'Blocked'),
(9, 5200000000000009, 'Debit',  '2023-09-09', '2028-09-08', 'Active'),
(10,5200000000000010, 'Credit', '2023-10-05', '2028-10-04', 'Active'),
(11,5200000000000011, 'Debit',  '2023-11-11', '2028-11-10', 'Active'),
(12,5200000000000012, 'Debit',  '2023-12-22', '2028-12-21', 'Blocked'),
(13,5200000000000013, 'Credit', '2024-01-15', '2029-01-14', 'Active'),
(14,5200000000000014, 'Debit',  '2024-02-08', '2029-02-07', 'Expired'),
(15,5200000000000015, 'Credit', '2024-03-10', '2029-03-09', 'Active'),
(16,5200000000000016, 'Debit',  '2024-04-12', '2029-04-11', 'Active'),
(17,5200000000000017, 'Debit',  '2024-05-06', '2029-05-05', 'Blocked'),
(18,5200000000000018, 'Credit', '2024-06-18', '2029-06-17', 'Active'),
(19,5200000000000019, 'Debit',  '2024-07-20', '2029-07-19', 'Active'),
(20,5200000000000020, 'Credit', '2024-08-25', '2029-08-24', 'Active');

INSERT INTO beneficiaries
(customer_id, beneficiary_name, beneficiary_account, bank_name, ifsc_code)
VALUES
(1,'Amit Verma',1100000001,'State Bank of India','SBIN0001001'),
(2,'Neha Joshi',1100000002,'HDFC Bank','HDFC0001002'),
(3,'Rahul Sharma',1100000003,'ICICI Bank','ICIC0001003'),
(4,'Priya Patel',1100000004,'Axis Bank','UTIB0001004'),
(5,'Rohit Mehta',1100000005,'Punjab National Bank','PUNB0001005'),
(6,'Sneha Kulkarni',1100000006,'Bank of Baroda','BARB0001006'),
(7,'Arjun Singh',1100000007,'Canara Bank','CNRB0001007'),
(8,'Pooja Nair',1100000008,'Union Bank of India','UBIN0001008'),
(9,'Karan Malhotra',1100000009,'Indian Bank','IDIB0001009'),
(10,'Anjali Desai',1100000010,'Kotak Mahindra Bank','KKBK0001010'),
(11,'Vikas Yadav',1100000011,'Yes Bank','YESB0001011'),
(12,'Meera Iyer',1100000012,'IndusInd Bank','INDB0001012'),
(13,'Suresh Reddy',1100000013,'IDFC FIRST Bank','IDFB0001013'),
(14,'Kavita Gupta',1100000014,'Federal Bank','FDRL0001014'),
(15,'Deepak Chauhan',1100000015,'AU Small Finance Bank','AUBL0001015'),
(16,'Nikita Shah',1100000016,'Bandhan Bank','BDBL0001016'),
(17,'Manoj Kumar',1100000017,'South Indian Bank','SIBL0001017'),
(18,'Riya Kapoor',1100000018,'UCO Bank','UCBA0001018'),
(19,'Harsh Agarwal',1100000019,'Central Bank of India','CBIN0001019'),
(20,'Aisha Khan',1100000020,'Bank of Maharashtra','MAHB0001020');

INSERT INTO loans
(customer_id, loan_type, loan_amount, interest_rate, tenure_months, start_date, status)
VALUES
(1, 'Home Loan',        2500000.00, 8.50, 240, '2023-01-15', 'Active'),
(2, 'Car Loan',          800000.00, 9.00,  60, '2023-02-20', 'Active'),
(3, 'Personal Loan',     300000.00,12.50,  36, '2023-03-10', 'Closed'),
(4, 'Education Loan',    600000.00, 8.25,  84, '2023-04-05', 'Active'),
(5, 'Gold Loan',         200000.00,10.50,  24, '2023-05-12', 'Pending'),
(6, 'Business Loan',    1500000.00,11.00, 120, '2023-06-18', 'Active'),
(7, 'Home Loan',        3200000.00, 8.75, 300, '2023-07-25', 'Active'),
(8, 'Car Loan',          950000.00, 9.25,  72, '2023-08-08', 'Closed'),
(9, 'Personal Loan',     450000.00,13.00,  48, '2023-09-15', 'Active'),
(10,'Education Loan',    750000.00, 8.50,  96, '2023-10-20', 'Pending'),
(11,'Business Loan',    1800000.00,10.75, 180, '2023-11-11', 'Active'),
(12,'Gold Loan',         250000.00,10.25,  24, '2023-12-05', 'Closed'),
(13,'Home Loan',        2800000.00, 8.40, 240, '2024-01-18', 'Active'),
(14,'Car Loan',          700000.00, 9.10,  60, '2024-02-10', 'Pending'),
(15,'Personal Loan',     500000.00,12.75,  48, '2024-03-22', 'Active');

INSERT INTO emi_payments
(loan_id, emi_amount, payment_date, payment_status)
VALUES
(1, 22000.00, '2024-01-05', 'Paid'),
(1, 22000.00, '2024-02-05', 'Paid'),
(2, 15000.00, '2024-01-10', 'Paid'),
(2, 15000.00, '2024-02-10', 'Pending'),
(3, 9800.00, '2024-01-15', 'Paid'),
(3, 9800.00, '2024-02-15', 'Paid'),
(4, 8500.00, '2024-01-20', 'Paid'),
(4, 8500.00, '2024-02-20', 'Pending'),
(5, 9200.00, '2024-01-25', 'Missed'),
(5, 9200.00, '2024-02-25', 'Pending'),
(6, 18500.00, '2024-01-08', 'Paid'),
(6, 18500.00, '2024-02-08', 'Paid'),
(7, 24500.00, '2024-01-12', 'Paid'),
(7, 24500.00, '2024-02-12', 'Paid'),
(8, 16000.00, '2024-01-18', 'Paid'),
(8, 16000.00, '2024-02-18', 'Missed'),
(9, 11200.00, '2024-01-22', 'Paid'),
(9, 11200.00, '2024-02-22', 'Pending'),
(10, 10500.00, '2024-01-28', 'Pending'),
(10, 10500.00, '2024-02-28', 'Pending'),
(11, 21000.00, '2024-01-30', 'Paid'),
(11, 21000.00, '2024-02-29', 'Paid'),
(12, 9800.00, '2024-01-14', 'Paid'),
(12, 9800.00, '2024-02-14', 'Paid'),
(13, 23000.00, '2024-01-09', 'Paid'),
(13, 23000.00, '2024-02-09', 'Pending'),
(14, 14500.00, '2024-01-16', 'Missed'),
(14, 14500.00, '2024-02-16', 'Pending'),
(15, 11800.00, '2024-01-24', 'Paid'),
(15, 11800.00, '2024-02-24', 'Paid');

-- 1. Branches
SELECT * FROM branches;

-- 2. Customers
SELECT * FROM customers;

-- 3. Account Types
SELECT * FROM account_types;

-- 4. Accounts
SELECT * FROM accounts;

-- 5. Employees
SELECT * FROM employees;

-- 6. Transactions
SELECT * FROM transactions;

-- 7. Cards
SELECT * FROM cards;

-- 8. Beneficiaries
SELECT * FROM beneficiaries;

-- 9. Loans
SELECT * FROM loans;

-- 10. EMI Payments
SELECT * FROM emi_payments;

SELECT COUNT(*) AS total_branches FROM branches;

SELECT COUNT(*) AS total_customers FROM customers;

SELECT COUNT(*) AS total_account_types FROM account_types;

SELECT COUNT(*) AS total_accounts FROM accounts;

SELECT COUNT(*) AS total_employees FROM employees;

SELECT COUNT(*) AS total_transactions FROM transactions;

SELECT COUNT(*) AS total_cards FROM cards;

SELECT COUNT(*) AS total_beneficiaries FROM beneficiaries;

SELECT COUNT(*) AS total_loans FROM loans;

SELECT COUNT(*) AS total_emi_payments FROM emi_payments;

-- Use: SELECT
#Q1. Display all customers.
SELECT * FROM customers;

-- Use: WHERE
#Q2. Display all active accounts.
SELECT *
FROM accounts
WHERE status = 'Active';

-- Use: ORDER BY
#Q3. Show the account number, balance, and status of all accounts sorted by balance in descending order.
SELECT account_number, balance, status
FROM accounts
ORDER BY balance DESC;

-- Use: WHERE
#Q4. Display the names of customers who belong to Maharashtra.
SELECT first_name, last_name
FROM customers
WHERE state = 'Maharashtra';

-- Use: COUNT()
#Q5. Find the total number of customers in the bank.
SELECT COUNT(*) AS total_customers
FROM customers;

-- Use: GROUP BY + AVG()
#Q6. Find the average account balance for each account type.
SELECT
    at.account_type_name,
    AVG(a.balance) AS average_balance
FROM accounts a
JOIN account_types at
ON a.account_type_id = at.account_type_id
GROUP BY at.account_type_name;

-- Use: MAX(), MIN()
#Q7. Display the highest and lowest account balance.
SELECT
MAX(balance) AS highest_balance,
MIN(balance) AS lowest_balance
FROM accounts;

-- Use: GROUP BY + HAVING
#Q8. Show branches having more than one employee.
SELECT
b.branch_name,
COUNT(e.employee_id) AS total_employees
FROM branches b
JOIN employees e
ON b.branch_id = e.branch_id
GROUP BY b.branch_name
HAVING COUNT(e.employee_id) > 1;

-- Use: INNER JOIN
#Q9. Display customer names with their account numbers.
SELECT
c.first_name,
c.last_name,
a.account_number
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id;

-- Use: INNER JOIN (accounts + account_types)
#Q10. Display account number, account type, and current balance.
SELECT
a.account_number,
at.account_type_name,
a.balance
FROM accounts a
JOIN account_types at
ON a.account_type_id = at.account_type_id;

-- Use: INNER JOIN
#Q11. Show employee names along with their branch names.
SELECT
e.first_name,
e.last_name,
b.branch_name
FROM employees e
JOIN branches b
ON e.branch_id = b.branch_id;

-- Use: Multiple INNER JOINs (accounts → customers → transactions)
#Q12. Display all transactions along with the customer's name.
SELECT
t.transaction_id,
c.first_name,
c.last_name,
t.transaction_type,
t.amount,
t.transaction_date
FROM transactions t
JOIN accounts a
ON t.account_id = a.account_id
JOIN customers c
ON a.customer_id = c.customer_id;

-- Use: INNER JOIN
#Q13. Find customers who have a loan.
SELECT
c.customer_id,
c.first_name,
c.last_name,
l.loan_type
FROM customers c
JOIN loans l
ON c.customer_id = l.customer_id;

-- Use: LEFT JOIN or NOT EXISTS
#Q14. Display customers who do not have any loans.
SELECT
c.customer_id,
c.first_name,
c.last_name
FROM customers c
LEFT JOIN loans l
ON c.customer_id = l.customer_id
WHERE l.loan_id IS NULL;

-- Use: Subquery + MAX()
#Q15. Find the customer who has the highest account balance.
SELECT
c.first_name,
c.last_name,
a.balance
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id
WHERE a.balance = (
SELECT MAX(balance)
FROM accounts
);

-- Use: Subquery + AVG()
#Q16. Display all customers whose account balance is greater than the average balance.
SELECT
c.first_name,
c.last_name,
a.balance
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id
WHERE a.balance >
(
SELECT AVG(balance)
FROM accounts
);

-- Use: CASE + SUM() + GROUP BY
#Q17. Display the total deposited amount, withdrawn amount, and transferred amount for each account.
SELECT
account_id,
SUM(CASE WHEN transaction_type='Deposit' THEN amount ELSE 0 END) AS total_deposit,
SUM(CASE WHEN transaction_type='Withdrawal' THEN amount ELSE 0 END) AS total_withdrawal,
SUM(CASE WHEN transaction_type='Transfer' THEN amount ELSE 0 END) AS total_transfer
FROM transactions
GROUP BY account_id;

-- Use: CREATE VIEW
#Q18. Create a view that shows customer details with account information.
CREATE VIEW customer_account_details AS
SELECT
c.customer_id,
c.first_name,
c.last_name,
a.account_number,
a.balance,
at.account_type_name,
a.status
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id
JOIN account_types at
ON a.account_type_id = at.account_type_id;

-- Use: Stored Procedure
#Q19. Create a stored procedure to display all active accounts.
DELIMITER \\

CREATE PROCEDURE GetActiveAccounts()
BEGIN
SELECT *
FROM accounts
WHERE status='Active';
END \\

DELIMITER ;

CALL GetActiveAccounts();

-- Use: BEFORE INSERT Trigger
#Q20. Create a trigger that prevents inserting a transaction with a negative amount.
DELIMITER \\

CREATE TRIGGER check_transaction_amount
BEFORE INSERT
ON transactions
FOR EACH ROW
BEGIN
IF NEW.amount < 0 THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT='Transaction amount cannot be negative';
END IF;
END \\

DELIMITER ;

-- ==================================================================================
--  THESE ARE FEW QUERIES ON BANK MANAGEMENT SYSTEM DATABASE
-- ===================================================================================

