# BUG004 — [Carrito] Agregar el mismo producto dos veces crea filas duplicadas en vez de sumar cantidad

**⚠️ CANDIDATO — pendiente de que Felipe lo verifique en vivo antes de darlo por confirmado.**

**Ambiente:** Chrome (última versión), Windows 11, demoblaze.com
**Pasos para reproducir:**
1. Entrar al detalle de un producto (ej. una laptop específica)
2. Click en "Add to cart"
3. Volver al mismo producto y click en "Add to cart" otra vez
4. Ir a "Cart"

**Resultado actual:** _(a confirmar — la hipótesis es que aparecen 2 filas idénticas del mismo producto en vez de una fila con cantidad 2)_
**Resultado esperado:** Depende de la decisión de producto esperada — a discutir si el comportamiento correcto es consolidar en una fila con cantidad, o si 2 filas separadas es aceptable para este tipo de tienda. Documentar como observación aunque no sea un "bug" estricto si no hay requerimiento claro.
**Severidad:** _(a definir — probablemente Low, es más un tema de UX que de funcionalidad rota)_
**Prioridad:** _(a definir)_
**Evidencia:** _(agregar screenshot del carrito con las 2 filas, si aplica)_
