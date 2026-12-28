CREATE DATABASE OLA1;
USE OLA1;

#Retrieving all successful bookings:
CREATE VIEW Successful_bookings AS 
SELECT * FROM Bookings WHERE Booking_Status = 'Success';

#Average ride distance for each vehicle type:
CREATE VIEW Avg_Ride_Distance_For_Each_Vehicle AS 
SELECT Vehicle_Type , AVG(Ride_Distance) AS Avg_Distance FROM Bookings GROUP BY Vehicle_Type;


#Total number of cancelled rides by customers:
CREATE VIEW cancelled_rides_by_customers AS 
SELECT COUNT(*) FROM Bookings WHERE Booking_Status = 'Canceled by Customer';


#Top 5 customers who booked the highest number of rides:
create view top_5_customers AS 
SELECT Customer_ID , count(Booking_ID) as 
Total_rides from Bookings group by Customer_ID order by Total_rides DESC LIMIT 5;


#Number of rides cancelled by drivers due to personal and car-related issues:
CREATE VIEW Cancelled_for_Personal_Car_related_issue 
AS SELECT COUNT(*) FROM Bookings WHERE Canceled_Rides_by_Driver = 'Personal & Car related issue';


#Maximum and Minimum driver ratings for Prime Sedan bookings:
CREATE VIEW Max_Min_Driver_Rating AS 
SELECT Vehicle_Type, 
MAX(CAST(Driver_Ratings AS DECIMAL(3,2))) AS max_driver_rating, 
MIN(CAST(Driver_Ratings AS DECIMAL(3,2))) AS min_driver_rating 
FROM Bookings 
WHERE Vehicle_Type = 'Prime Sedan'
AND Driver_Ratings IS NOT NULL AND TRIM(Driver_Ratings) <> '';


#Rides where payment was made using UPI:
CREATE VIEW UPI_RIDES AS SELECT * FROM Bookings WHERE Payment_Method = 'UPI';


#Average customer rating per vehicle type:
CREATE VIEW Avg_Vehicle_Customer_Rating AS 
SELECT Vehicle_Type , AVG(CAST(Customer_Rating AS DECIMAL (3,2))) AS Avg_Customer_Rating FROM Bookings 
WHERE Customer_Rating IS NOT NULL 
AND TRIM(Customer_Rating)<>'' 
GROUP BY Vehicle_Type;


#Total booking value of rides completed successfully:
CREATE VIEW total_booking_value AS
SELECT SUM(Booking_Value) AS total_value FROM Bookings WHERE Booking_Status = 'Success';


#List of all incomplete rides along with the reason:
CREATE VIEW Incomplete_Rides_reasons AS
SELECT Booking_ID , Incomplete_Rides_Reason FROM Bookings WHERE Incomplete_Rides = 'Yes';
