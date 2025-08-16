DELIMITER //

CREATE PROCEDURE AddSubscriberIfNotExists(IN subName VARCHAR(100))
begin
    declare cnt INT;
    declare new_id INT;
    
    select COUNT(*) into cnt
    from Subscribers
    where SubscriberName = subName;

    if cnt = 0 then
        
        select IFNULL(MAX(SubscriberID), 0) + 1 into new_id
        from Subscribers;

        insert into Subscribers (SubscriberID, SubscriberName, SubscriptionDate)
        values (new_id, subName, CURDATE());

        
        select CONCAT('Subscriber "', subName, '" is added') as Message;
    else
    
        select CONCAT('Subscriber "', subName, '" already exists.') as Message;
    end if;
end //

DELIMITER ;


