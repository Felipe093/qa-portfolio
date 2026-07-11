# BUG006 — [Checkout] Name, Country y City aceptan valores numéricos

**✅ CONFIRMADO (2026-07-10) por Felipe en demoblaze.com.**

**Ambiente:** Chrome (última versión), Windows 11, demoblaze.com
**Pasos para reproducir:**
1. Agregar 1 producto al carrito
2. "Cart" → "Place Order"
3. En "Name" escribir solo números (ej. "4545456")
4. Click en "Purchase"

**Resultado actual:** El sistema acepta números en el campo "Name" (y no hay ninguna restricción visible tampoco en "Country"/"City") y procesa la compra sin error, generando una orden con un nombre que no es un nombre real.
**Resultado esperado:** "Name", "Country" y "City" deberían rechazar valores puramente numéricos o al menos advertir que el formato es inválido.
**Severidad:** Low/Medium — no rompe la compra, pero permite datos de orden inconsistentes (mismo patrón raíz que [[BUG003]]: ningún campo del formulario de checkout valida tipo de dato).
**Prioridad:** Medium
**Evidencia:** `FELIPEWEB/assets/qa_assets/demoblaze/error_letters_in_credit_card.webp` (mismo screenshot muestra "Name: 4545456")
