INSERT INTO publisher (name, address, phone) VALUES
                                                 ('Penguin Books', 'New York, NY', '111-111-1111'),
                                                 ('HarperCollins', 'New York, NY', '222-222-2222'),
                                                 ('O''Reilly Media', 'Sebastopol, CA', '333-333-3333');

INSERT INTO book (title, publisher_name) VALUES
                                             ('SQL Fundamentals', 'Penguin Books'),
                                             ('Advanced Databases', 'HarperCollins'),
                                             ('Learning PostgreSQL', 'O''Reilly Media');

INSERT INTO book_authors (book_id, author_name) VALUES
                                                    (1, 'John Smith'),
                                                    (2, 'Alice Johnson'),
                                                    (3, 'Robert Brown');

INSERT INTO library_branch (branch_name, address) VALUES
                                                      ('Downtown Branch', '100 Main St'),
                                                      ('Uptown Branch', '200 Oak Ave'),
                                                      ('Westside Branch', '300 Pine Rd');

INSERT INTO book_copies (book_id, branch_id, no_of_copies) VALUES
                                                               (1, 1, 5),
                                                               (2, 2, 3),
                                                               (3, 3, 7);

INSERT INTO borrower (name, address, phone) VALUES
                                                ('Ryan Lutz', 'Charlotte, NC', '444-444-4444'),
                                                ('Mason Lee', 'Raleigh, NC', '555-555-5555'),
                                                ('Emma Davis', 'Columbia, SC', '666-666-6666');

INSERT INTO book_loans (book_id, branch_id, card_no, date_out, due_date) VALUES
                                                                             (1, 1, 1, '2026-02-01', '2026-02-15'),
                                                                             (2, 2, 2, '2026-02-05', '2026-02-19'),
                                                                             (3, 3, 3, '2026-02-10', '2026-02-24');

