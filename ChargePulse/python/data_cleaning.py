from pathlib import Path
import pandas as pd
BASE=Path(__file__).resolve().parents[1]; DATA=BASE/'data'
df=pd.read_csv(DATA/'sample_data.csv')
df['Session_Date']=pd.to_datetime(df['Session_Date'],errors='coerce')
df=df.drop_duplicates('Session_ID')
df['Revenue_per_kWh']=df['Revenue_INR']/df['Energy_Consumed_kWh']
df['Is_Long_Wait']=(df['Waiting_Time_min']>10).astype(int)
df.to_csv(DATA/'cleaned_sample.csv',index=False)
print(f'Cleaned rows: {len(df):,}')
