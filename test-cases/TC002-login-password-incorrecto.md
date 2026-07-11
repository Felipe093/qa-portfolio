# TC002 — Login con password incorrecto

**Precondición:** Existe un usuario registrado con username conocido.
**Pasos:**
1. Ir a demoblaze.com
2. Click en "Log in"
3. Ingresar el username válido y un password incorrecto
4. Click en "Log in"

**Resultado esperado:** El sistema rechaza el login y muestra un mensaje de error claro (ej. "Wrong password" o similar). El usuario NO queda autenticado y el menú superior sigue mostrando "Log in"/"Sign up".
**Resultado actual:** El sistema mostró el alert "Wrong password." y no autenticó al usuario. Evidencia: `FELIPEWEB/assets/qa_assets/demoblaze/wrong_password.webp`
**Estado:** Pass
**Severidad:** N/A (solo aplica a bugs)

**Nota de diseño (Equivalence Partitioning):** este caso cubre el grupo "credenciales inválidas — password incorrecto". No se repite con "username incorrecto" porque cae en el mismo grupo de equivalencia (login rechazado); ese caso se documenta solo si el sistema da un mensaje de error *diferente* que valga la pena distinguir.
