# Test Plan — DemoBlaze

**App bajo prueba:** [demoblaze.com](https://www.demoblaze.com/) — tienda online demo (Selenium/QA practice site, sin datos ni pagos reales)
**Tipo de testing:** Manual, funcional, black-box

## Scope — qué se cubre

- Login (credenciales válidas, inválidas, campos vacíos)
- Catálogo: navegación y búsqueda de productos
- Carrito: agregar, eliminar, verificar total
- Checkout: flujo completo de compra (happy path)

## Fuera de scope

- Pagos reales (la app no procesa pagos reales, es un mock)
- Performance / carga
- Compatibilidad cross-browser (se prueba solo en Chrome para esta ronda)
- Accesibilidad (auditoría separada, no cubierta en esta ronda)

## Técnicas de diseño aplicadas

- **Equivalence Partitioning:** credenciales válidas vs. inválidas como grupos, sin repetir variantes redundantes dentro del mismo grupo
- **Boundary Value Analysis:** cantidad de productos en carrito (0, 1, varios)
- **State Transition:** carrito vacío → con producto → checkout → confirmación

## Ambiente

Chrome (última versión estable), Windows 11, sin extensiones de bloqueo activas.
