# TC003 — Login con campos vacíos

**Precondición:** Ninguna (no requiere usuario previo).
**Pasos:**
1. Ir a demoblaze.com
2. Click en "Log in"
3. Dejar username y password vacíos
4. Click en "Log in"

**Resultado esperado:** El sistema no procesa el login y muestra una validación indicando que los campos son obligatorios (o al menos no permite continuar sin datos).
**Resultado actual:** El sistema mostró el alert "Please fill out Username and Password." y no procesó el login. Evidencia: `FELIPEWEB/assets/qa_assets/demoblaze/blank_user_password.webp`
**Estado:** Pass
**Severidad:** N/A (solo aplica a bugs)

**Nota de diseño (Boundary Value Analysis):** caso límite del campo vacío — el valor "mínimo" posible de input. Complementa TC001 (input válido) y TC002 (input inválido pero presente).
