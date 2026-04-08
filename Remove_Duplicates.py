"""
02_Remove_Duplicates.py
-----------------------
Given a string, remove all duplicate characters using a loop
and print the unique string (preserving first-occurrence order).

Example:
    "programming"  →  "progamin"
    "aabbcc"       →  "abc"
    "hello world"  →  "helo wrd"
"""


def remove_duplicates(input_string: str) -> str:
    """
    Remove duplicate characters from a string using a loop.
    Preserves the order of first occurrence.

    Args:
        input_string: Any string.

    Returns:
        A new string with duplicate characters removed.
    """
    result = ""  # start with an empty string

    for char in input_string:          # iterate over every character
        if char not in result:         # only add if not already present
            result += char             # append unique character

    return result


# ── Demo ──────────────────────────────────────────────────────────────────────
if __name__ == "__main__":
    test_cases = [
        "programming",
        "aabbcc",
        "hello world",
        "data analyst",
        "PlatinumRx",
        "",              # edge case: empty string
        "aaaa",          # edge case: all same characters
    ]

    for s in test_cases:
        print(f"Input : {repr(s)}")
        print(f"Output: {repr(remove_duplicates(s))}")
        print()
