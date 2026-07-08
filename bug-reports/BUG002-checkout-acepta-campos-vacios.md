# BUG002 — [Checkout] "Purchase" acepta el formulario sin campos obligatorios llenos

**⚠️ CANDIDATO — pendiente de que Felipe lo verifique en vivo antes de darlo por confirmado.**

**Ambiente:** Chrome (última versión), Windows 11, demoblaze.com
**Pasos para reproducir:**
1. Agregar 1 producto al carrito
2. "Cart" → "Place Order"
3. Dejar todos los campos vacíos (Name, Country, City, Credit Card, Month, Year)
4. Click en "Purchase"

**Resultado actual:** _(a confirmar — la hipótesis es que el sistema procesa la "compra" y muestra el modal de confirmación igual, sin validar campos obligatorios)_
**Resultado esperado:** El sistema debería bloquear la compra y pedir al menos Name y Credit Card antes de procesar.
**Severidad:** _(a definir — si confirma, probablemente High: falta de validación básica en un flujo crítico)_
**Prioridad:** _(a definir)_
**Evidencia:** _(agregar screenshot del modal de confirmación con campos vacíos, si aplica)_

**Nota:** este es el caso ligado a TC007 en `test-cases/` — si TC007 falla, este bug se confirma directamente con la misma evidencia.
