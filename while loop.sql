drop procedure if exists count_while;
delimiter $$

create procedure count_while()
begin
    declare counter int default 1;

    while counter <= 5 do
        select counter;
        set counter = counter + 1;
    end while;
end $$

delimiter ;

-- Call the procedure
call count_while();
