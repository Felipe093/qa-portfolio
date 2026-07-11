# TC003 — Login with empty fields

**Precondition:** None (no prior user required).
**Steps:**
1. Go to demoblaze.com
2. Click "Log in"
3. Leave username and password empty
4. Click "Log in"

**Expected result:** The system does not process the login and shows a validation indicating the fields are required (or at least doesn't allow continuing without data).
**Actual result:** The system showed the alert "Please fill out Username and Password." and did not process the login. Evidence: `FELIPEWEB/assets/qa_assets/demoblaze/blank_user_password.webp`
**Status:** Pass
**Severity:** N/A (only applies to bugs)

**Design note (Boundary Value Analysis):** edge case of the empty field — the "minimum" possible input value. Complements TC001 (valid input) and TC002 (invalid but present input).
