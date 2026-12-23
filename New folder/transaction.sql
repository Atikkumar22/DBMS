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

-- transaction ek logical opereation h jiska use hum krte h jab hum ek use query ko db me execute krna chate ho jaha ek contion ko success hone ke iye second or other condtion ka success hone zaruri ho other wise operation abort ho jaye.
START TRANSACTION;
UPDATE ACCOUNTS SET BALANCE = BALANCE - 200 WHERE ACCOUNT_HOLDER = 'XYZ';
UPDATE ACCOUNTS SET BALANCE = BALANCE + 200 WHERE ACCOUNT_HOLDER = 'ABC';
COMMIT;

DROP TABLE ACCOUNTS;

-- delimiter ka use - makes the whole btw it and END a single query so that it can be exuxuted as one.  
-- procedure( kind of like function) ka use
-- if else ka use ( can only be used inside a procedure) 
DELIMITER $$
CREATE PROCEDURE TRANSFER()
BEGIN
    IF (SELECT BALANCE FROM ACCOUNTS WHERE ACCOUNT_HOLDER = 'ABC') <=1000 THEN
    ROLLBACK; -- iska istemal krte h taki unwanted situation se bach ke previous state me chale jaye
    ELSE
        UPDATE ACCOUNTS SET BALANCE = BALANCE - 1000 WHERE ACCOUNT_HOLDER = 'ABC';
        UPDATE ACCOUNTS SET BALANCE = BALANCE + 1000 WHERE ACCOUNT_HOLDER = 'XYZ';
    SELECT * FROM ACCOUNTS;
    COMMIT;
    END IF;
END$$

CALL TRANSFER()


-- ACID - ATOMICITY, CONSISTENCY, ISOLATION, DURABILITY
-- these are the properties of DB compliance if a DB follows acid then it is very good for transation operation
 
 -- ATOMICITY - it guarantee the db executes a transactioin completely or rollback any partial completions.Atomicity ensures no partial update. a good way to implement this is log based recovey.

 -- CONSISTENCY - is a property with which your data moves from a valid state to another valid state, DBs having high consistency will never leave your data in an inconsistent state.

 -- ISOLATION - is a transaction property that defines how concumrent transactions should be handled.
 -- https://en.wikipedia.org/wiki/Isolation_(database_systems)#Serializable

 -- DURABILITY - is a guarantee provided be db, such that if a txn is commited all the changes done by it will persist even if there is a db crash.
