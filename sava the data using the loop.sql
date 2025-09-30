drop procedure if exists even_num;

delimiter $$

create procedure even_num()
begin
    declare counter int default 0;

    -- Create temporary table to store even numbers
    create temporary table if not exists num_even(num int);

    -- Clear the table if it already has data
    truncate table num_even;

    -- Loop to insert even numbers
    even_loop: loop
        insert into num_even values (counter);
        set counter = counter + 2;

        if counter > 10 then
            leave even_loop;
        end if;
    end loop even_loop;

    -- Select all even numbers
    select * from num_even;
end $$

delimiter ;

-- Call the procedure
call even_num();

