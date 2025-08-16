DELIMITER //

CREATE PROCEDURE GetWatchHistoryBySubscriber(IN sub_id INT)
begin
    select 
        s.Title as ShowTitle,
        w.WatchTime
    from 
        WatchHistory w
    join 
        Shows s on w.ShowID = s.ShowID
    where 
        w.SubscriberID = sub_id;
end //

DELIMITER ;
