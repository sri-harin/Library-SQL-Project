-- =====================================
-- LIBRARY MANAGEMENT SYSTEM - FULL SQL
-- =====================================

-- =====================================
-- DATABASE SETUP
-- =====================================
DROP DATABASE IF EXISTS library_db;
CREATE DATABASE library_db;
USE library_db;

-- =====================================
-- TABLE CREATION
-- =====================================

-- authors table
CREATE TABLE authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100)
);

-- books table
CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150),
    author_id INT,
    category VARCHAR(50),
    available_copies INT,
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

-- members table
CREATE TABLE members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    join_date DATE
);

-- loans table
CREATE TABLE loans (
    loan_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    member_id INT,
    issue_date DATE,
    due_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);

-- returns table
CREATE TABLE returns (
    return_id INT PRIMARY KEY AUTO_INCREMENT,
    loan_id INT,
    return_date DATE,
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);

-- =====================================
-- INSERT DATA
-- =====================================

-- authors
INSERT INTO authors (name) VALUES
('J.K. Rowling'),
('George Orwell'),
('Chetan Bhagat'),
('Paulo Coelho'),
('Dan Brown');

-- books
INSERT INTO books (title, author_id, category, available_copies) VALUES
('Harry Potter', 1, 'Fantasy', 5),
('1984', 2, 'Dystopian', 3),
('Half Girlfriend', 3, 'Romance', 4),
('The Alchemist', 4, 'Philosophy', 6),
('Da Vinci Code', 5, 'Thriller', 2);

-- members
INSERT INTO members (name, join_date) VALUES
('Amit', '2024-01-10'),
('Priya', '2024-02-15'),
('Rahul', '2024-03-01'),
('Sneha', '2024-03-20'),
('Kiran', '2024-04-05');

-- loans
INSERT INTO loans (book_id, member_id, issue_date, due_date) VALUES
(1, 1, '2024-04-01', '2024-04-10'),
(2, 2, '2024-04-02', '2024-04-12'),
(3, 3, '2024-04-05', '2024-04-15'),
(4, 4, '2024-04-06', '2024-04-16'),
(5, 5, '2024-04-07', '2024-04-17');

-- returns
INSERT INTO returns (loan_id, return_date) VALUES
(1, '2024-04-09'),
(2, '2024-04-11'),
(3, '2024-04-20');

-- =====================================
-- SAMPLE QUERIES (OPTIONAL)
-- =====================================

-- books with authors
SELECT b.title, a.name
FROM books b
JOIN authors a ON b.author_id = a.author_id;

-- issued books
SELECT b.title, m.name
FROM loans l
JOIN books b ON l.book_id = b.book_id
JOIN members m ON l.member_id = m.member_id;

-- top members
SELECT m.name, COUNT(*) AS total_books
FROM loans l
JOIN members m ON l.member_id = m.member_id
GROUP BY m.name
ORDER BY total_books DESC;

-- overdue books
SELECT m.name, b.title, l.due_date
FROM loans l
JOIN members m ON l.member_id = m.member_id
JOIN books b ON l.book_id = b.book_id
LEFT JOIN returns r ON l.loan_id = r.loan_id
WHERE r.return_date IS NULL
AND l.due_date < CURDATE();