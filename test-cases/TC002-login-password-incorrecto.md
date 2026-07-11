# TC002 — Login with incorrect password

**Precondition:** A user is registered with a known username.
**Steps:**
1. Go to demoblaze.com
2. Click "Log in"
3. Enter the valid username and an incorrect password
4. Click "Log in"

**Expected result:** The system rejects the login and shows a clear error message (e.g. "Wrong password" or similar). The user is NOT authenticated and the top menu still shows "Log in"/"Sign up".
**Actual result:** The system showed the alert "Wrong password." and did not authenticate the user. Evidence: `FELIPEWEB/assets/qa_assets/demoblaze/wrong_password.webp`
**Status:** Pass
**Severity:** N/A (only applies to bugs)

**Design note (Equivalence Partitioning):** this case covers the "invalid credentials — wrong password" group. It isn't repeated with "wrong username" since that falls in the same equivalence group (login rejected); that case is only documented if the system gives a *different* error message worth distinguishing.
