# TC006 — Checkout flow completo (happy path)

**Precondición:** Hay al menos 1 producto en el carrito.
**Pasos:**
1. Ir a "Cart"
2. Click en "Place Order"
3. Llenar el formulario del modal: Name, Country, City, Credit Card, Month, Year
4. Click en "Purchase"

**Resultado esperado:** Aparece un modal de confirmación con mensaje de agradecimiento, ID de la orden, monto y fecha. Al cerrarlo, el carrito queda vacío.
**Resultado actual:** El modal de confirmación apareció correctamente ("Thank you for your purchase!", Id 6721624, Amount 360 USD, Name/fecha correctos). Evidencia: `FELIPEWEB/assets/qa_assets/demoblaze/complete_purchase.webp`. Nota: el happy path en sí funciona — el problema de validación de datos se documenta aparte en [[BUG003]]/[[BUG006]].
**Estado:** Pass
**Severidad:** N/A (solo aplica a bugs)

**Nota de diseño (State Transition):** cierre del flujo carrito vacío → con producto → checkout → confirmación, iniciado en TC004.
