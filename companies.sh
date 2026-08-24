#!/bin/bash

URL="https://raw.githubusercontent.com/datasets/s-and-p-500-companies/refs/heads/main/data/constituents.csv"

curl -L -s "$URL" | python3 -c '
import sys
import csv
import re

reader = csv.DictReader(sys.stdin)

companies = []

for row in reader:
    company = row.get("Security", "").strip()
    location = row.get("Headquarters Location", "").strip()
    founded = row.get("Founded", "").strip()

    match = re.search(r"\d{4}", founded)

    if company and location and match:
        year = int(match.group())
        companies.append((year, company, location))

companies.sort(key=lambda x: x[0])

print("Company Name | Location | Founding Year")
print("-" * 80)

for year, company, location in companies:
    print(f"{company} | {location} | {year}")
'