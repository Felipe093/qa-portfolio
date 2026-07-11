# BUG001 — [Carrito] Total no se actualiza al eliminar un producto

**❌ NO REPRODUCIDO (2026-07-10)** — al ejecutar TC005, el producto desaparece de la tabla del carrito correctamente al eliminarlo (sin necesidad de recargar). No se reportó ningún problema con el total al hacerlo.

**Ambiente:** Chrome (última versión), Windows 11, demoblaze.com
**Pasos para reproducir:**
1. Agregar 2 productos al carrito
2. Ir a "Cart" — verificar que el total sea la suma de ambos
3. Click en "Delete" en uno de los productos
4. Observar el total SIN recargar la página manualmente

**Resultado actual:** _(a confirmar — la hipótesis es que el total no se recalcula automáticamente tras el delete, o tarda en reflejarse)_
**Resultado esperado:** El total debe actualizarse inmediatamente para reflejar solo los productos restantes.
**Severidad:** _(a definir tras confirmar — probablemente Medium: no bloquea la compra pero muestra info incorrecta)_
**Prioridad:** _(a definir)_
**Evidencia:** _(agregar screenshot antes/después al confirmar)_
