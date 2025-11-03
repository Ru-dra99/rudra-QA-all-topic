import json
import pandas as pd

def save_records_to_files(records, csv_path, json_path):
    """Save data to CSV and JSON files."""
    df = pd.DataFrame(records)
    df.to_csv(csv_path, index=False)
    with open(json_path, "w", encoding="utf-8") as f:
        json.dump(records, f, ensure_ascii=False, indent=2)

def remove_duplicate_records(records):
    """Deduplicate based on Username + Employee Name + Status."""
    seen = set()
    unique = []
    for r in records:
        key = (r.get("Username"), r.get("Employee Name"), r.get("Status"))
        if key not in seen:
            unique.append(r)
            seen.add(key)
    return unique
