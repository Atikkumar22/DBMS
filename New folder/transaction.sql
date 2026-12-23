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


-- ============================================================
-- ISOLATION DEEP DIVE | CONCURRENCY ISSUES
-- Diagram file (same folder): isolation-panels.excalidraw
-- Panels PDF: isolation-panels.pdf
-- ============================================================

-- SETUP
-- accounts: id | name | balance
-- 1 | Sanket | 1000
-- 2 | Sarthak | 1000
-- Examples run on two timelines: Txn1 and Txn2

-- 1) DIRTY READ
-- Txn1: UPDATE accounts SET balance = balance - 500 WHERE id = 1;  -- 1000 -> 500, NOT committed
-- Txn2: SELECT balance FROM accounts WHERE id = 1;                 -- reads 500 (uncommitted!)
-- Problem: reading data that may never become permanent.

-- 2) NON-REPEATABLE READ
-- Txn1: SELECT balance FROM accounts WHERE id = 1;                 -- 1000
-- Txn2: UPDATE accounts SET balance = balance - 100 WHERE id = 1; COMMIT;
-- Txn1: SELECT balance FROM accounts WHERE id = 1;                 -- 900 (different!)
-- Problem: same query in one transaction, different result.

-- 3) PHANTOM READ
-- Txn1: SELECT ... FROM accounts;                                  -- 2 rows
-- Txn2: INSERT INTO accounts (name, balance) VALUES ('Tanmay', 2000); COMMIT;
-- Txn1: SELECT ... FROM accounts;                                  -- 3 rows (new row appeared!)
-- Problem: new rows between two identical reads.

-- ISOLATION LEVELS (dirty / non-repeatable / phantom)
-- READ UNCOMMITTED : can happen / can happen / can happen
-- READ COMMITTED   : prevented  / can happen / can happen
-- REPEATABLE READ  : prevented  / prevented  / can happen
-- SERIALIZABLE     : prevented  / prevented  / prevented

-- PESSIMISTIC LOCKING (lock first)
-- SELECT .... FOR UPDATE;   -- LOCK on the row, other txn waits

-- OPTIMISTIC LOCKING (version check, no lock up front)
-- UPDATE accounts
-- SET balance = ..., version = version + 1
-- WHERE id = 1 AND version = <version read earlier>;
-- Version changed -> 0 rows matched -> retry.

-- DISTRIBUTED LOCK (hotel booking example)
-- Acquire lock in Redis (with expiry) -> do booking -> release lock.
-- Only one user/instance proceeds for that room at a time.
-- Diagram file (same folder): isolation-panels.excalidraw
