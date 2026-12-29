import pandas as pd

def load_data():
    df_1=pd.read_excel('./Online Retail.xlsx',sheet_name="Online Retail")

    df=pd.concat([df_1],ignore_index=True)  # concatenate all the dataframes into one
    df.dropna(subset=['InvoiceNo','CustomerID'])
    df=df[~df['InvoiceNo'].astype(str).str.startswith('c')]
    df=df[df['Quantity']>0]
    df=df[df['UnitPrice']>0]
    df['Revanue']=df['Quantity']*df['UnitPrice']
    df['InvoiceDate']=pd.to_datetime(df['InvoiceDate'])
    df['Month']=df['InvoiceDate'].dt.to_period('M').astype(str)
    return df