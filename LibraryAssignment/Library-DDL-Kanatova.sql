INSERT INTO PUBLISHER VALUES
                          ('Nick', 'New York', '111-111-2222'),
                          ('Sam', 'Chicago', '222-222-3333'),
                          ('Zack', 'California', '333-333-4444');

INSERT INTO BOOK (Title, Publisher_name) VALUES
                                             ('Database Systems', 'Pearson'),
                                             ('Operating Systems', 'McGrawHill'),
                                             ('Learning SQL', 'OReilly');

INSERT INTO BOOK_AUTHORS VALUES
                             (1, 'Elmasri'),
                             (2, 'Silberschatz'),
                             (3, 'Beaulieu');

INSERT INTO LIBRARY_BRANCH (Branch_name, Address) VALUES
                                                      ('Central', 'Main Street'),
                                                      ('East Branch', 'East Avenue'),
                                                      ('West Branch', 'West Boulevard');

INSERT INTO BOOK_COPIES VALUES
                            (1, 1, 5),
                            (2, 2, 3),
                            (3, 3, 7);

INSERT INTO BORROWER (Name, Address, Phone) VALUES
                                                ('John Smith', 'Street 1', '444-444-5555'),
                                                ('Alice Brown', 'Street 2', '555-555-6666'),
                                                ('Bob White', 'Street 3', '666-666-7777');

INSERT INTO BOOK_LOANS VALUES
                           (1, 1, 1, '2026-02-01', '2026-02-15'),
                           (2, 2, 2, '2026-02-02', '2026-02-16'),
                           (3, 3, 3, '2026-02-03', '2026-02-17');
