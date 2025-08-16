DELIMITER //

CREATE PROCEDURE SendWatchTimeReport()
begin 
    declare done INT default false;
    declare sub_id INT;
    declare watch_count INT;

    declare cur cursor for select SubscriberID from Subscribers;
    declare continue handler for not found set done = TRUE;

    open cur;

    read_loop: loop
        fetch cur into sub_id;
        IF done THEN
            LEAVE read_loop;
        END IF;

        SELECT COUNT(*) INTO watch_count
        FROM WatchHistory
        WHERE SubscriberID = sub_id;

        IF watch_count > 0 THEN
        
            CALL GetWatchHistoryBySubscriber(sub_id);
        END IF;
    END LOOP;

    CLOSE cur;
END //

DELIMITER ;