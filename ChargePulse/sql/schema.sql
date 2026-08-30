CREATE TABLE ev_charging_sessions (
Session_ID BIGINT PRIMARY KEY, Station_ID BIGINT, City VARCHAR(50), Station_Type VARCHAR(30),
Charger_Type VARCHAR(30), Vehicle_Type VARCHAR(30), Session_Date DATE, Start_Hour INT,
Day_of_Week VARCHAR(15), Peak_Hour VARCHAR(15), Weather VARCHAR(20), Station_Capacity INT,
Battery_Capacity_kWh DECIMAL(7,2), Energy_Consumed_kWh DECIMAL(8,2),
Charging_Duration_min DECIMAL(8,2), Waiting_Time_min DECIMAL(8,2),
Utilization_Rate DECIMAL(6,3), Electricity_Cost_per_kWh DECIMAL(6,3),
Charging_Price_per_kWh DECIMAL(6,2), Revenue_INR DECIMAL(12,2),
Energy_Cost_INR DECIMAL(12,2), Gross_Margin_INR DECIMAL(12,2),
Customer_Rating DECIMAL(2,1), Payment_Method VARCHAR(30), Session_Status VARCHAR(20));
