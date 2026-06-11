import pandas as pd
import os

from dotenv import load_dotenv
from sqlalchemy import create_engine

load_dotenv()

# EXTRACT


print("Loading raw dataset...")

df = pd.read_csv("data/insurance_claims.csv")

print("Dataset loaded successfully!")
print("Shape:", df.shape)


# CLEANING


print("\nCleaning data...")

# Drop useless column
df.drop(columns=['_c39'], inplace=True)

# Replace '?' with proper missing values
df.replace('?', pd.NA, inplace=True)

print("Data cleaning completed!")
print("Shape after cleaning:", df.shape)

# DATE CONVERSION


print("\nConverting date columns...")

df['policy_bind_date'] = pd.to_datetime(df['policy_bind_date'])
df['incident_date'] = pd.to_datetime(df['incident_date'])

print("Date conversion completed!")


# FEATURE ENGINEERING


# Vehicle Age
print("\nCreating vehicle_age feature...")

df['vehicle_age'] = (
    df['incident_date'].dt.year
    - df['auto_year']
)

print("vehicle_age created!")

# Policy Duration
print("\nCreating policy_duration_days feature...")

df['policy_duration_days'] = (
    df['incident_date']
    - df['policy_bind_date']
).dt.days

print("policy_duration_days created!")

# Age Group
print("\nCreating age_group feature...")

df['age_group'] = pd.cut(
    df['age'],
    bins=[18, 25, 35, 45, 55, 100],
    labels=['18-25', '26-35', '36-45', '46-55', '56+']
)

print("age_group created!")

# Claim Premium Ratio
print("\nCreating claim_premium_ratio feature...")

df['claim_premium_ratio'] = (
    df['total_claim_amount']
    / df['policy_annual_premium']
)

print("claim_premium_ratio created!")

# Preview new features
print("\nPreview of engineered features:")

print(
    df[
        [
            'vehicle_age',
            'policy_duration_days',
            'age_group',
            'claim_premium_ratio'
        ]
    ].head()
)

# SAVE FEATURED DATASET

print("\nSaving featured dataset...")

df.to_csv(
    "data/featured_insurance_claims.csv",
    index=False
)

print("Featured dataset saved!")


# LOAD TO MYSQL


print("\nConnecting to MySQL...")

username = os.getenv("MYSQL_USER")
password = os.getenv("MYSQL_PASSWORD")
host = os.getenv("MYSQL_HOST")
database = os.getenv("MYSQL_DATABASE")

engine = create_engine(
    f"mysql+pymysql://{username}:{password}@{host}/{database}"
)

print("MySQL connection established!")

print("\nLoading data into MySQL...")

df.to_sql(
    name="featured_insurance_claims",
    con=engine,
    if_exists="replace",
    index=False
)

print("Data loaded successfully!")


# VERIFICATION


print("\nVerifying load...")

query = """
SELECT COUNT(*) AS total_rows
FROM featured_insurance_claims
"""

result = pd.read_sql(query, engine)

print(result)


# SUCCESS MESSAGE

print("\nETL Pipeline Completed Successfully!")