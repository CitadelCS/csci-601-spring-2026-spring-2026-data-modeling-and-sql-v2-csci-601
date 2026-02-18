INSERT INTO library.book(title, publisher_name)
VALUES ('Book 1', 'Publisher 1');
INSERT INTO library.book(title, publisher_name)
VALUES ('Book 2', 'Publisher 2');
INSERT INTO library.book(title, publisher_name)
VALUES ('Book 3', 'Publisher 3');

INSERT INTO library.book_author(author_name)
VALUES ('Author 1');
INSERT INTO library.book_author(author_name) VALUES
('Author 2'),
('Author 3');

INSERT INTO library.publisher(name, address, phone) VALUES
('Publisher 1', 'Address 1', 'Phone 1'),
('Publisher 2', 'Address 2', 'Phone 2'),
('Publisher 3', 'Address 3', 'Phone 3');

INSERT INTO library.book_copies(book_id, branch_id, no_of_copies) VALUES
(0, 0, 3),
(1, 1, 6),
(2, 2, 9);

INSERT INTO library.book_loans(book_id, branch_id, card_no, date_out, due_date) VALUES
(0, 0, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(1, 1, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 2, 2, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO library.library_branch(branch_name, address) VALUES
('Branch 1', 'Address 1'),
('Branch 2', 'Address 2'),
('Branch 3', 'Address 3');

INSERT INTO library.borrower(name, address, phone) VALUES
('Borrower 1', 'Address 1', 'Phone 1'),
('Borrower 2', 'Address 2', 'Phone 2'),
('Borrower 3', 'Address 3', 'Phone 3');

