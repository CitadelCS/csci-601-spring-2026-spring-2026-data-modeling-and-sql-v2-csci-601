USE classicmodels;

/* MySQL Stored Procedures*/


DELIMITER $$

CREATE PROCEDURE GetCustomers()
BEGIN
	SELECT customerName, city, state, postalCode, country
	FROM customers
	ORDER BY customerName;    
END$$
DELIMITER ;

CALL GetCustomers();

/* First, change the default delimiter to $$
Second, use (;) in the body of the stored procedure and $$ after the END keyword to end the stored procedure.
Third, change the default delimiter back to a semicolon (;)*/

DELIMITER $$

CREATE PROCEDURE GetEmployees()
BEGIN
    SELECT firstName, lastName, city, state, country
    FROM employees NNER JOIN offices using (officeCode);
    
END$$

DELIMITER ;

DROP PROCEDURE GetEmployees;


-- In MySQL, a parameter has one of three modes: IN,OUT, or INOUT.
-- https://www.mysqltutorial.org/stored-procedures-parameters.aspx 

-- EXAMPLE WITH IN PARAMETER
DELIMITER //

CREATE PROCEDURE GetOfficeByCountry(
	IN countryName VARCHAR(255)
)
BEGIN
	SELECT * 
 	FROM offices
	WHERE country = countryName;
END //

DELIMITER ;

CALL GetOfficeByCountry('USA');

-- EXAMPLE WITH OUT PARAMETER
DELIMITER $$

CREATE PROCEDURE GetOrderCountByStatus (
	IN  orderStatus VARCHAR(25),
	OUT total INT
)
BEGIN
	SELECT COUNT(orderNumber)
	INTO total
	FROM orders
	WHERE status = orderStatus;
END$$

DELIMITER ;

CALL GetOrderCountByStatus('Shipped',@total);
SELECT @total;

-- EXAMPLE WITH INOUT PARAMETER
DELIMITER $$

CREATE PROCEDURE SetCounter(
	INOUT counter INT,
    IN inc INT
)
BEGIN
	SET counter = counter + inc;
END$$

DELIMITER ;

SET @counter = 1;
CALL SetCounter(@counter,1); -- 2
CALL SetCounter(@counter,1); -- 3
CALL SetCounter(@counter,5); -- 8
SELECT @counter; -- 8

