# BUG002 — [Checkout] "Purchase" acepta el formulario sin campos obligatorios llenos

**❌ NO REPRODUCIDO (2026-07-10) — hipótesis original descartada, ver hallazgo relacionado.**

**Ambiente:** Chrome (última versión), Windows 11, demoblaze.com
**Pasos para reproducir:**
1. Agregar 1 producto al carrito
2. "Cart" → "Place Order"
3. Dejar todos los campos vacíos (Name, Country, City, Credit Card, Month, Year)
4. Click en "Purchase"

**Resultado actual:** El sistema SÍ valida — muestra un alert "Please fill out Name and Creditcard." y bloquea la compra. No se probó de forma aislada si Country/City/Month/Year vacíos (con Name y Credit Card llenos) también bloquean, o si solo se chequean esos dos campos.
**Resultado esperado:** El sistema debería bloquear la compra y pedir al menos Name y Credit Card antes de procesar. (cumplido)
**Severidad:** N/A — no reproducido
**Prioridad:** N/A
**Evidencia:** `FELIPEWEB/assets/qa_assets/demoblaze/purchase_blank_spaces.webp`

**Nota:** el hallazgo real y más severo de esta ronda no fue "campos vacíos" sino "carrito vacío" — ver [[BUG007]] (`BUG007-checkout-permite-compra-carrito-vacio.md`).
