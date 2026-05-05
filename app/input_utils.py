from datetime import datetime


def get_text(prompt, required=True):
    while True:
        value = input(prompt).strip()
        if value or not required:
            return value
        print("This field is required.")


def get_int(prompt):
    while True:
        value = input(prompt).strip()
        try:
            return int(value)
        except ValueError:
            print("Please enter a valid integer.")


def get_float(prompt):
    while True:
        value = input(prompt).strip()
        try:
            return float(value)
        except ValueError:
            print("Please enter a valid number.")


def get_date(prompt, required=True):
    while True:
        value = input(prompt).strip()
        if not value and not required:
            return None
        try:
            datetime.strptime(value, "%Y-%m-%d")
            return value
        except ValueError:
            print("Please enter a date in YYYY-MM-DD format.")


def print_rows(rows):
    if not rows:
        print("\nNo records found.\n")
        return

    headers = list(rows[0].keys())
    print()
    print(" | ".join(headers))
    print("-" * 100)

    for row in rows:
        print(" | ".join(str(row.get(header, "")) for header in headers))

    print()
