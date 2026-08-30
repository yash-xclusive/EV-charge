-- Overall KPIs
SELECT COUNT(*) total_sessions, ROUND(AVG(Utilization_Rate)*100,2) avg_utilization_pct,
ROUND(AVG(Waiting_Time_min),2) avg_waiting_min, ROUND(SUM(Energy_Consumed_kWh),2) total_energy_kwh,
ROUND(SUM(Revenue_INR),2) total_revenue, ROUND(AVG(Customer_Rating),2) avg_rating
FROM ev_charging_sessions;
-- Hourly demand
SELECT Start_Hour,COUNT(*) sessions,SUM(Energy_Consumed_kWh) energy_kwh,AVG(Waiting_Time_min) avg_waiting_min
FROM ev_charging_sessions GROUP BY Start_Hour ORDER BY Start_Hour;
-- City performance
SELECT City,COUNT(*) sessions,AVG(Utilization_Rate)*100 utilization_pct,AVG(Waiting_Time_min) avg_waiting_min,SUM(Revenue_INR) revenue
FROM ev_charging_sessions GROUP BY City ORDER BY utilization_pct DESC;
-- Charger performance
SELECT Charger_Type,COUNT(*) sessions,AVG(Charging_Duration_min) avg_charge_min,AVG(Waiting_Time_min) avg_waiting_min,
AVG(Utilization_Rate)*100 utilization_pct,SUM(Gross_Margin_INR) gross_margin
FROM ev_charging_sessions GROUP BY Charger_Type ORDER BY utilization_pct DESC;
-- Peak vs off-peak
SELECT Peak_Hour,COUNT(*) sessions,AVG(Waiting_Time_min) avg_waiting_min,AVG(Utilization_Rate)*100 utilization_pct,SUM(Revenue_INR) revenue
FROM ev_charging_sessions GROUP BY Peak_Hour;
-- Weather
SELECT Weather,COUNT(*) sessions,AVG(Waiting_Time_min) avg_waiting_min,AVG(Customer_Rating) avg_rating
FROM ev_charging_sessions GROUP BY Weather ORDER BY avg_waiting_min DESC;
-- Station type
SELECT Station_Type,COUNT(*) sessions,AVG(Utilization_Rate)*100 utilization_pct,SUM(Revenue_INR) revenue
FROM ev_charging_sessions GROUP BY Station_Type ORDER BY utilization_pct DESC;
-- High wait
SELECT City,Charger_Type,COUNT(*) high_wait_sessions,AVG(Waiting_Time_min) avg_waiting_min
FROM ev_charging_sessions WHERE Waiting_Time_min>10 GROUP BY City,Charger_Type ORDER BY high_wait_sessions DESC;
