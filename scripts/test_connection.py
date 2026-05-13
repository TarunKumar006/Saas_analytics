from sqlalchemy import create_engine
import pandas as pd

USERNAME = "postgres"
PASSWORD = "root"
HOST = "localhost"
PORT = "5432"
DATABASE = "Saas analytics"

DATABASE_URL = (
    f"postgresql+psycopg2://{USERNAME}:{PASSWORD}@{HOST}:{PORT}/{DATABASE}"
    
)

engine = create_engine(DATABASE_URL)

query = "SELECT version();"

df = pd.read_sql(query, engine)

print(df)