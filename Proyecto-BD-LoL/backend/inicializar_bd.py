import sqlite3
import os


def cargar_base_de_datos():
    nombre_bd = "mi_base_de_datos_lol.db"

    # TRUCO 1: Borrar la base de datos vieja si existe para empezar 100% limpios siempre
    if os.path.exists(nombre_bd):
        os.remove(nombre_bd)

    conexion = sqlite3.connect(nombre_bd)
    cursor = conexion.cursor()

    # Rutas a tus 3 archivos SQL
    ruta_tablas = "../sql/01_creacion_tablas.sql"
    ruta_campeones_api = (
        "../sql/02_insercion_campeones.sql"  # <--- EL ARCHIVO DE RIOT
    )
    ruta_datos_manuales = "../sql/02_insercion_datos.sql"

    try:
        print("⏳ [1/3] Creando estructura de tablas...")
        with open(ruta_tablas, "r", encoding="utf-8") as archivo:
            cursor.executescript(archivo.read())

        print("⏳ [2/3] Insertando los 160+ campeones oficiales de Riot...")
        if os.path.exists(ruta_campeones_api):
            with open(ruta_campeones_api, "r", encoding="utf-8") as archivo:
                cursor.executescript(archivo.read())
        else:
            print(
                "   ⚠️ ADVERTENCIA: No se encontró 02_insercion_campeones.sql."
            )
            print(
                "      (Ve a la carpeta scripts y ejecuta python extractor_api.py primero)"
            )

        print(
            "⏳ [3/3] Insertando tus datos manuales (usuarios, partidas, habilidades)..."
        )
        with open(ruta_datos_manuales, "r", encoding="utf-8") as archivo:
            # TRUCO 2: Convertimos 'INSERT' en 'INSERT OR REPLACE' al vuelo
            # para que tus datos manuales tengan prioridad sobre los de Riot si chocan
            sql_manual = archivo.read().replace(
                "INSERT INTO", "INSERT OR REPLACE INTO"
            )
            cursor.executescript(sql_manual)

        # TRUCO 3: Limpieza automática. Si Ahri o Yasuo se insertaron dos veces, borra el duplicado
        cursor.execute("""
            DELETE FROM CAMPEON 
            WHERE ID_Campeon NOT IN (
                SELECT MIN(ID_Campeon) FROM CAMPEON GROUP BY Nombre
            )
        """)

        conexion.commit()
        print(
            "✅ ¡Base de datos generada con éxito con TODOS los campeones y relaciones!"
        )

    except Exception as e:
        print(f"❌ Ocurrió un error: {e}")

    finally:
        conexion.close()


if __name__ == "__main__":
    cargar_base_de_datos()