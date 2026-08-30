from pathlib import Path
import pandas as pd, matplotlib.pyplot as plt
BASE=Path(__file__).resolve().parents[1]; OUT=BASE/'dashboard/screenshots'
df=pd.read_csv(BASE/'data/sample_data.csv')
def chart(s,title,xlabel,ylabel,name):
    plt.figure(figsize=(9,5)); plt.bar(s.index.astype(str),s.values)
    plt.title(title); plt.xlabel(xlabel); plt.ylabel(ylabel); plt.xticks(rotation=25)
    plt.tight_layout(); plt.savefig(OUT/name,dpi=160); plt.close()
chart(df.groupby('Start_Hour')['Energy_Consumed_kWh'].mean(),'Average Energy Consumed by Hour','Hour','Energy (kWh)','energy_by_hour.png')
chart(df.groupby('Charger_Type')['Waiting_Time_min'].mean().sort_values(ascending=False),'Average Waiting Time by Charger Type','Charger Type','Waiting Time (min)','waiting_by_charger.png')
chart(df.groupby('City')['Utilization_Rate'].mean().sort_values(ascending=False),'Average Station Utilization by City','City','Utilization Rate','utilization_by_city.png')
chart(df.groupby('Station_Type')['Revenue_INR'].sum().sort_values(ascending=False),'Revenue by Station Type','Station Type','Revenue (INR)','revenue_by_station_type.png')
print('Charts saved.')
