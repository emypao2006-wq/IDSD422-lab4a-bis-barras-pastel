# practica_barras_pastel.R — Práctica guiada 4a-bis (R)
# Completa los pasos marcados con TODO. Ejecuta desde la raíz del repositorio:
#   Rscript scripts/practica_barras_pastel.R
#
# Requiere: ggplot2, dplyr, scales.
#
# Reglas del buen gráfico que debes aplicar:
#   - título que diga qué se muestra
#   - ejes con unidades ("Días registrados", "Ventas (USD)")
#   - escala desde cero en las barras
#   - barras ordenadas por magnitud y horizontales para etiquetas largas
#   - pastel solo con 2–4 categorías y mensaje de proporción
#   - gráficos guardados como archivo en figuras/

library(ggplot2)
library(dplyr)
library(scales)

AZUL <- "#205080"; ORO <- "#8a6d1f"
dir.create("figuras", showWarnings = FALSE)


guardar <- function(p, nombre, width = 7, height = 4) {
  ggsave(file.path("figuras", paste0(nombre, ".png")),
         p, width = width, height = height, dpi = 150, bg = "white")
}


# ---------------------------------------------------------------------------
# TODO 1: carga data/ventas_diarias.csv en `ventas`
#         Pista: read.csv("data/ventas_diarias.csv")
# ---------------------------------------------------------------------------
ventas <- read.csv("data/ventas_diarias.csv")

# Visualización de los primeros registros
cat("\n Primeros registros\n")
print(head(ventas))

# Dimensiones de los datos
cat("\n Dimensiones de los datos\n")
print(dim(ventas))

# Estructura y tipos de datos
cat("\n Tipos de datos\n")
str(ventas)

# Verificación del número de registros y sucursales
cat("\nTotal de registros:", nrow(ventas))
cat("\nNúmero de sucursales:", n_distinct(ventas$sucursal))
cat("\nNúmero de regiones:", n_distinct(ventas$region))

# Verificación de los días por sucursal
dias_verificacion <- ventas |>
  group_by(sucursal) |>
  summarise(dias = n_distinct(fecha))

cat("\n\n Días por sucursal\n")
print(dias_verificacion)

# Comprobación de los registros
stopifnot(nrow(ventas) == 280)
stopifnot(n_distinct(ventas$sucursal) == 5)
stopifnot(all(dias_verificacion$dias == 56))

cat("\nVerificación de datos correcta.\n")
# ---------------------------------------------------------------------------
# TODO 2: tablas de frecuencia (absoluta y relativa) por región y sucursal
#         Pista: count(region) |> mutate(prop = n / sum(n))
#         Verifica que las absolutas suman 280 y las relativas 1.0.
# ---------------------------------------------------------------------------

# Frecuencias absolutas y relativas por región
dias_region <- ventas |>
  count(region) |>
  mutate(prop = n / sum(n))

# Frecuencias absolutas y relativas por sucursal
dias_suc <- ventas |>
  count(sucursal) |>
  mutate(prop = n / sum(n))

cat("\n Días por región \n")
print(dias_region)

cat("\n Días por sucursal \n")
print(dias_suc)

# Verificación de las frecuencias
cat("\n Verificación de frecuencias \n")

cat("Total absoluto por región:", sum(dias_region$n), "\n")
cat("Total relativo por región:", sum(dias_region$prop), "\n")

cat("Total absoluto por sucursal:", sum(dias_suc$n), "\n")
cat("Total relativo por sucursal:", sum(dias_suc$prop), "\n")

stopifnot(sum(dias_region$n) == 280)
stopifnot(sum(dias_suc$n) == 280)
stopifnot(abs(sum(dias_region$prop) - 1) < 0.000001)
stopifnot(abs(sum(dias_suc$prop) - 1) < 0.000001)

cat("\nFrecuencias verificadas correctamente.\n")

# ---------------------------------------------------------------------------
# TODO 3: barras de días por región
#         - geom_col() con reorder(region, -n)
#         - labs(title, x = "Región", y = "Días registrados")
#         - escala desde cero: scale_y_continuous(limits = c(0, 200))
#         - guardar con guardar(p, "barras_dias_region")
# ---------------------------------------------------------------------------
# Barras de días por región
p <- ggplot(dias_region, aes(x = reorder(region, -n), y = n, fill = region)) +
  geom_col(color = "white") +
  labs(title = "Días de venta por región",
       x = "Región",
       y = "Días registrados") +
  scale_y_continuous(limits = c(0, 200), expand = c(0, 0)) +
  scale_fill_manual(values = c(Sierra = AZUL, Costa = ORO)) +
  geom_text(aes(label = n), vjust = -0.5) +
  theme_minimal() +
  theme(legend.position = "none")

