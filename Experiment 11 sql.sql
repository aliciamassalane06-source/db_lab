USE score_lab;
SHOW CREATE TABLE students;
INSERT INTO students (sid,sname,email) VALUES (1,'Practice Student','e11_new@example.com');
UPDATE students SET email = 'lina@example.com' WHERE sid = 2;
UPDATE students SET sname = NULL WHERE sid = 1;
SHOW CREATE TABLE scores;
UPDATE scores SET score = 120 WHERE sid = 1 AND cid = 101;
INSERT INTO scores (sid,cid,score) VALUES (1,102,NULL);
SELECT sid,cid,score FROM scores WHERE sid = 1 AND cid = 102;
DELETE FROM scores WHERE sid = 1 AND cid = 102 AND score IS NULL;
ALTER TABLE students ADD CONSTRAINT chk_e11_major
CHECK (major IN ('Computing','Undeclared'));
UPDATE students SET major = 'History' WHERE sid = 1;
UPDATE students SET major = 'Undeclared' WHERE sid = 1;
SELECT sid,major FROM students WHERE sid = 1;
UPDATE students SET major = 'Computing' WHERE sid = 1;
ALTER TABLE students DROP CHECK chk_e11_major;
INSERT INTO scores (sid,cid,score) VALUES (999,102,84.00);
DELETE FROM courses WHERE cid = 102;
GRANT SELECT, UPDATE ON score_lab.scores
TO 'e11_student'@'localhost';
CREATE USER 'e11_student'@'localhost'
IDENTIFIED BY 'Student123!';
SHOW GRANTS FOR 'e11_student'@'localhost';
REVOKE UPDATE ON score_lab.scores
FROM 'e11_student'@'localhost';
SHOW GRANTS FOR 'e11_student'@'localhost';
REVOKE SELECT ON score_lab.scores
FROM 'e11_student'@'localhost';
SHOW GRANTS FOR 'e11_student'@'localhost';
USE library_lab;
SELECT *FROM members
ORDER BY member_id;
SELECT *FROM books
ORDER BY book_id;
SELECT *FROM loans
ORDER BY loan_id;
INSERT INTO members
(member_id, member_name, email, join_date, phone)
VALUES
(1, 'Peter Smith', 'peter@example.com',
 '2026-09-10', '13900139009');
 SELECT *
FROM members
WHERE member_id = 1;
SELECT *
FROM books
WHERE book_id = 105;
INSERT INTO books
(book_id, title, isbn, price, stock)
VALUES
(105, 'Test Book', '9781492057611', 50.00, 1);
SELECT book_id, title, isbn
FROM books
WHERE isbn = '9781492057611';
UPDATE members
SET member_name = NULL
WHERE member_id = 1;
SELECT member_id, member_name
FROM members
WHERE member_id = 1;
ALTER TABLE books
ADD CONSTRAINT chk_e11_book_price
CHECK (price BETWEEN 30 AND 60);
UPDATE books
SET price = 70
WHERE book_id = 102;
SELECT book_id, title, price
FROM books
WHERE book_id = 102;
SHOW CREATE TABLE loans;
SELECT *
FROM loans
WHERE loan_id = 8;
INSERT INTO loans
(loan_id, member_id, book_id, loan_date, due_date)
VALUES
(8, 1, 103, '2026-10-15', '2026-10-29');
SELECT *
FROM loans
WHERE loan_id = 8;
UPDATE loans
SET book_id = 999
WHERE loan_id = 8;
DELETE FROM books
WHERE book_id = 103;
DELETE FROM loans
WHERE loan_id = 8;
GRANT SELECT, UPDATE ON library_lab.books
TO 'username'@'localhost';
SELECT user, host
FROM mysql.user;
SELECT CURRENT_USER();
GRANT SELECT, UPDATE ON library_lab.books
TO 'e11_student'@'localhost';
SHOW GRANTS FOR 'e11_student'@'localhost';
GRANT SELECT, UPDATE ON library_lab.books
TO 'e11_student'@'localhost';
REVOKE UPDATE ON library_lab.books
FROM 'e11_student'@'localhost';
SHOW GRANTS FOR 'e11_student'@'localhost';
REVOKE SELECT ON library_lab.books
FROM 'e11_student'@'localhost';
SHOW GRANTS FOR 'e11_student'@'localhost';