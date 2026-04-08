# PlatinumRx Data Analyst Assignment

## Author Notes & Approach

---

## Folder Structure

```
Data_Analyst_Assignment/
├── SQL/
│   ├── 01_Hotel_Schema_Setup.sql    # CREATE TABLE + INSERT sample data for Hotel system
│   ├── 02_Hotel_Queries.sql         # Solutions for Part A (Questions 1–5)
│   ├── 03_Clinic_Schema_Setup.sql   # CREATE TABLE + INSERT sample data for Clinic system
│   └── 04_Clinic_Queries.sql        # Solutions for Part B (Questions 1–5)
├── Spreadsheets/
│   └── Ticket_Analysis.xlsx         # Workbook with ticket, feedbacks, and Analysis sheets
├── Python/
│   ├── 01_Time_Converter.py         # Minutes → human-readable string
│   └── 02_Remove_Duplicates.py      # Remove duplicate characters using a loop
└── README.md
```

---

## Phase 1: SQL

### Hotel System (Part A)

| Q# | Approach |
|----|----------|
| Q1 | Correlated subquery using `MAX(booking_date)` per user to get the latest room |
| Q2 | Join `bookings → booking_commercials → items`, filter `YEAR=2021 MONTH=11`, `SUM(qty * rate)` |
| Q3 | Same join on `booking_commercials`, filter October 2021, `HAVING SUM > 1000` |
| Q4 | CTE with `SUM(qty)` grouped by month+item, then `RANK()` window function for top/bottom |
| Q5 | CTE with `SUM(qty*rate)` per bill, then `DENSE_RANK()` to find rank = 2 per month |

### Clinic System (Part B)

| Q# | Approach |
|----|----------|
| Q1 | `GROUP BY sales_channel` + `SUM(amount)` filtered by year |
| Q2 | Join `clinic_sales → customer`, group by customer, `ORDER BY SUM DESC LIMIT 10` |
| Q3 | Two CTEs (monthly revenue + monthly expense), joined and subtracted for profit/loss |
| Q4 | Profit per clinic per city+month, then `RANK()` descending → rank 1 = most profitable |
| Q5 | Same as Q4 but `DENSE_RANK()` ascending → rank 2 = second least profitable |

> **Note on MySQL compatibility:** Q3 uses `FULL OUTER JOIN` which MySQL doesn't support natively. A commented-out `LEFT JOIN ... UNION` alternative is provided in the file.

---

## Phase 2: Spreadsheets (`Ticket_Analysis.xlsx`)

### Sheet: `ticket`
Contains raw ticket data: `ticket_id`, `created_at`, `closed_at`, `outlet_id`, `cms_id`

Two **helper columns** are added:
- **Same Day?** (col F): `=IF(INT(created_at)=INT(closed_at),"Yes","No")`  
  `INT()` strips the time component, leaving only the date serial number.
- **Same Hour?** (col G): `=IF(AND(INT(B2)=INT(C2),HOUR(B2)=HOUR(C2)),"Yes","No")`  
  Checks both the date part AND the hour part match.

### Sheet: `feedbacks`
- **ticket_created_at** (col D) is populated with:  
  `=IFERROR(VLOOKUP(A2, ticket!$E:$B, 2, FALSE), "Not Found")`  
  Uses `cms_id` (col A in feedbacks, col E in ticket) as the lookup key and returns `created_at` (col B in ticket).

### Sheet: `Analysis`
- Outlet-wise summary using `COUNTIFS`:
  - Same Day Count: `=COUNTIFS(ticket!$D:$D, outlet_id, ticket!$F:$F, "Yes")`
  - Same Hour Count: `=COUNTIFS(ticket!$D:$D, outlet_id, ticket!$G:$G, "Yes")`

---

## Phase 3: Python

### `01_Time_Converter.py`
```
Logic:
  hours             = total_minutes // 60   (integer division)
  remaining_minutes = total_minutes %  60   (modulo)

Output:
  130 → "2 hrs 10 minutes"
  110 → "1 hr 50 minutes"
   45 → "45 minutes"
```

### `02_Remove_Duplicates.py`
```
Logic:
  result = ""
  for char in input_string:
      if char not in result:
          result += char
  return result

  "programming" → "progamin"
  "aabbcc"      → "abc"
```

---

## Assumptions

1. SQL scripts use MySQL 8+ syntax. The `FULL OUTER JOIN` in Clinic Q3 requires PostgreSQL or the provided MySQL workaround.
2. Sample data was constructed to produce meaningful query results (bills > 1000, 2nd-highest bills, etc.).
3. VLOOKUP in the spreadsheet looks up `cms_id` from feedbacks in the ticket sheet's column E, returning column B (`created_at`).
4. "Same hour of the same day" means both the date AND the hour component match exactly.