# Guardo el gráfico
ggsave("figuras/R_barras_dias_region.png",
       plot = p, width = 6, height = 3.8,
       dpi = 150, bg = "white")
# ---------------------------------------------------------------------------
# TODO 4: barras de días por sucursal
#         - horizontales: aes(x = n, y = reorder(sucursal, n)) + geom_col()
#         - x = "Días registrados", y = NULL
#         - scale_x_continuous(limits = c(0, 60))
#         - guardar "barras_dias_sucursal"
# ---------------------------------------------------------------------------
# Barras por sucursal, horizontales porque los nombres son largos
p <- ggplot(dias_suc, aes(x = n, y = reorder(sucursal, n))) +
  geom_col(fill = "#2A9D8F", color = "white") +
  labs(title = "Días de venta por sucursal",
       x = "Días registrados",
       y = "Sucursal") +
  scale_x_continuous(limits = c(0, 65), expand = c(0, 0)) +
  geom_text(aes(label = n), hjust = -0.3) +
  theme_minimal()

# Guardo el gráfico
ggsave("figuras/R_barras_dias_sucursal.png",
       plot = p, width = 7, height = 4,
       dpi = 150, bg = "white")
# ---------------------------------------------------------------------------
# TODO 5: volumen por región y por sucursal
#         Pista: group_by(region) |> summarise(ventas = sum(ventas))
#                group_by(sucursal) |> summarise(ventas = sum(ventas))
#         Calcula también la venta media por día (volumen / días).
# ---------------------------------------------------------------------------

# Volumen de ventas por región
volumen_region <- ventas |>
  group_by(region) |>
  summarise(ventas = sum(ventas)) |>
  mutate(prop_volumen = ventas / sum(ventas))

# Volumen de ventas por sucursal
volumen_suc <- ventas |>
  group_by(sucursal) |>
  summarise(ventas = sum(ventas)) |>
  mutate(prop_volumen = ventas / sum(ventas))

cat("\n Volumen de ventas por región \n")
print(volumen_region)

cat("\n Volumen de ventas por sucursal \n")
print(volumen_suc)

# Tabla comparativa de días y volumen por región
tabla_comparativa <- dias_region |>
  left_join(volumen_region, by = "region") |>
  mutate(
    porcentaje_dias = prop * 100,
    porcentaje_volumen = prop_volumen * 100,
    media_dia = ventas / n
  ) |>
  select(region, n, porcentaje_dias, ventas,
         porcentaje_volumen, media_dia)

cat("\n Comparación de días y volumen \n")
print(as.data.frame(tabla_comparativa))

# Venta media por sucursal
tabla_volumen_suc <- dias_suc |>
  left_join(volumen_suc, by = "sucursal") |>
  mutate(media_dia = ventas / n)

cat("\n Venta media por sucursal \n")
print(as.data.frame(tabla_volumen_suc))

# Verificación del volumen de ventas
stopifnot(sum(volumen_region$ventas) == sum(ventas$ventas))
stopifnot(sum(volumen_suc$ventas) == sum(ventas$ventas))

cat("\nVolumen de ventas verificado correctamente.\n")

# ---------------------------------------------------------------------------
# TODO 6: barras de volumen
#         - por región: geom_col(), eje Y "Ventas (USD)",
#           escala desde cero y labels = label_comma().
#         - por sucursal: horizontales y ordenadas por magnitud,
#           eje X "Ventas (USD)".
#         - guardar "barras_volumen_region" y "barras_volumen_sucursal".
# ---------------------------------------------------------------------------

# Barras de volumen por región
p <- ggplot(volumen_region, aes(x = reorder(region, -ventas),
                               y = ventas, fill = region)) +
  geom_col(color = "white") +
  labs(title = "Volumen de ventas por región",
       x = "Región",
       y = "Ventas (USD)") +
  scale_y_continuous(limits = c(0, 300000),
                     labels = label_comma(),
                     expand = c(0, 0)) +
  scale_fill_manual(values = c(Sierra = "#2A9D8F",
                               Costa = "#E76F51")) +
  geom_text(aes(label = comma(ventas)), vjust = -0.5) +
  theme_minimal() +
  theme(legend.position = "none")

# Guardo el gráfico
ggsave("figuras/R_barras_volumen_region.png",
       plot = p, width = 6, height = 3.8,
       dpi = 150, bg = "white")


# Barras de volumen por sucursal
p <- ggplot(volumen_suc, aes(x = ventas,
                            y = reorder(sucursal, ventas))) +
  geom_col(fill = "#2A9D8F", color = "white") +
  labs(title = "Volumen de ventas por sucursal",
       x = "Ventas (USD)",
       y = "Sucursal") +
  scale_x_continuous(
    limits = c(0, max(volumen_suc$ventas) * 1.25),
    labels = label_comma(),
    expand = c(0, 0)) +
  geom_text(aes(label = comma(ventas)), hjust = -0.2) +
  theme_minimal()

