# BUG004 — [Carrito] Agregar el mismo producto dos veces crea filas duplicadas en vez de sumar cantidad

**✅ CONFIRMADO (2026-07-10) por Felipe en demoblaze.com.**

**Ambiente:** Chrome (última versión), Windows 11, demoblaze.com
**Pasos para reproducir:**
1. Entrar al detalle de un producto (ej. "Iphone 6 32gb")
2. Click en "Add to cart"
3. Volver al mismo producto y click en "Add to cart" otra vez
4. Ir a "Cart"

**Resultado actual:** Confirmado — el carrito muestra "Iphone 6 32gb" en dos filas separadas (790 c/u) y "Sony vaio i5" también en dos filas separadas (790 c/u), en vez de una sola fila con cantidad 2. El total sí suma correctamente (4040), solo la presentación no consolida.
**Resultado esperado:** A discutir si el comportamiento correcto es consolidar en una fila con cantidad, o si 2 filas separadas es aceptable para este tipo de tienda — documentado como observación real, no bloquea la compra.
**Severidad:** Low — es un tema de UX/presentación, no de funcionalidad rota (el total es correcto).
**Prioridad:** Low
**Evidencia:** `FELIPEWEB/assets/qa_assets/demoblaze/add_many_products.webp`
