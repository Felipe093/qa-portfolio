# BUG005 — [Sign up] Registro con username ya existente — mensaje de error poco claro

**⚠️ CANDIDATO — pendiente de que Felipe lo verifique en vivo antes de darlo por confirmado.**

**Ambiente:** Chrome (última versión), Windows 11, demoblaze.com
**Pasos para reproducir:**
1. Click en "Sign up"
2. Ingresar un username que ya se usó antes (ej. el mismo de TC001) + cualquier password
3. Click en "Sign up" dentro del modal

**Resultado actual:** _(a confirmar — la hipótesis es que el mensaje de error es un alert genérico tipo "This user already exist" sin indicar qué campo corregir de forma visual, solo texto plano de alert del navegador)_
**Resultado esperado:** El sistema debería mostrar el error de forma más integrada a la UI (no un alert nativo del navegador) y sugerir claramente iniciar sesión en vez de registrarse de nuevo.
**Severidad:** _(a definir — probablemente Low, es un tema de UX de mensajería, no bloquea funcionalidad)_
**Prioridad:** _(a definir)_
**Evidencia:** _(agregar screenshot del alert, si aplica)_