# Guardo el gráfico
ggsave("figuras/R_barras_volumen_sucursal.png",
       plot = p, width = 8, height = 4.5,
       dpi = 150, bg = "white")

# ---------------------------------------------------------------------------
# TODO 7: pastel de región (2 categorías)
#         - geom_col(width = 1) + coord_polar("y") + theme_void()
#         - etiquetas con percent(prop, accuracy = 0.1) y geom_text()
#         - guardar "pastel_dias_region"
#         - En el informe: ¿aporta algo frente a las barras?
# ---------------------------------------------------------------------------

# Proporción de días por región
dias_region_pie <- dias_region |>
  mutate(prop = n / sum(n))

# Pastel de días por región
p <- ggplot(dias_region_pie, aes(x = "", y = n, fill = region)) +
  geom_col(width = 1, color = "white") +
  coord_polar("y", start = 0) +
  labs(title = "Proporción de días por región",
       fill = "Región") +
  scale_fill_manual(values = c(Sierra = "#2A9D8F",
                               Costa = "#E76F51")) +
  geom_text(aes(label = percent(prop, accuracy = 0.1)),
            position = position_stack(vjust = 0.5),
            color = "white", size = 5) +
  theme_void() +
  theme(plot.title = element_text(hjust = 0.5))

# Guardo el gráfico
ggsave("figuras/R_pastel_dias_region.png",
       plot = p, width = 6, height = 4.5,
       dpi = 150, bg = "white")

# ---------------------------------------------------------------------------
# TODO 8: pastel de sucursal (5 categorías)
#         - mismo esquema, con la participación por volumen
#         - guardar "pastel_volumen_sucursal"
#         - En el informe: ¿se distingue la porción mayor de la segunda?
# ---------------------------------------------------------------------------
# Proporción del volumen de ventas por sucursal
volumen_suc_pie <- volumen_suc |>
  mutate(prop = ventas / sum(ventas))

# Pastel del volumen de ventas por sucursal
p <- ggplot(volumen_suc_pie, aes(x = "", y = ventas, fill = sucursal)) +
  geom_col(width = 1, color = "white") +
  coord_polar("y", start = 0) +
  labs(title = "Participación en el volumen de ventas por sucursal",
       fill = "Sucursal") +
  scale_fill_manual(values = c(
    "Cuenca" = "#264653",
    "Guayaquil Centro" = "#E76F51",
    "Guayaquil Norte" = "#E9C46A",
    "Quito Norte" = "#2A9D8F",
    "Quito Sur" = "#9B5DE5"
  )) +
  geom_text(aes(label = percent(prop, accuracy = 0.1)),
            position = position_stack(vjust = 0.5),
            color = "black", size = 4) +
  theme_void() +
  theme(plot.title = element_text(hjust = 0.5),
        legend.position = "right")

# Guardo el gráfico
ggsave("figuras/R_pastel_volumen_sucursal.png",
       plot = p, width = 8, height = 5,
       dpi = 150, bg = "white")
# ---------------------------------------------------------------------------
# TODO 9: imprime las tablas de referencia y confirma los 6 gráficos
#         Pista: print(...) y cat("Listo: revisa los gráficos en figuras/\n")
# ---------------------------------------------------------------------------

# Tabla final de frecuencia por región
cat("\n Tabla final de frecuencia por región\n")
print(dias_region)

# Tabla final de frecuencia por sucursal
cat("\n Tabla final de frecuencia por sucursal \n")
print(dias_suc)

# Tabla comparativa de días y volumen por región
cat("\n Tabla comparativa por región \n")
print(as.data.frame(tabla_comparativa))

# Tabla de volumen de ventas por sucursal
cat("\n Tabla de volumen por sucursal \n")
print(as.data.frame(tabla_volumen_suc))

# Verificación de los seis gráficos generados en R
graficos <- c(
  "R_barras_dias_region.png",
  "R_barras_dias_sucursal.png",
  "R_barras_volumen_region.png",
  "R_barras_volumen_sucursal.png",
  "R_pastel_dias_region.png",
  "R_pastel_volumen_sucursal.png"
)

cat("\n Verificación de gráficos \n")

for (grafico in graficos) {
  if (file.exists(file.path("figuras", grafico))) {
    cat(grafico, "- Generado correctamente\n")
  } else {
    cat(grafico, "- No encontrado\n")
  }
}

# Comprobación de la existencia de los seis gráficos
stopifnot(all(file.exists(file.path("figuras", graficos))))

cat("\nTotal de gráficos verificados:", length(graficos), "\n")

cat("Listo: revisa los gráficos en figuras/\n")