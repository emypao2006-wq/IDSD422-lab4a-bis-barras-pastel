# practica_barras_pastel.py — Práctica guiada 4a-bis (Python)
# Completa los pasos marcados con TODO. Ejecuta desde la raíz del repositorio:
#   python scripts/practica_barras_pastel.py
#
# Requiere: pandas, matplotlib.
#
# Reglas del buen gráfico que debes aplicar:
#   - título que diga qué se muestra
#   - ejes con unidades ("Días registrados", "Ventas (USD)")
#   - escala desde cero en las barras
#   - barras ordenadas por magnitud y horizontales para etiquetas largas
#   - pastel solo con 2–4 categorías y mensaje de proporción
#   - gráficos guardados como archivo en figuras/

from pathlib import Path

import matplotlib 

matplotlib.use("Agg")  # permite ejecutar sin pantalla

import matplotlib.pyplot as plt
import pandas as pd
from matplotlib.ticker import FuncFormatter

AZUL, ORO = "#205080", "#8a6d1f"
SALIDA = Path("figuras")
SALIDA.mkdir(exist_ok=True)


def guardar(fig, nombre):
    """Guarda la figura como PNG y libera la memoria."""
    fig.tight_layout()
    fig.savefig(SALIDA / f"{nombre}.png", dpi=150, bbox_inches="tight", facecolor="white")
    plt.close(fig)


