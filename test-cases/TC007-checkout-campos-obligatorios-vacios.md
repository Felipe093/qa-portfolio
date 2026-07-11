# TC007 — Checkout con campos obligatorios vacíos

**Precondición:** Hay al menos 1 producto en el carrito.
**Pasos:**
1. Ir a "Cart" → "Place Order"
2. Dejar todos los campos del modal vacíos (Name, Country, City, Credit Card, Month, Year)
3. Click en "Purchase"

**Resultado esperado:** El sistema no debería procesar la compra sin datos mínimos (al menos Name y Credit Card), y debería mostrar alguna validación.
**Resultado actual:** El sistema mostró el alert "Please fill out Name and Creditcard." y bloqueó la compra. Evidencia: `FELIPEWEB/assets/qa_assets/demoblaze/purchase_blank_spaces.webp`. Nota: solo confirma validación de Name/Credit Card — no se aisló si Country/City/Month/Year vacíos también bloquean.
**Estado:** Pass
**Severidad:** N/A (solo aplica a bugs)

**Nota de diseño (Boundary Value Analysis):** caso límite del formulario de checkout — el valor "mínimo" posible de input, complementa el happy path de TC006.
