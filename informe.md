
# Informe — Barras y pastel: reporte para gerencia (Práctica 4a-bis)

**Para:** Gerencia de RetailAndina S.A.  
**De:** Equipo de Business Intelligence  
**Estudiante:** Emily Paola Pacheco Jiménez  
**Asignatura:** Estadística y Programación para Ciencia de Datos I  
**Docente:** Christian Suárez  
**Fecha:** 10/12/2026  

## Resumen ejecutivo

En esta práctica analicé los días registrados y el volumen de ventas de RetailAndina S.A. mediante tablas de frecuencia y gráficos de barras y pastel, utilizando Python y R. Los resultados permitieron identificar que la Sierra tiene una mayor cantidad de registros y ventas totales, mientras que la Costa presenta una mayor venta media por día-sucursal. Esta información permite a gerencia evaluar el rendimiento comercial de las regiones considerando diferentes indicadores.

## 1. Tablas de frecuencia

### Por región

**Tabla 1. Frecuencias absolutas y relativas por región.**

| Región | Frecuencia absoluta | Frecuencia relativa |
|---|---:|---:|
| Sierra | 168 | 0,60 |
| Costa | 112 | 0,40 |
| **Total** | **280** | **1,00** |

### Por sucursal

**Tabla 2. Frecuencias absolutas y relativas por sucursal.**

| Sucursal | Frecuencia absoluta | Frecuencia relativa |
|---|---:|---:|
| Quito Norte | 56 | 0,20 |
| Quito Sur | 56 | 0,20 |
| Guayaquil Centro | 56 | 0,20 |
| Guayaquil Norte | 56 | 0,20 |
| Cuenca | 56 | 0,20 |
| **Total** | **280** | **1,00** |

Mediante Python y R se verificó que las frecuencias absolutas suman 280 y las relativas 1,00. La frecuencia de días mide la cantidad y proporción de registros correspondientes a cada categoría, pero no indica el volumen de ventas en dólares ni el rendimiento comercial de las sucursales.

## 2. Barras de días

![Barras de días por región](figuras/barras_dias_region.png)

*Figura 1. Distribución de los días de venta registrados por región.*

La Sierra presenta 168 registros, equivalentes al 60 %, mientras que la Costa presenta 112 registros, correspondientes al 40 %. Se utilizaron barras ordenadas por magnitud, un título descriptivo, ejes identificados y una escala desde cero para representar correctamente las frecuencias.

![Barras de días por sucursal](figuras/barras_dias_sucursal.png)

*Figura 2. Distribución de los días de venta registrados por sucursal.*

Las cinco sucursales cuentan con 56 días registrados cada una, equivalentes individualmente al 20 % del total. Se utilizaron barras horizontales para facilitar la lectura de los nombres de las sucursales, manteniendo una escala desde cero y las unidades correspondientes.

## 3. Días vs. volumen

**Tabla 3. Comparación de días registrados, volumen y venta media por región.**

| Región | Días | % días | Ventas (USD) | % volumen | Venta media por día (USD) |
|---|---:|---:|---:|---:|---:|
| Sierra | 168 | 60 % | 266.792 | 51,85 % | 1.588,05 |
| Costa | 112 | 40 % | 247.784 | 48,15 % | 2.212,36 |
| **Total** | **280** | **100 %** | **514.576** | **100 %** | **1.837,77** |

La Sierra presenta una mayor cantidad de días registrados debido a que cuenta con tres sucursales, mientras que la Costa cuenta con dos. Sin embargo, al utilizar los dólares como base y dividir las ventas entre los registros, la Costa presenta una mayor venta media por día-sucursal. Por lo tanto, una mayor frecuencia de registros no implica necesariamente un mayor rendimiento promedio.

## 4. Barras de volumen

![Barras de volumen por región](figuras/barras_volumen_region.png)

*Figura 3. Comparación del volumen total de ventas por región.*

