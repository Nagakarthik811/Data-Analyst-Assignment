# 📘 Assignment README

## 🧠 Overview

This assignment covers three areas:

* SQL Querying
* Spreadsheet Analysis (Excel/Google Sheets)
* Python Programming

The solutions focus on clarity, correctness, and real-world best practices.

---

# 🗄️ SQL Proficiency

## 🏨 Hotel Management System

### ✔ Approach:

* Used **JOINs** to combine tables (users, bookings, items, billing)
* Used **GROUP BY + SUM()** to calculate total billing
* Used **DATE filters** (`>=` and `<`) for efficient querying
* Used **WINDOW FUNCTIONS (RANK/DENSE_RANK)** for ranking problems

### ✔ Key Concepts:

* Last booking → `MAX(date)`
* Billing → `quantity × rate`
* Monthly analysis → `DATE_TRUNC()`
* Ranking → `RANK()` / `DENSE_RANK()`

---

## 🏥 Clinic Management System

### ✔ Approach:

* Separated **revenue (clinic_sales)** and **expenses**
* Calculated **profit = revenue - expense**
* Used **CTEs (WITH clause)** for clarity
* Used **window functions** for top/least rankings

### ✔ Key Concepts:

* Channel-wise revenue → `GROUP BY sales_channel`
* Top customers → `ORDER BY SUM(amount)`
* Monthly report → revenue, expense, profit
* Ranking per city/state → `PARTITION BY`

---

# 📊 Spreadsheet Proficiency

## ✔ Task 1: Populate ticket_created_at

### Approach:

* Used **XLOOKUP** to map `cms_id` between sheets

### Formula:

```excel
=XLOOKUP(cms_id, ticket!cms_id, ticket!created_at)
```

---

## ✔ Task 2: Outlet-wise ticket counts

### Step 1: Helper Columns

* Extract date:

```excel
=INT(created_at)
```

* Extract hour:

```excel
=HOUR(created_at)
```

---

### Step 2: Same Day Check

```excel
=IF(INT(created_at)=INT(closed_at),1,0)
```

---

### Step 3: Same Hour Check

```excel
=IF(AND(INT(created_at)=INT(closed_at), HOUR(created_at)=HOUR(closed_at)),1,0)
```

---

### Step 4: Pivot Table

* Rows → `outlet_id`
* Values → SUM of flags

---

## ✔ Key Concepts:

* Lookup → XLOOKUP
* Date handling → INT()
* Time handling → HOUR()
* Aggregation → Pivot Tables

---

# 🐍 Python Proficiency

## ✔ Problem 1: Minutes to Human Readable

### Approach:

* Used division and modulus to convert minutes

### Code:

```python
def convert_minutes(minutes):
    hours = minutes // 60
    remaining = minutes % 60

    if hours > 0 and remaining > 0:
        return f"{hours} hr{'s' if hours > 1 else ''} {remaining} minutes"
    elif hours > 0:
        return f"{hours} hr{'s' if hours > 1 else ''}"
    else:
        return f"{remaining} minutes"
```

---

## ✔ Problem 2: Remove Duplicates from String

### Approach:

* Used loop to maintain order
* Checked duplicates before adding

### Code:

```python
def remove_duplicates(s):
    result = ""

    for char in s:
        if char not in result:
            result += char

    return result
```

---

## ✔ Key Concepts:

* Loops and conditions
* String manipulation
* Basic optimization using `set()`

---

# 🚀 Final Note

This assignment demonstrates:

* Strong SQL querying and data analysis skills
* Practical spreadsheet handling with real-world logic
* Clean and readable Python coding

---
