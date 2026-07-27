import pandas as pd

df = pd.read_excel(r"C:\Users\katnai\Desktop\Flöden\Huddinge\create_match_xml.xlsx")

# Build a list of {id: link} objects
result = [
    {str(row.iloc[0]): str(row.iloc[1])}
    for _, row in df.iterrows()
]

import json
with open(r"C:\Users\katnai\Desktop\Flöden\Huddinge\output2.json", "w", encoding="utf-8") as f:
    json.dump(result, f, indent=2, ensure_ascii=False)