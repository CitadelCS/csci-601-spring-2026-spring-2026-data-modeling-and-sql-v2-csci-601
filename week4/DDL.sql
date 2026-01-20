-- SQL DATA DEFINITION LANGUAGE AND COMMANDS

/*
MySQL supports multiple storage engines (or “table handlers” as they used to be known). 
Each storage engine implements tables that have a specific set of properties or characteristics. 
*/
-- SHOW ENGINES;
/* The Support column value is YES or NO to indicate that the engine is or is not available, 
DISABLED if the engine is present but turned off, or DEFAULT for the storage engine that the server uses by default. 
The engine designated as DEFAULT should be considered available. The Transactions column indicates whether an engine supports transactions. 
XA and Savepoints indicate whether an engine supports distributed transactions (not covered in this book) and partial transaction rollback.
*/

-- SYSTEM INFORMATION

-- SELECT NOW();

/* 
CREATE TABLE [IF NOT EXISTS] table_name(
   column_1_definition,
   column_2_definition,
   ...,
   table_constraints
) ENGINE=storage_engine;

column_name data_type(length) [NOT NULL] [DEFAULT value] [AUTO_INCREMENT] column_constraint;
*/

CREATE SCHEMA IF NOT EXISTS csci601;

CREATE TABLE IF NOT EXISTS csci601.tasks (
    task_id serial PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    due_date DATE,
    status int NOT NULL,
    priority int NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS csci601.checklists (
    todo_id serial,
    task_id INT,
    todo VARCHAR(255) NOT NULL,
    is_completed BOOLEAN NOT NULL DEFAULT FALSE,
    PRIMARY KEY (todo_id , task_id),
    FOREIGN KEY (task_id)
        REFERENCES tasks (task_id)
        ON UPDATE RESTRICT ON DELETE CASCADE
);

