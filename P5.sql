DROP FUNCTION IF EXISTS DivideQuantity;

DELIMITER //

CREATE FUNCTION DivideQuantity(val1 FLOAT, val2 FLOAT)
RETURNS FLOAT
DETERMINISTIC
NO SQL
BEGIN
    RETURN IF(val2 = 0, NULL, val1 / val2);
END //

DELIMITER ;

SET @second_value = 2;

SELECT 
    order_id, 
    quantity, 
    DivideQuantity(quantity, @second_value) AS _value
FROM order_details;