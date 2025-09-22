# DB Normalization Assignment


This repository contains the SQL script `answers.sql` which demonstrates transforming tables to 1NF and 2NF.


## Files
- `answers.sql` — Complete MySQL script that: creates sample tables, normalizes ProductDetail to 1NF, and normalizes OrderDetails into Orders + OrderItems for 2NF.


## How to run (MySQL Workbench)
1. Open MySQL Workbench.
2. Open `answers.sql`.
3. Execute the script (lightning button or Ctrl+Shift+Enter).


## How to run (mysql CLI)
```bash
# create or select a database first
mysql -u root -p
CREATE DATABASE IF NOT EXISTS db_normalization;
USE db_normalization;
.exit


# then run
mysql -u root -p db_normalization < answers.sql