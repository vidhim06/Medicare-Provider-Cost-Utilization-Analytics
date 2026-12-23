
import requests
import pandas as pd

url = "https://data.cms.gov/data-api/v1/dataset/ca9b5ef0-1386-4759-b2b6-5f9b35116786/data"

response = requests.get(
    url,
    params={"size": 5000, "offset": 0},
    timeout=60
)

print("Status Code:", response.status_code)

response.raise_for_status()

df = pd.DataFrame(response.json())

print("Dataset Shape:", df.shape)
print(df.head())

df.to_csv(
    "data/raw/medicare_inpatient_2024.csv",
    index=False
)

print("Download successful!")
