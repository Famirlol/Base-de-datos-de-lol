from flask import Flask, render_template, jsonify
import sqlite3 # Cambia esto por mysql.connector o cx_Oracle según tu motor

app = Flask(__name__)

# --- FUNCIÓN PARA CONECTAR A LA BASE DE DATOS ---
def obtener_conexion():
    # Nota para tu proyecto: Aquí estoy usando SQLite para que te funcione al instante.
    # Si usas MySQL, sería: conexion = mysql.connector.connect(host='localhost', user='root', password='', database='lol_db')
    conexion = sqlite3.connect('mi_base_de_datos_lol.db')
    conexion.row_factory = sqlite3.Row # Permite acceder a las columnas por nombre
    return conexion

# --- RUTAS DE LA APLICACIÓN ---

# 1. Ruta principal: Carga la interfaz gráfica (HTML)
@app.route('/')
def index():
    return render_template('index.html')

# 2. Ruta API (Endpoint): Devuelve los campeones de la base de datos a JavaScript
@app.route('/api/campeones')
def obtener_campeones():
    conexion = obtener_conexion()
    cursor = conexion.cursor()
    
    # Ejecutamos una consulta SQL real
    cursor.execute("SELECT ID_Campeon, Nombre, Titulo, Tipo_Recurso FROM CAMPEON")
    filas = cursor.fetchall()
    
    # Convertimos los datos de SQL a una lista de diccionarios (JSON)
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

# 4. Ruta API para obtener los Árboles de Runas
@app.route('/api/runas')
def obtener_runas():
    conexion = obtener_conexion()
    cursor = conexion.cursor()
    
    # Pedimos la información de la tabla ARBOL_RUNA
    cursor.execute("SELECT ID_Arbol, Nombre_Arbol, Descripcion_Estilo FROM ARBOL_RUNA")
    filas = cursor.fetchall()
    
    # Empaquetamos en JSON
    arboles = []
    for fila in filas:
        arboles.append({
            'id': fila['ID_Arbol'],
            'nombre': fila['Nombre_Arbol'],
            'descripcion': fila['Descripcion_Estilo']
        })
        
    conexion.close()
    return jsonify(arboles)

# 5. Ruta API para obtener las runas específicas de un Árbol
@app.route('/api/runa/<nombre_arbol>')
def detalles_arbol(nombre_arbol):
    conexion = obtener_conexion()
    cursor = conexion.cursor()
    
    # Hacemos un JOIN para buscar las runas que pertenecen a ese árbol
    cursor.execute('''
        SELECT R.Nombre_Runa, R.Tipo_Ranura, R.Descripcion_Efecto 
        FROM RUNA R
        JOIN ARBOL_RUNA A ON R.ID_Arbol = A.ID_Arbol
        WHERE A.Nombre_Arbol = ?
    ''', (nombre_arbol,))
    
    runas = [{"nombre": r["Nombre_Runa"], "tipo": r["Tipo_Ranura"], "efecto": r["Descripcion_Efecto"]} for r in cursor.fetchall()]
    
    conexion.close()
    return jsonify(runas)

# 6. Ruta API para obtener los Items
@app.route('/api/items')
def obtener_items():
    conexion = obtener_conexion()
    cursor = conexion.cursor()
    
    # ¡NUEVO! Extraemos también la columna 'Categoria'
    cursor.execute("SELECT ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto FROM OBJETO")
    filas = cursor.fetchall()
    
    items = []
    for fila in filas:
        items.append({
            'id': fila['ID_Objeto'],
            'nombre': fila['Nombre_Objeto'],
            'costo': fila['Costo_Oro'],
            'categoria': fila['Categoria'], # Conectamos la categoría al JSON
            'descripcion': fila['Descripcion_Efecto']
        })
        
    conexion.close()
    return jsonify(items)

# 3. Ruta API para obtener detalles de un solo campeón
@app.route('/api/campeon/<nombre_campeon>')
def detalles_campeon(nombre_campeon):
    conexion = obtener_conexion()
    cursor = conexion.cursor()
    
    # Primero buscamos el ID del campeón usando su nombre
    cursor.execute("SELECT ID_Campeon FROM CAMPEON WHERE Nombre = ?", (nombre_campeon,))
    camp = cursor.fetchone()
    
    if not camp:
        conexion.close()
        return jsonify({"error": "Campeón no encontrado"}), 404
        
    id_camp = camp['ID_Campeon']
    
    # Extraemos sus Habilidades
    cursor.execute("SELECT Tecla, Nombre_Habilidad, Descripcion FROM HABILIDAD WHERE ID_Campeon = ? ORDER BY ID_Habilidad", (id_camp,))
    habilidades = [{"tecla": h["Tecla"], "nombre": h["Nombre_Habilidad"], "descripcion": h["Descripcion"]} for h in cursor.fetchall()]
    
    # Extraemos sus Counters (Haciendo un JOIN con la tabla CAMPEON para obtener el nombre del rival)
    cursor.execute('''
        SELECT C.Nombre 
        FROM COUNTER CT
        JOIN CAMPEON C ON CT.ID_Campeon_Counter = C.ID_Campeon
        WHERE CT.ID_Campeon_Base = ?
    ''', (id_camp,))
    counters = [c["Nombre"] for c in cursor.fetchall()]

    # Extraemos la lista de campeones a los que este campeón "le gana" (es decir, donde aparece como COUNTER)
    cursor.execute('''
        SELECT C.Nombre
        FROM COUNTER CT
        JOIN CAMPEON C ON CT.ID_Campeon_Base = C.ID_Campeon
        WHERE CT.ID_Campeon_Counter = ?
    ''', (id_camp,))
    le_gana = [c["Nombre"] for c in cursor.fetchall()]

    conexion.close()
    
    # Devolvemos todo empaquetado en JSON
    return jsonify({
        "id": id_camp,
        "nombre": nombre_campeon,
        "habilidades": habilidades,
        "counters": counters,
        "le_gana": le_gana
    })

# Iniciar el servidor
if __name__ == '__main__':
    app.run(debug=True, port=5000)
