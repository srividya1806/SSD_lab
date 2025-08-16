DELIMITER //

CREATE PROCEDURE PrintAllSubscribersWatchHistory()
begin
    declare done INT default false;
    declare sub_id INT;

    declare cur cursor for
        select SubscriberID from Subscribers;

     declare continue handler for not found set done = true;

    open cur;

    read_loop: loop
        fetch cur into sub_id;
        if done then
            leave read_loop;
        end if;

        CALL GetWatchHistoryBySubscriber(sub_id);

    end loop;

    -- Close the cursor
    CLOSE cur;
END //

DELIMITER ;