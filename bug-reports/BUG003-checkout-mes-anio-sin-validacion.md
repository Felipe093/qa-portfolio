# BUG003 — [Checkout] Campos "Month"/"Year" aceptan texto no numérico

**⚠️ CANDIDATO — pendiente de que Felipe lo verifique en vivo antes de darlo por confirmado.**

**Ambiente:** Chrome (última versión), Windows 11, demoblaze.com
**Pasos para reproducir:**
1. Agregar 1 producto al carrito
2. "Cart" → "Place Order"
3. Llenar Name, Country, City, Credit Card normalmente
4. En "Month" escribir texto no numérico (ej. "abc") y en "Year" un valor absurdo (ej. "1")
5. Click en "Purchase"

**Resultado actual:** _(a confirmar — la hipótesis es que el sistema acepta el texto sin validar formato/rango)_
**Resultado esperado:** "Month" debería aceptar solo 1-12, "Year" solo años válidos/futuros; el sistema debería rechazar valores fuera de rango o no numéricos.
**Severidad:** _(a definir — probablemente Low/Medium, ya que es un mock de pago sin transacción real)_
**Prioridad:** _(a definir)_
**Evidencia:** _(agregar screenshot al confirmar)_
