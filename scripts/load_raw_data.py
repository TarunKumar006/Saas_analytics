from sqlalchemy import create_engine
import pandas as pd

USERNAME = "postgres"
PASSWORD = "root"
HOST = "localhost"
PORT = "5432"
DATABASE = "saas_analytics"

# Connection string
DATABASE_URL = (
    f"postgresql+psycopg2://{USERNAME}:{PASSWORD}"
    f"@{HOST}:{PORT}/{DATABASE}"
)

# Create SQLAlchemy engine
engine = create_engine(DATABASE_URL)

# Read CSV
df = pd.read_csv(r"data\raw\SaaS-Sales.csv")

print(df.head())

df.to_sql(
    name = "saas_sales", # name of the table
    con = engine, # connection to database
    schema= "raw", # name of schema
    if_exists="replace", # if the table already exists, replace it
    index = False # do not write the index column to the database
)

print("Data loaded into raw.saas_sales table successfully.")