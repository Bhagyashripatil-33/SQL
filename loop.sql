-- stored procedures with loops 
 DELIMITER $$ 

CREATE PROCEDURE counter ()
BEGIN 
    DECLARE counter INT DEFAULT 1;

    loop_label: LOOP
        SELECT counter;
        SET counter = counter + 1;
        
        IF counter > 10 THEN 
            LEAVE loop_label;
        END IF;
    END LOOP loop_label;
END $$ 

DELIMITER ;

 
 
CALL counter();



