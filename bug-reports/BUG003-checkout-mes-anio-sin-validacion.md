# BUG003 — [Checkout] Credit Card, Month y Year aceptan texto no numérico

**✅ CONFIRMADO (2026-07-10) por Felipe en demoblaze.com.**

**Ambiente:** Chrome (última versión), Windows 11, demoblaze.com
**Pasos para reproducir:**
1. Agregar 1 producto al carrito
2. "Cart" → "Place Order"
3. En "Credit card" escribir texto ("asdasda"), en "Month" texto ("adasda") y en "Year" texto ("asdasd")
4. Click en "Purchase"

**Resultado actual:** El sistema acepta el texto sin validar formato en los tres campos y procesa la compra igual, mostrando el modal de confirmación con "Card Number: asdasd" (Id de orden 7883723 generado con datos no numéricos en campos que deberían ser numéricos).
**Resultado esperado:** "Credit card" debería aceptar solo dígitos, "Month" solo 1-12, "Year" solo años válidos; el sistema debería rechazar valores no numéricos antes de procesar la orden.
**Severidad:** Medium — no hay transacción real (mock de pago), pero es una falla de validación de datos en un flujo crítico de negocio.
**Prioridad:** Medium
**Evidencia:** `FELIPEWEB/assets/qa_assets/demoblaze/error_letters_in_credit_card.webp`
