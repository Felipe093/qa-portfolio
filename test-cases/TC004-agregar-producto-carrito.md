# TC004 — Agregar producto al carrito

**Precondición:** Ninguna (agregar al carrito no requiere login en DemoBlaze).
**Pasos:**
1. Ir a demoblaze.com
2. Click en cualquier producto del catálogo (ej. una laptop)
3. En la página de detalle, click en "Add to cart"
4. Aceptar el alert de confirmación del navegador
5. Ir a "Cart" (menú superior)

**Resultado esperado:** El producto agregado aparece listado en la página del carrito, con nombre y precio correctos.
**Resultado actual:** El sistema mostró el alert "Product added." y el producto (Samsung galaxy s6, $360) apareció correctamente en el carrito. Evidencia: `FELIPEWEB/assets/qa_assets/demoblaze/add_product.webp`
**Estado:** Pass
**Severidad:** N/A (solo aplica a bugs)

**Nota de diseño (State Transition):** primer paso del flujo carrito vacío → con producto → checkout, que se completa en TC010.
