-- CREATE DATABASE CLASSDB; -- created my database 

SHOW databases; -- shows the list of dbs
 use fbdb;

SELECT * FROM USERS;
SELECT * FROM USERS WHERE ID >= 3;

CREATE TABLE POSTS(
    ID INT PRIMARY KEY AUTO_INCREMENT,
    ITEM VARCHAR(200),
    CREATEDBY INT,
    CREATEDON TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO posts(ITEM, `CREATEDBY`)
VALUES
('YOYO',1);

INSERT INTO posts(ITEM, `CREATEDBY`)
VALUES
('badshah',2);

INSERT INTO posts(ITEM, `CREATEDBY`)
VALUES
('raftaar',3);

INSERT INTO posts(ITEM, `CREATEDBY`)
VALUES
('krishna ka dost raftaar but yoyo h uska dushman',4);
 
SELECT * FROM posts;

DELETE FROM posts WHERE ITEM ='YOYO' AND ID IN (2,3,4);
DELETE FROM posts WHERE ITEM ='krishna ka dost raftaar but yoyo h uska dushman' AND `CREATEDBY` IN (3);

SELECT * FROM posts WHERE ITEM LIKE '%YOYO%'; -- show the coloum where there is yoyo in content , yoyo ke agey piche kuch bhi ho 
SELECT * FROM posts WHERE ITEM LIKE '%raftaar'; -- same as above bs end me raftaar 
SELECT * FROM posts WHERE ITEM LIKE 'badshah%'; --starting me badshah
SELECT * FROM posts WHERE ITEM LIKE '%yoyo%';

--pagination
 --agar hum sirf x number of rows fetch krna chate h table se toh..
SELECT * FROM users LIMIT 2; --irf do hi rows ko fetch krega 
SELECT * FROM users LIMIT 2 OFFSET 2; --offset lagane se id 2 se fetch krega or limit ki wajah se upto 2 only

CREATE TABLE COMMENTS(
    ID INT PRIMARY KEY AUTO_INCREMENT,
    COMMENT VARCHAR(255),
    USER_ID INT,
    POST_ID INT ,
    CREATED_AT TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO comments(`COMMENT`, `USER_ID`, `POST_ID`) VALUES
('GREAT WORK', 1, 2),
('NICE LOOK MA BRO',2, 3),
('OH MA GOD , WHAT THE HELLY', 3, 4);

SELECT * FROM comments;
DELETE FROM comments WHERE `USER_ID` =1 AND ID IN (2);
DELETE FROM comments; -- not a good way to delete the rows from the table 
TRUNCATE TABLE comments; -- deletes the row much faster