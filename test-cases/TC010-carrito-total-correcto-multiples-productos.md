# TC010 — Total del carrito correcto con múltiples productos

**Precondición:** Ninguna.
**Pasos:**
1. Agregar 2-3 productos distintos al carrito (con precios conocidos, ej. desde el catálogo)
2. Ir a "Cart"
3. Sumar manualmente los precios individuales mostrados en la tabla
4. Comparar contra el total mostrado al pie de la tabla

**Resultado esperado:** El total mostrado debe ser exactamente la suma de los precios individuales de cada producto en el carrito.
**Resultado actual:** Con 6 productos en el carrito (230+790+650+790+790+790), el total mostrado fue 4040 — suma correcta. Evidencia: `FELIPEWEB/assets/qa_assets/demoblaze/add_many_products.webp`. Nota: este mismo screenshot es la evidencia de [[BUG004]] (los 2 productos repetidos aparecen como filas separadas, no consolidadas).
**Estado:** Pass
**Severidad:** N/A (solo aplica a bugs)

**Nota de diseño (Boundary Value Analysis):** caso con "varios" productos (2-3), complementa TC004 que cubre el caso de 1 solo producto — cubre el grupo de equivalencia "carrito con múltiples ítems" donde errores de suma son más probables de aparecer.
