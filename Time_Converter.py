"""
01_Time_Converter.py
--------------------
Convert an integer number of minutes into a human-readable string.

Examples:
    130  →  "2 hrs 10 minutes"
    110  →  "1 hr 50 minutes"
      45 →  "45 minutes"
      60 →  "1 hr 0 minutes"
"""


def convert_minutes(total_minutes: int) -> str:
    """
    Convert total minutes to a human-readable hours/minutes string.

    Args:
        total_minutes: A non-negative integer representing minutes.

    Returns:
        A formatted string like "2 hrs 10 minutes" or "45 minutes".
    """
    if total_minutes < 0:
        raise ValueError("Minutes cannot be negative.")

    hours = total_minutes // 60          # integer division
    remaining_minutes = total_minutes % 60  # remainder

    if hours == 0:
        return f"{remaining_minutes} minutes"
    elif hours == 1:
        return f"{hours} hr {remaining_minutes} minutes"
    else:
        return f"{hours} hrs {remaining_minutes} minutes"


# ── Demo ──────────────────────────────────────────────────────────────────────
if __name__ == "__main__":
    test_cases = [130, 110, 60, 45, 0, 200, 1440]

    for mins in test_cases:
        print(f"{mins:>5} minutes  →  {convert_minutes(mins)}")
