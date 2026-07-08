# TC006 — Checkout flow completo (happy path)

**Precondición:** Hay al menos 1 producto en el carrito.
**Pasos:**
1. Ir a "Cart"
2. Click en "Place Order"
3. Llenar el formulario del modal: Name, Country, City, Credit Card, Month, Year
4. Click en "Purchase"

**Resultado esperado:** Aparece un modal de confirmación con mensaje de agradecimiento, ID de la orden, monto y fecha. Al cerrarlo, el carrito queda vacío.
**Resultado actual:** _(pendiente de ejecutar y llenar)_
**Estado:** _(Pass/Fail — pendiente)_
**Severidad:** N/A (solo aplica a bugs)

**Nota de diseño (State Transition):** cierre del flujo carrito vacío → con producto → checkout → confirmación, iniciado en TC004.
