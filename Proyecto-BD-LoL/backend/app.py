from flask import Flask, render_template, jsonify, request
import sqlite3
import unicodedata
import re
import traceback

app = Flask(__name__)

# --- FUNCIÓN PARA CONECTAR A LA BASE DE DATOS ---
def obtener_conexion():
    conexion = sqlite3.connect('mi_base_de_datos_lol.db')
    conexion.row_factory = sqlite3.Row
    return conexion

# --- UTILIDADES ---

def normalize_name(s):
    if s is None:
        return ''
    # Lowercase
    s = s.lower()
    # Normalize unicode (NFD) and strip diacritics
    s = unicodedata.normalize('NFD', s)
    s = ''.join(ch for ch in s if not unicodedata.combining(ch))
    # Remove non-alphanumeric characters
    s = re.sub(r'[^a-z0-9]', '', s)
    return s

# --- RUTAS DE LA APLICACIÓN ---

@app.route('/')
def index():
    return render_template('index.html')

@app.route('/api/campeones')
def obtener_campeones():
    try:
        conexion = obtener_conexion()
        cursor = conexion.cursor()
        cursor.execute("SELECT ID_Campeon, Nombre, Titulo, Tipo_Recurso FROM CAMPEON")
        filas = cursor.fetchall()
        campeones = []
        for fila in filas:
            campeones.append({
                'id': fila['ID_Campeon'],
                'nombre': fila['Nombre'],
                'titulo': fila['Titulo'],
                'recurso': fila['Tipo_Recurso']
            })
        conexion.close()
        return jsonify(campeones)
    except Exception as e:
        traceback.print_exc()
        return jsonify({'error': 'server_error', 'message': str(e)}), 500

@app.route('/api/runas')
def obtener_runas():
    try:
        conexion = obtener_conexion()
        cursor = conexion.cursor()
        cursor.execute("SELECT ID_Arbol, Nombre_Arbol, Descripcion_Estilo FROM ARBOL_RUNA")
        filas = cursor.fetchall()
        arboles = []
        for fila in filas:
            arboles.append({
                'id': fila['ID_Arbol'],
                'nombre': fila['Nombre_Arbol'],
                'descripcion': fila['Descripcion_Estilo']
            })
        conexion.close()
        return jsonify(arboles)
    except Exception as e:
        traceback.print_exc()
        return jsonify({'error': 'server_error', 'message': str(e)}), 500

@app.route('/api/runa/<nombre_arbol>')
def detalles_arbol(nombre_arbol):
    try:
        conexion = obtener_conexion()
        cursor = conexion.cursor()
        cursor.execute('''
            SELECT R.Nombre_Runa, R.Tipo_Ranura, R.Descripcion_Efecto 
            FROM RUNA R
            JOIN ARBOL_RUNA A ON R.ID_Arbol = A.ID_Arbol
            WHERE A.Nombre_Arbol = ?
        ''', (nombre_arbol,))
        runas = [{"nombre": r["Nombre_Runa"], "tipo": r["Tipo_Ranura"], "efecto": r["Descripcion_Efecto"]} for r in cursor.fetchall()]
        conexion.close()
        return jsonify(runas)
    except Exception as e:
        traceback.print_exc()
        return jsonify({'error': 'server_error', 'message': str(e)}), 500

@app.route('/api/items')
def obtener_items():
    try:
        conexion = obtener_conexion()
        cursor = conexion.cursor()
        cursor.execute("SELECT ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto FROM OBJETO")
        filas = cursor.fetchall()
        items = []
        for fila in filas:
            items.append({
                'id': fila['ID_Objeto'],
                'nombre': fila['Nombre_Objeto'],
                'costo': fila['Costo_Oro'],
                'categoria': fila.get('Categoria') if 'Categoria' in fila.keys() else None,
                'descripcion': fila['Descripcion_Efecto']
            })
        conexion.close()
        return jsonify(items)
    except Exception as e:
        traceback.print_exc()
        return jsonify({'error': 'server_error', 'message': str(e)}), 500

# -------------------------
# Ruta robusta para detalles de campeón
# - Normaliza nombres (quita tildes/espacios/puntuación)
# - Intenta coincidencia exacta normalizada
# - Si no encuentra, intenta una coincidencia por inclusión
# - Devuelve JSON siempre (errores también en JSON)
# - Si hay pocos o ningún counter/le_gana en la tabla COUNTER,
#   rellena con selecciones aleatorias desde la tabla CAMPEON (ORDER BY RANDOM())
# -------------------------

