delimiter $$

create procedure sum_of()
begin
    declare counter int default 1;
    declare total int default 0;

    sum_loop: loop
        set total = total + counter;
        set counter = counter + 1;

        if counter > 10 then
            leave sum_loop;
        end if;
    end loop sum_loop;

    select total as result;
end $$

delimiter ;


call sum_of();



