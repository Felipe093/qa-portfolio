# TC007 — Checkout con campos obligatorios vacíos

**Precondición:** Hay al menos 1 producto en el carrito.
**Pasos:**
1. Ir a "Cart" → "Place Order"
2. Dejar todos los campos del modal vacíos (Name, Country, City, Credit Card, Month, Year)
3. Click en "Purchase"

**Resultado esperado:** El sistema no debería procesar la compra sin datos mínimos (al menos Name y Credit Card), y debería mostrar alguna validación.
**Resultado actual:** _(pendiente de ejecutar y llenar)_
**Estado:** _(Pass/Fail — pendiente)_
**Severidad:** N/A (solo aplica a bugs)

**Nota de diseño (Boundary Value Analysis):** caso límite del formulario de checkout — el valor "mínimo" posible de input, complementa el happy path de TC006.