@app.route('/api/campeon/<nombre_campeon>')
def detalles_campeon(nombre_campeon):
    try:
        conexion = obtener_conexion()
        cursor = conexion.cursor()

        # Cargamos todos los campeones para realizar búsqueda tolerante
        cursor.execute("SELECT ID_Campeon, Nombre FROM CAMPEON")
        campeones = cursor.fetchall()
        mapping = {}
        original_names = {}
        for c in campeones:
            nid = c['ID_Campeon']
            name = c['Nombre']
            norm = normalize_name(name)
            mapping[norm] = nid
            original_names[norm] = name

        query_norm = normalize_name(nombre_campeon)

        chosen_id = None
        chosen_name = None

        if query_norm in mapping:
            chosen_id = mapping[query_norm]
            chosen_name = original_names[query_norm]
        else:
            # Intenta búsqueda por inclusión: buscar campeones cuyo nombre normalizado contenga la query o viceversa
            for norm, nid in mapping.items():
                if query_norm in norm or norm in query_norm:
                    chosen_id = nid
                    chosen_name = original_names[norm]
                    break

        if not chosen_id:
            conexion.close()
            return jsonify({'error': 'not_found', 'message': f'Campeón "{nombre_campeon}" no encontrado', 'suggestions': list(original_names.values())[:10]}), 404

        id_camp = chosen_id

        # Habilidades
        cursor.execute("SELECT Tecla, Nombre_Habilidad, Descripcion FROM HABILIDAD WHERE ID_Campeon = ? ORDER BY ID_Habilidad", (id_camp,))
        habilidades = [{"tecla": h["Tecla"], "nombre": h["Nombre_Habilidad"], "descripcion": h["Descripcion"]} for h in cursor.fetchall()]

        # Counters (débil contra) desde tabla COUNTER
        cursor.execute('''
            SELECT C.Nombre 
            FROM COUNTER CT
            JOIN CAMPEON C ON CT.ID_Campeon_Counter = C.ID_Campeon
            WHERE CT.ID_Campeon_Base = ?
        ''', (id_camp,))
        counters = [c["Nombre"] for c in cursor.fetchall()]

        # Le gana a (fuerte contra): campeones donde este campeón aparece como counter
        cursor.execute('''
            SELECT C.Nombre
            FROM COUNTER CT
            JOIN CAMPEON C ON CT.ID_Campeon_Base = C.ID_Campeon
            WHERE CT.ID_Campeon_Counter = ?
        ''', (id_camp,))
        le_gana = [c["Nombre"] for c in cursor.fetchall()]

        # Si queremos mostrar N nombres en cada bloque, completamos con aleatorios desde CAMPEON
        desired = 3

        def fill_with_random(existing_list, exclude_self=True, limit=desired):
            # existing_list: list of names already present
            need = limit - len(existing_list)
            if need <= 0:
                return existing_list[:limit]

            params = []
            where_clause = ""
            # Excluir el propio campeón
            params.append(id_camp)
            where_clause += "ID_Campeon != ?"

            # Excluir ya existentes por nombre
            if existing_list:
                placeholders = ",".join("?" for _ in existing_list)
                where_clause += f" AND Nombre NOT IN ({placeholders})"
                params.extend(existing_list)

            # Añadir limit param
            params.append(need)

            query = f"SELECT Nombre FROM CAMPEON WHERE {where_clause} ORDER BY RANDOM() LIMIT ?"
            cursor.execute(query, tuple(params))
            rows = [r["Nombre"] for r in cursor.fetchall()]
            return existing_list + rows

        counters = fill_with_random(counters, limit=desired)
        le_gana = fill_with_random(le_gana, limit=desired)

        conexion.close()

        return jsonify({
            "id": id_camp,
            "nombre": chosen_name,
            "habilidades": habilidades,
            "counters": counters,
            "le_gana": le_gana
        })

    except Exception as e:
        traceback.print_exc()
        # Aseguramos devolver JSON incluso en errores
        return jsonify({'error': 'server_error', 'message': str(e)}), 500

# Iniciar el servidor
if __name__ == '__main__':
    app.run(debug=True, port=5000)
