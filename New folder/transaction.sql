create database TransactionDemoDB;
use TransactionDemoDB;

CREATE TABLE ACCOUNTS (
    BALANCE INT NOT NULL,
    ACCOUNT_ID INT PRIMARY KEY AUTO_INCREMENT,
    ACCOUNT_HOLDER VARCHAR(50) NOT NULL
);

TRUNCATE ACCOUNTS;

INSERT INTO ACCOUNTS( ACCOUNT_HOLDER, BALANCE) VALUES
('ABC',5000),('XYZ',10000);

SELECT * FROM ACCOUNTS;

--transaction ek logical opereation h jiska use hum krte h jab hum ek use query ko db me execute krna chate ho jaha ek contion ko success hone ke iye second or other condtion ka success hone zaruri ho other wise operation abort ho jaye.
START TRANSACTION;
UPDATE ACCOUNTS SET BALANCE = BALANCE - 200 WHERE ACCOUNT_HOLDER = 'XYZ';
UPDATE ACCOUNTS SET BALANCE = BALANCE + 200 WHERE ACCOUNT_HOLDER = 'ABC';
COMMIT;
