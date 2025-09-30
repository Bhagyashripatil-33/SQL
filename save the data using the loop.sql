delimiter $$

create procedure even_num()
begin
    declare counter int default 0;

    even_loop: loop
        select counter as even_number;
        set counter = counter + 2;

        if counter > 10 then
            leave even_loop;
        end if;
    end loop even_loop;
end $$

delimiter ;

-- Call the procedure
call even_num();


