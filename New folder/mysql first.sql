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
SELECT * FROM posts WHERE ITEM LIKE 'badshah%'; --  starting me badshah
SELECT * FROM posts WHERE ITEM LIKE '%yoyo%';

-- pagination
 -- agar hum sirf x number of rows fetch krna chate h table se toh..
SELECT * FROM users LIMIT 2; -- irf do hi rows ko fetch krega 
SELECT * FROM users LIMIT 2 OFFSET 2; -- offset lagane se id 2 se fetch krega or limit ki wajah se upto 2 only


-- CREATE A TABLE FOR MANAGING LIKES
-- LIKES CAN BE DONE ON POSTS AND COMMENTS
-- ID, USER_ID, CREATED_AT, LIKEABLE_ID, LIKEABLE_TYPE (ENUM)
-- 1, 1, 2021-01-01 12:00:00, 1, POST

CREATE TABLE LIKES(
    ID INT PRIMARY KEY AUTO_INCREMENT,
    USER_ID INT NOT NULL, -- added constraint
    LIKEABLE_ID INT NOT NULL,
    LIKEABLE_TYPE ENUM('POST', 'COMMENT'),
    CREATED_AT TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO likes(USER_ID, LIKEABLE_ID, LIKEABLE_TYPE) VALUES
(1, 1, 'POST');
INSERT INTO likes(USER_ID, LIKEABLE_ID, LIKEABLE_TYPE) VALUES
(2, 5, 'COMMENT');
INSERT INTO likes(USER_ID, LIKEABLE_ID, LIKEABLE_TYPE) VALUES
(3, 8, 'POST');
INSERT INTO likes(USER_ID, LIKEABLE_ID, LIKEABLE_TYPE) VALUES
(4, 3, 'REEL');

SELECT * FROM LIKES;

-- altering table by add reels in the enum , but always properly thought throw what to add the in the table brfore making one to lessen the alteration
ALTER TABLE likes MODIFY LIKEABLE_TYPE ENUM('POST', 'COMMENT', 'REEL');


-- If we create a comment then it should have some check to identify whether the post exists or not and the user exists or not
-- We can use foregin key here: A foreign key is a column or a group of columns in a table that reference the primary key of another table.
CREATE TABLE COMMENTS(
    ID INT PRIMARY KEY AUTO_INCREMENT,
    COMMENT VARCHAR(255),
    USER_ID INT,
    POST_ID INT ,
    CREATED_AT TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (USER_ID) REFERENCES USERS(ID),
    FOREIGN KEY (POST_ID) REFERENCES POSTS(ID)
);

INSERT INTO comments (COMMENT, USER_ID, POST_ID) VALUES
('GREAT WORK', 1, 5),
('NICE LOOK MA BRO', 4, 1),
('OH MA GOD, WHAT THE HELLY', 5, 7);

SELECT * FROM comments;
DELETE FROM comments WHERE `USER_ID` =1 AND ID IN (2);
DELETE FROM comments; -- not a good way to delete the rows from the table 
TRUNCATE TABLE comments; -- deletes the row much faster
DROP TABLE comments; -- DELETES THE WHOLE TABLE
DESC comments;

-- joining two tables 
SELECT * FROM comments JOIN  users ON comments.`USER_ID` = USERS.ID
JOIN posts ON POSTS.`ID` = USERS.ID;