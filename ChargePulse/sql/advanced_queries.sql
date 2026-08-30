-- Rank cities by utilization
WITH x AS (SELECT City,COUNT(*) sessions,AVG(Utilization_Rate) utilization,AVG(Waiting_Time_min) waiting
FROM ev_charging_sessions GROUP BY City)
SELECT City,sessions,ROUND(100*utilization,2) utilization_pct,ROUND(waiting,2) avg_waiting_min,
RANK() OVER(ORDER BY utilization DESC) utilization_rank FROM x ORDER BY utilization_rank;

-- Flag stations needing capacity review
WITH x AS (SELECT Station_ID,City,Station_Type,COUNT(*) sessions,AVG(Utilization_Rate) utilization,AVG(Waiting_Time_min) waiting
FROM ev_charging_sessions GROUP BY Station_ID,City,Station_Type)
SELECT Station_ID,City,Station_Type,sessions,ROUND(100*utilization,2) utilization_pct,ROUND(waiting,2) avg_waiting_min,
CASE WHEN utilization>=.80 AND waiting>10 THEN 'High Priority'
WHEN utilization>=.70 OR waiting>8 THEN 'Review' ELSE 'Normal' END capacity_flag
FROM x ORDER BY utilization DESC,waiting DESC;

-- Hourly demand ranking
WITH x AS (SELECT Start_Hour,COUNT(*) sessions,SUM(Energy_Consumed_kWh) energy_kwh
FROM ev_charging_sessions GROUP BY Start_Hour)
SELECT Start_Hour,sessions,ROUND(energy_kwh,2) energy_kwh,
RANK() OVER(ORDER BY sessions DESC) demand_rank FROM x ORDER BY demand_rank;

-- Rolling 7-day energy demand
WITH x AS (SELECT Session_Date,SUM(Energy_Consumed_kWh) energy_kwh
FROM ev_charging_sessions GROUP BY Session_Date)
SELECT Session_Date,ROUND(energy_kwh,2) energy_kwh,
ROUND(AVG(energy_kwh) OVER(ORDER BY Session_Date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW),2) rolling_7_day_energy
FROM x ORDER BY Session_Date;
