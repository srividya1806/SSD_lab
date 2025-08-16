use Hotstar;

DELIMITER //
CREATE procedure ListAllSubscribers() 
begin
   declare done INT default false;
   declare sub_name varchar(100);
   declare cur cursor for
     select SubscriberName from Subscribers;
   declare continue handler for not found set done = true;
   
   open cur;
   
   read_loop: loop
     fetch cur into sub_name;
     if done then
        leave read_loop;
	end if;
    select sub_name as Subscriber;
   end loop;
   
   
   close cur;
end //

 DELIMITER ;
 
call ListAllSubscribers();
 
--  showing result in 3 differnt result grid  because When you run a SELECT in a loop inside a stored procedure, MySQL sends each SELECT as a separate result set, so your client (e.g., MySQL Workbench, phpMyAdmin) shows each subscriber in its own "grid" tab.