def main():
    # ------------------------------------------------------------------
    # TODO 1: carga data/ventas_diarias.csv en `ventas`
    #         Pista: pd.read_csv("data/ventas_diarias.csv")
    # ------------------------------------------------------------------
    ventas=pd.read_csv("data/ventas_diarias.csv")

    print("Primeros registros")
    print(ventas.head())

    print("\n Dimensiones de los datos")
    print(ventas.shape)

    print("\n Tipos de datos")
    print(ventas.dtypes)

    print("\nTotal de registros:", len(ventas))
    print("Número de sucursales:", ventas["sucursal"].nunique())
    print("Número de regiones:", ventas["region"].nunique())

    print("\n--- Días por sucursal ---")
    print(ventas.groupby("sucursal")["fecha"].nunique())

    assert len(ventas) == 280
    assert ventas["sucursal"].nunique() == 5
    assert (ventas.groupby("sucursal")["fecha"].nunique() == 56).all()

    print("\nVerificación de datos correcta.")
    # ------------------------------------------------------------------
    # TODO 2: tablas de frecuencia (absoluta y relativa) por región y sucursal
    #         Pista: value_counts() y value_counts(normalize=True)
    #         Verifica que las absolutas suman 280 y las relativas 1.0.
    # ------------------------------------------------------------------

    #Frecuencias absolutas de región y sucursal
    dias_region=ventas["region"].value_counts()
    dias_suc=ventas["sucursal"].value_counts()

    prop_region = ventas["region"].value_counts(normalize=True)
    prop_suc = ventas["sucursal"].value_counts(normalize=True)

    tabla_region = pd.DataFrame({
        "Días": dias_region,
        "Proporción": prop_region
    })

    tabla_suc = pd.DataFrame({
        "Días": dias_suc,
        "Proporción": prop_suc
    })

    print("\n Días por región")
    print(tabla_region)

    print("\n Días por sucursal")
    print(tabla_suc)

    print("\n--- Verificación de frecuencias ---")

    print("Total absoluto por región:", dias_region.sum())
    print("Total relativo por región:", prop_region.sum())

    print("Total absoluto por sucursal:", dias_suc.sum())
    print("Total relativo por sucursal:", prop_suc.sum())

    assert dias_region.sum() == 280
    assert dias_suc.sum() == 280
    assert abs(prop_region.sum() - 1.0) < 0.000001
    assert abs(prop_suc.sum() - 1.0) < 0.000001

    print("Frecuencias verificadas correctamente.")

    
    # ------------------------------------------------------------------
    # TODO 3: barras de días por región
    #         - `plot(kind="bar")`
    #         - título, xlabel "Región", ylabel "Días registrados"
    #         - escala desde cero (set_ylim(0, 200))
    #         - guardar con guardar(fig, "barras_dias_region")
    # ------------------------------------------------------------------

    fig, ax = plt.subplots(figsize=(6, 3.8))
    dias_region.plot(kind="bar", color="#EB6ED0", edgecolor="black", ax=ax)
    ax.set_title("Dias de venta por region")
    ax.set_xlabel("Región")
    ax.set_ylabel("Días registrados")   
    ax.set_ylim(0, 200)
    ax.tick_params(axis="x", rotation=45)

    # Etiquetas con las frecuencias absolutas
    ax.bar_label(ax.containers[0], padding=3)

    # Guardar el gráfico
    guardar(fig, "barras_dias_region")
    
    # ------------------------------------------------------------------
    # TODO 4: barras de días por sucursal
    #         - horizontales: `plot(kind="barh")`
    #         - xlabel "Días registrados", xlim 0–60
    #         - guardar con guardar(fig, "barras_dias_sucursal")
    # ------------------------------------------------------------------

    #Barras por sucursal, horizontales porque los nombres son largos
    fig, ax = plt.subplots(figsize=(7, 4))
    dias_suc.plot(kind="barh", color="#205080", edgecolor="white" , ax=ax)
    ax.set_title("Dias de venta por Sucursal ")
    ax.set_xlabel("Dias Registrados")
    ax.set_ylabel("Sucursal")
    ax.set_xlim(0,60)

    # Etiquetas con los valores de cada barra
    ax.bar_label(ax.containers[0], padding=3)

    #Guardo el grafico
    fig.tight_layout()
    fig.savefig("figuras/barras_dias_sucursal.png", dpi=150, bbox_inches="tight", facecolor="white")
            
    #plt.close(fig)  # Cierra la figura para liberar memoria
            
    # ------------------------------------------------------------------
    # TODO 5: volumen por región y por sucursal
    #         Pista: ventas.groupby("region")["ventas"].sum()
    #                ventas.groupby("sucursal")["ventas"].sum()
    #         Calcula también la venta media por día (volumen / días).
    # ------------------------------------------------------------------

    # Volumen de ventas por región y sucursal
    volumen_region = ventas.groupby("region")["ventas"].sum()
    volumen_suc = ventas.groupby("sucursal")["ventas"].sum()

    # Proporción del volumen de ventas
    prop_volumen_region = volumen_region / volumen_region.sum()
    prop_volumen_suc = volumen_suc / volumen_suc.sum()

    # Venta media por día registrado
    media_region = volumen_region / dias_region
    media_suc = volumen_suc / dias_suc

    print("\n Volumen de ventas por región")
    print(volumen_region)

    print("\n Volumen de ventas por sucursal")
    print(volumen_suc)

    # Tabla comparativa de días y volumen
    tabla_comparativa = pd.DataFrame({
        "Días": dias_region,
        "% Días": prop_region * 100,
        "Ventas (USD)": volumen_region,
        "% Volumen": prop_volumen_region * 100,
        "Venta media por día": media_region
    })

    print("\n Comparación de días y volumen")
    print(tabla_comparativa.round(2).to_string())

    # Venta media por sucursal
    print("\n Venta media por sucursal")
    print(media_suc.round(2))

    # Verificación del volumen
    assert volumen_region.sum() == ventas["ventas"].sum()
    assert volumen_suc.sum() == ventas["ventas"].sum()

    print("\nVolumen de ventas verificado correctamente.")

    # TODO 6: barras de volumen
    #         - por región: barras verticales, eje Y "Ventas (USD)",
    #           escala desde cero y separador de miles.
    #         - por sucursal: barras horizontales y ordenadas por magnitud,
    #           eje X "Ventas (USD)".
    #         - guardar "barras_volumen_region" y "barras_volumen_sucursal".
    # ------------------------------------------------------------------
       # ------------------------------------------------------------------
    # TODO 6: barras de volumen
    #         - por región: barras verticales, eje Y "Ventas (USD)",
    #           escala desde cero y separador de miles.
    #         - por sucursal: barras horizontales y ordenadas por magnitud,
    #           eje X "Ventas (USD)".
    #         - guardar "barras_volumen_region" y "barras_volumen_sucursal".
    # ------------------------------------------------------------------

    # Barras de volumen por región
    fig, ax = plt.subplots(figsize=(6, 3.8))

    volumen_region.sort_values(ascending=False).plot(kind="bar", color=[AZUL, ORO], edgecolor="white",ax=ax)

    ax.set_title("Volumen de ventas por región")
    ax.set_xlabel("Región")
    ax.set_ylabel("Ventas (USD)")
    ax.set_ylim(0, 300000)
    ax.tick_params(axis="x", rotation=0)

    # Separador de miles
    ax.yaxis.set_major_formatter(
        FuncFormatter(lambda x, pos: f"{x:,.0f}")
    )

    # Etiquetas con el volumen de ventas
    ax.bar_label(ax.containers[0], fmt="{:,.0f}", padding=3)

    # Guardo el gráfico
    fig.tight_layout()
    fig.savefig("figuras/barras_volumen_region.png", dpi=150, bbox_inches="tight", facecolor="white")

    plt.close(fig)

    # Barras de volumen por sucursal
    fig, ax = plt.subplots(figsize=(8, 4.5))

    volumen_suc.sort_values().plot(kind="barh",color=AZUL,edgecolor="white",ax=ax)

    ax.set_title("Volumen de ventas por sucursal")
    ax.set_xlabel("Ventas (USD)")
    ax.set_ylabel("Sucursal")
    ax.set_xlim(0, volumen_suc.max() * 1.25)

    # Separador de miles
    ax.xaxis.set_major_formatter(
        FuncFormatter(lambda x, pos: f"{x:,.0f}")
    )

    # Etiquetas con el volumen de ventas
    ax.bar_label(ax.containers[0], fmt="{:,.0f}", padding=3)

    # Guardo el gráfico
    fig.tight_layout()
    fig.savefig("figuras/barras_volumen_sucursal.png", dpi=150, bbox_inches="tight", facecolor="white")

    plt.close(fig)
    # ------------------------------------------------------------------
    # ------------------------------------------------------------------
    # TODO 7: pastel de región (2 categorías)
    #         - `plot(kind="pie", autopct="%.1f%%", startangle=90)`
    #         - sin ylabel; título "Proporción de días por región"
    #         - guardar "pastel_dias_region"
    #         - En el informe: ¿aporta algo frente a las barras?
    # ------------------------------------------------------------------
    fig, ax = plt.subplots(figsize=(6,4.5))
    dias_region.plot(kind="pie", autopct="%.1f%%", startangle = 90,
                         counterclock= False, color= ["#0000FF", "#F08400" ], wedgeprops={"edgecolor": "white"}, ax= ax)
    
    ax.set_title("Proporcion de días por region")
    ax.set_ylabel("")
    ax.set_aspect("equal")

    # Guardo el gráfico
    fig.tight_layout()
    fig.savefig("figuras/pastel_dias_region.png", dpi=150, bbox_inches="tight", facecolor="white")

    plt.close(fig)  # Cierra la figura para liberar memoria
    # ------------------------------------------------------------------
    # TODO 8: pastel de sucursal (5 categorías)
    #         - mismo esquema, con la participación por volumen
    #         - guardar "pastel_volumen_sucursal"
    #         - En el informe: ¿se distingue la porción mayor de la segunda?
    # ------------------------------------------------------------------
    fig, ax = plt.subplots(figsize=(8, 5))

    volumen_suc.sort_values(ascending=False).plot(
        kind="pie",
        autopct="%.1f%%",
        startangle=90,
        counterclock=False,
        color=["#205080", "#8a6d1f", "#FF7700", "#91B5D6", "#C45AB2"],
        wedgeprops={"edgecolor": "white"},
        ax=ax
    )

    ax.set_title("Participación en el volumen de ventas por sucursal")
    ax.set_ylabel("")
    ax.set_aspect("equal")

    # Guardo el gráfico
    fig.tight_layout()
    fig.savefig("figuras/pastel_volumen_sucursal.png", dpi=150, bbox_inches="tight", facecolor="white")

    plt.close(fig)  # Cierra la figura para liberar memoria
    # ------------------------------------------------------------------
    # TODO 9: imprime las tablas de referencia y confirma los 6 gráficos
    #         Pista: print(pd.DataFrame({...})) y un print final.
    # ------------------------------------------------------------------

     # Tabla final de frecuencia por región
    print("\n--- Tabla final de frecuencia por región ---")
    print(tabla_region.round(2))

    # Tabla final de frecuencia por sucursal
    print("\n--- Tabla final de frecuencia por sucursal ---")
    print(tabla_suc.round(2))

    # Tabla comparativa de días y volumen por región
    print("\n--- Tabla comparativa por región ---")
    print(tabla_comparativa.round(2).to_string())

    # Tabla de volumen de ventas por sucursal
    tabla_volumen_suc = pd.DataFrame({
        "Días": dias_suc,
        "Ventas (USD)": volumen_suc,
        "% Volumen": prop_volumen_suc * 100,
        "Venta media por día": media_suc
    })

    print("\n--- Tabla de volumen por sucursal ---")
    print(tabla_volumen_suc.round(2).to_string())

    # Verificación de los seis gráficos generados
    graficos = [
        "barras_dias_region.png",
        "barras_dias_sucursal.png",
        "barras_volumen_region.png",
        "barras_volumen_sucursal.png",
        "pastel_dias_region.png",
        "pastel_volumen_sucursal.png"
    ]

    print("\n--- Verificación de gráficos ---")

    for grafico in graficos:
        if (SALIDA / grafico).is_file():
            print(grafico, "- Generado correctamente")
        else:
            print(grafico, "- No encontrado")

    assert all((SALIDA / grafico).is_file() for grafico in graficos)

    print("\nTotal de gráficos verificados:", len(graficos))
    print(f"Listo: revisa los gráficos en {SALIDA}/")


if __name__ == "__main__":
    main()