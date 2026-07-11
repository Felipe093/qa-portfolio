# BUG005 — [Sign up] Signing up with an existing username — unclear error message

**❌ NOT REPRODUCED (2026-07-10)** — the system clearly notifies that the user already exists/is registered when attempting signup with a duplicate username.

**Environment:** Chrome (latest version), Windows 11, demoblaze.com
**Steps to reproduce:**
1. Click "Sign up"
2. Enter a username already used before (e.g. the same one from TC001) + any password
3. Click "Sign up" inside the modal

**Actual result:** The system shows a notice indicating the user is already registered. The original hypothesis (unclear message) was not confirmed.
**Expected result:** The system should notify that the user already exists. (met)
**Severity:** N/A — not reproduced
**Priority:** N/A