La Sierra registra ventas por USD 266.792, mientras que la Costa alcanza USD 247.784. La diferencia es de USD 19.008. Las barras se ordenaron por magnitud y se utilizaron unidades monetarias, separadores de miles y una escala desde cero para facilitar la comparación.

![Barras de volumen por sucursal](figuras/barras_volumen_sucursal.png)

*Figura 4. Distribución del volumen total de ventas por sucursal.*

Guayaquil Centro presenta el mayor volumen de ventas, con USD 130.917, seguido de Guayaquil Norte, con USD 116.867. Cuenca registra el menor volumen, con USD 72.471. Las barras horizontales ordenadas por magnitud permiten identificar fácilmente las diferencias entre las sucursales.

## 5. Pasteles

### Pastel por región

![Pastel de días por región](figuras/pastel_dias_region.png)

*Figura 5. Proporción de días registrados por región.*

La Sierra representa el 60 % de los días registrados y la Costa el 40 %. El pastel facilita la visualización de la participación de cada región respecto al total; sin embargo, no aporta información nueva frente al gráfico de barras, porque ambos representan las mismas frecuencias.

### Pastel por sucursal

![Pastel de volumen por sucursal](figuras/pastel_volumen_sucursal.png)

*Figura 6. Participación de las sucursales en el volumen total de ventas.*

Guayaquil Centro representa el 25,44 % del volumen total, mientras que Guayaquil Norte representa el 22,71 %. La diferencia de 2,73 puntos porcentuales es difícil de distinguir visualmente en el pastel. Al existir cinco categoría   s, utilizaría barras horizontales ordenadas por magnitud para comparar sus valores con mayor facilidad.

## 6. Interpretación para gerencia

La Costa presenta una mayor venta media por día-sucursal, con USD 2.212,36, frente a los USD 1.588,05 de la Sierra. Aunque la Sierra tiene más registros y un mayor volumen total de ventas, esto no significa que sus sucursales vendan más en promedio. Recomendaría a gerencia analizar ambos indicadores e investigar las estrategias comerciales de las sucursales de la Costa para identificar posibles oportunidades de mejora.

## Implementación complementaria en R

La práctica también se desarrolló en R mediante las librerías ggplot2, dplyr y scales. Se construyeron las tablas de frecuencia, se calcularon los volúmenes y las ventas medias, y se generaron los seis gráficos solicitados. Las gráficas complementarias se encuentran en la carpeta `figuras/` y se identifican mediante el prefijo `R_`.

## Referencias

- Suárez, C. (2026). Práctica guiada 4a-bis: Barras y pastel, dos lecturas de la misma categoría. Escuela Politécnica Nacional.
- pandas development team. (s. f.). Documentación de pandas. https://pandas.pydata.org/docs/
- Wickham, H., et al. (s. f.). Documentación de ggplot2. https://ggplot2.tidyverse.org/

## Declaración del uso de inteligencia artificial

Durante el desarrollo de esta práctica utilicé ChatGPT como herramienta de apoyo para complementar el código en Python y R, corregir errores de ejecución, comprender las funciones utilizadas, realizar los commits y organizar la redacción de las interpretaciones estadísticas. Los resultados se verificaron mediante la ejecución de los programas en Visual Studio Code.

## Checklist antes de entregar

- [ ] Las tablas cierran en 280 y 1.0.
- [ ] Los títulos dicen qué se muestra.
- [ ] Los ejes tienen unidades.
- [ ] Las barras arrancan en cero.
- [ ] Las barras de sucursal están ordenadas y son horizontales.
- [ ] El pastel de región tiene una frase de evaluación.
- [ ] El pastel de sucursal tiene un diagnóstico.
- [ ] Cada gráfico tiene 2–3 líneas de interpretación con cifras.
- [ ] El código corre desde la raíz del repositorio.
- [ ] Los gráficos están guardados en `figuras/`.
