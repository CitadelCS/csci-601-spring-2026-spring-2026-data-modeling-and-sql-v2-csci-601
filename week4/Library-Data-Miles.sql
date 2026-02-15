INSERT INTO library.publishers (name, address, phone) VALUES
                                                          ('Penguin Books', '375 Hudson Street, New York, NY', '212-366-2000'),
                                                          ('HarperCollins', '195 Broadway, New York, NY', '212-207-7000'),
                                                          ('Simon & Schuster', '1230 Avenue of Americas, NY', '212-698-7000');

INSERT INTO library.library_branch (branch_name, address) VALUES
                                                              ('Central Library', '123 Main Street, Downtown'),
                                                              ('Westside Branch', '456 Oak Avenue, Westside'),
                                                              ('Eastside Branch', '789 Elm Street, Eastside');

INSERT INTO library.borrower (name, address, phone) VALUES
                                                        ('John Smith', '100 Maple Drive', '555-1234'),
                                                        ('Sarah Johnson', '200 Pine Street', '555-5678'),
                                                        ('Michael Brown', '300 Cedar Lane', '555-9012');

INSERT INTO library.book (title, publisher_name) VALUES
                                                     ('To Kill a Mockingbird', 'HarperCollins'),
                                                     ('1984', 'Penguin Books'),
                                                     ('The Great Gatsby', 'Simon & Schuster');

INSERT INTO library.book_authors (book_id, author_name) VALUES
                                                            (1, 'Harper Lee'),
                                                            (2, 'George Orwell'),
                                                            (3, 'F. Scott Fitzgerald');

INSERT INTO library.book_copies (book_id, branch_id, no_of_copies) VALUES
                                                                       (1, 1, 5),
                                                                       (2, 1, 3),
                                                                       (3, 2, 4);

INSERT INTO library.book_loans (book_id, branch_id, card_no, date_out, due_date) VALUES
                                                                                     (1, 1, 1, '2024-02-01', '2024-02-15'),
                                                                                     (2, 1, 2, '2024-02-05', '2024-02-19'),
                                                                                     (3, 2, 3, '2024-02-10', '2024-02-24');