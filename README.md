# Horas de práctica con R y puntaje en estadística

Práctica calificada · Sistematización y Métodos Estadísticos · UPSJB · 2026-II

**Autor:** `<APELLIDOS Y NOMBRES>` (@usuario) · Trabajo individual

## 1. Propósito

Explorar si las horas semanales de práctica con R se asocian con el puntaje obtenido en una evaluación de estadística (escala 0–20), mediante una correlación de Pearson, de forma reproducible desde un clon nuevo del repositorio.

## 2. Procedencia de los datos

Los datos son **simulados** (11 estudiantes ficticios, entregados en la consigna de la práctica). No corresponden a personas reales. El archivo original se conserva sin modificar en `datos/practica.csv`.

| Variable | Descripción |
|---|---|
| `id` | Identificador único del registro (E01–E11) |
| `horas` | Horas semanales de práctica con R (≥ 0) |
| `puntaje` | Puntaje de la evaluación (0–20) |

## 3. Estructura del proyecto

```
practica-r/
├── practica-r.Rproj    # proyecto de RStudio
├── analisis.R          # script del análisis
├── datos/
│   └── practica.csv    # datos originales (no se modifican)
├── resultados/         # se regenera al ejecutar el script (ignorada por Git)
│   ├── resumen.csv
│   ├── dispersion.png
│   ├── correlacion.txt
│   └── sesion.txt
├── README.md
└── .gitignore
```

## 4. Manejo de datos faltantes

El registro **E11** tiene `puntaje = NA`. Como la correlación requiere pares completos, se excluye (análisis de casos completos / *listwise*). Se reciben **11** registros y se analizan **10**. No se imputó ningún valor.

## 5. Requisitos

- R (≥ 4.0) y RStudio. Solo se usa R base (sin paquetes adicionales).
- Git instalado y accesible desde RStudio (`git --version`).

## 6. Pasos para reproducir

1. Clonar el repositorio: `File > New Project > Version Control > Git`.
2. Abrir `practica-r.Rproj` (el directorio de trabajo debe ser la raíz del proyecto).
3. Reiniciar la sesión de R (`Session > Restart R`) para partir limpio.
4. En la consola: `source("analisis.R")`.
5. Comprobar que existen los cuatro archivos en `resultados/`.

## 7. Resultados e interpretación estadística

> Valores a confirmar con la ejecución real en R (ver sección 9).

| Variable | n | Media | DE muestral |
|---|---|---|---|
| horas | 10 | 5,50 | 3,03 |
| puntaje | 10 | 15,30 | 2,75 |

Correlación de Pearson bilateral (α = 0,05): **n = 10, r = 0,941, t = 7,83 (gl = 8), p ≈ 5,08 × 10⁻⁵, IC 95 % [0,762; 0,986]**.

- **Forma:** el diagrama de dispersión muestra una relación aproximadamente lineal y creciente, sin valores atípicos evidentes.
- **Dirección:** positiva; a más horas de práctica, tienden a observarse puntajes más altos.
- **Magnitud:** muy fuerte (r ≈ 0,94; r² ≈ 0,88). El IC es amplio (0,76–0,99) por el tamaño de muestra pequeño.
- **Decisión:** p < 0,05, se rechaza H₀ (ρ = 0).
- **Alcance:** n = 10 datos simulados, diseño observacional y transversal. Muestra **asociación, no causalidad**; no se controlan variables como el nivel previo o la motivación, y no se puede generalizar a otras poblaciones.

## 8. Respuestas individuales

### Autor: `Renzo Rojas`

1. Para reproducir el análisis se necesitan los datos, el script, la versión de R (4.6.2), las rutas relativas y el commit exacto. Con datos nuevos se debe mantener el formato de columnas, verificar los rangos, ejecutar de nuevo y reinterpretar.

2. Un commit es un registro local de cambios. Un pull request propone integrar una rama en main y permite revisarla antes. Por ejemplo, la revisión puede detectar una ruta absoluta que impediría ejecutar el script en otro equipo.

## 9. Verificación

| Dato | Registro |
|---|---|
| Activación de Git verificada por / cómo | Renzo Rojas: Tools > Global Options > Git/SVN y `git --version` |
| Versión de Git | 2.43.0 |
| Rama activa | main |
| Evidencia (captura) | `evidencia/clon.jpg` |

Reproducción desde clon nuevo:

- Commit ejecutado: `d15b60b`
- Commit final entregado: último commit de `main`
- n obtenido: `10` · r obtenido: `0.941`
## 10. Colaboración

- Pull request 1 (rama `analisis`): https://github.com/Renhzo/practica-rr/pull/1
- Pull request 2 (rama `documentacion`): https://github.com/Renhzo/practica-rr/pull/2
- Trabajo individual: las dos ramas y los dos pull requests los realizó el mismo autor. Cada pull request fue revisado por el propio autor antes del merge y se dejó un comentario en cada uno.
- Observaciones de revisión y cómo se atendieron: la revisión no generó cambios en el código ni en la documentación.
