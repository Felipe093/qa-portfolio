# BUG007 — [Checkout] El sistema permite completar una compra con el carrito vacío (Total: 0 USD)

**✅ CONFIRMADO (2026-07-10) por Felipe en demoblaze.com.**

**Ambiente:** Chrome (última versión), Windows 11, demoblaze.com
**Pasos para reproducir:**
1. Sin agregar ningún producto al carrito, llegar al modal "Place Order" (o vaciar el carrito antes de hacer Place Order)
2. Llenar el formulario con cualquier dato
3. Click en "Purchase"

**Resultado actual:** El sistema procesa la orden igual y muestra el modal de confirmación "Thank you for your purchase!" con un ID de orden real generado, pero "Amount: 0 USD" — no hay validación de que el carrito tenga al menos un producto antes de permitir el checkout.
**Resultado esperado:** El sistema debería bloquear el acceso a "Place Order" (o al botón "Purchase") cuando el carrito está vacío, o al menos no generar un ID de orden válido con monto $0.
**Severidad:** High — es un fallo de lógica de negocio central: permite "comprar" sin comprar nada, lo cual en un sistema real generaría órdenes fantasma.
**Prioridad:** High
**Evidencia:** `FELIPEWEB/assets/qa_assets/demoblaze/error_purchase_with_0_articles_in_cart.webp`
