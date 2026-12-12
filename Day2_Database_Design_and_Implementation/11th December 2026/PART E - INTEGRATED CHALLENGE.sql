/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 02 - Extended DDL Assignment
Topic        : Integrated Challenge
Purpose      : Integrated Challenge
Author       : Emil Mary Thomas
Date         : 11-12-2026
--------------------------------------------------
*/
-- 1. Switch to the database and list all tables
USE library_db;
SHOW TABLES;

-- 2. Display the structure of book and member
DESCRIBE book;
DESCRIBE member;

-- 3. Create an index on book(title)
CREATE INDEX idx_book_title ON book(title);

-- 4. Add the publisher column to book
ALTER TABLE book ADD COLUMN publisher VARCHAR(80);

-- 5. Rename publisher to publisher_name
ALTER TABLE book RENAME COLUMN publisher TO publisher_name;

-- 6. Show the final structure of book
DESCRIBE book;

-- 1. Remove all rows and reset AUTO_INCREMENT to 1
TRUNCATE TABLE book;

-- 2. Confirm the row count is zero
SELECT COUNT(*) FROM book;

/*
TRUNCATE is preferable in this testing scenario for two main reasons:

Performance: TRUNCATE drops and recreates the table's data pages, which is significantly faster than DELETE, which has to scan the table row-by-row and log every individual deletion in the transaction log.

Auto-Increment Reset: TRUNCATE automatically resets the AUTO_INCREMENT counter back to 1. To achieve the exact same result with DELETE, you would have to run two separate commands: DELETE FROM book; and ALTER TABLE book AUTO_INCREMENT = 1;.

Q21
Two reasons ALTER TABLE is better in production:

Data Preservation: ALTER TABLE allows you to modify the schema while keeping the existing data intact. Dropping and recreating the table requires you to back up all the data, drop the table, recreate it, and reload the data—which is highly risky and can result in catastrophic data loss if something goes wrong.

Minimizes Downtime and Dependency Breakage: Dropping a table breaks all dependent database objects (like Views, Stored Procedures, and Foreign Keys). It also requires the database to rebuild all indexes from scratch. ALTER TABLE generally minimizes downtime and can preserve existing constraints, indexes, and permissions.

One situation where dropping and recreating is acceptable:
It is acceptable to DROP and recreate a table in a local development or isolated testing environment where the data is completely disposable (e.g., seed data or test fixtures). It is also acceptable if you are doing a massive structural overhaul of a table so complex that it's easier to write a script to create a new table, migrate the data over, and drop the old one, but this should only be done during a scheduled maintenance window.*/


