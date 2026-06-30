import requests
import os

def obtener_version_actual():
    """Lee el archivo JSON de versiones y devuelve la más reciente."""
    url_versiones = "https://ddragon.leagueoflegends.com/api/versions.json"
    respuesta = requests.get(url_versiones)
    versiones = respuesta.json()
    
    # Retornamos el elemento [0], que es el primero de la lista que viste en tu pantalla
    version_reciente = versiones[0] 
    print(f"Versión detectada de LoL: {version_reciente}")
    return version_reciente

def generar_sql_campeones():
    # 1. Obtenemos la versión dinámicamente en lugar de escribirla a mano
    version = obtener_version_actual()
    url = f"https://ddragon.leagueoflegends.com/cdn/{version}/data/es_MX/champion.json"
    
    print("Conectando con Riot Data Dragon para descargar campeones...")
    
    try:
        respuesta = requests.get(url)
        respuesta.raise_for_status()
        datos_json = respuesta.json()
        campeones = datos_json['data']
    except Exception as e:
        print(f"Error al obtener los datos: {e}")
        return
    
    # ==========================================
    # EL CAMBIO ESTÁ AQUÍ (Agregamos ../)
    # ==========================================
    os.makedirs('../sql', exist_ok=True)
    ruta_archivo = '../sql/02_insercion_campeones.sql'
    
    with open(ruta_archivo, 'w', encoding='utf-8') as archivo_sql:
        archivo_sql.write("-- ==========================================\n")
        archivo_sql.write(f"-- SCRIPT AUTOGENERADO (PARCHE {version})\n")
        archivo_sql.write("-- ==========================================\n\n")
        
        for nombre_interno, info in campeones.items():
            id_campeon = info['key']
            nombre_real = info['name'].replace("'", "''") 
            titulo = info['title'].replace("'", "''")
            tipo_recurso = info.get('partype', 'Ninguno')
            
            sql = f"INSERT INTO CAMPEON (ID_Campeon, Nombre, Titulo, Tipo_Recurso) VALUES ({id_campeon}, '{nombre_real}', '{titulo}', '{tipo_recurso}');\n"
            archivo_sql.write(sql)
            
    print(f"¡Éxito! Archivo guardado en: {ruta_archivo}")

if __name__ == "__main__":
    generar_sql_campeones()