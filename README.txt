Created new database name with name as Hotstar 

Initially created tables then inserted sample data 

Then run all the stored procedure files
  ListAllSubscribers          (lists all subscribers one by one)
  GetWatchHistoryBySubscriber (shows all shows watched by a subscriber with time)
  AddSubscriberIfNotExists    (adds a subscriber only if not already present)
  SendWatchTimeReport        (prints watch report for subscribers who watched something)
  PrintAllSubscribersWatchHistory (loops through each subscriber and prints their watch history)
  
  
After running, you can test by calling the procedures:
   CALL ListAllSubscribers
   CALL GetWatchHistoryBySubscriber
   CALL AddSubscriberIfNotExists
   CALL SendWatchTimeReport
   CALL PrintAllSubscribersWatchHistory

   Github link : https://github.com/srividya1806/SSD_lab.git
