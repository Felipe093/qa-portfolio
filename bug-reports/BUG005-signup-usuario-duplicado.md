# BUG005 — [Sign up] Registro con username ya existente — mensaje de error poco claro

**❌ NO REPRODUCIDO (2026-07-10)** — el sistema sí avisa claramente que el usuario ya existe/está registrado al intentar hacer signup con un username duplicado.

**Ambiente:** Chrome (última versión), Windows 11, demoblaze.com
**Pasos para reproducir:**
1. Click en "Sign up"
2. Ingresar un username que ya se usó antes (ej. el mismo de TC001) + cualquier password
3. Click en "Sign up" dentro del modal

**Resultado actual:** El sistema muestra un aviso indicando que el usuario ya está registrado. La hipótesis original (mensaje poco claro) no se confirmó.
**Resultado esperado:** El sistema debería avisar que el usuario ya existe. (cumplido)
**Severidad:** N/A — no reproducido
**Prioridad:** N/A
