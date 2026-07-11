# TC005 — Eliminar producto del carrito

**Precondición:** Hay al menos 1 producto agregado al carrito (ver TC004).
**Pasos:**
1. Ir a "Cart"
2. Localizar el producto agregado en la tabla
3. Click en "Delete" en la fila del producto

**Resultado esperado:** El producto desaparece de la tabla del carrito sin recargar toda la página, y el total se actualiza a $0 (o resta el precio del producto eliminado si había más de uno).
**Resultado actual:** El producto desaparece de la tabla del carrito sin recargar la página. No hay ninguna notificación/alert al eliminar (a diferencia de "Add to cart" que sí muestra "Product added.") — el producto simplemente desaparece.
**Estado:** Pass
**Severidad:** N/A (solo aplica a bugs)
