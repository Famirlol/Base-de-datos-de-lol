-- 1. TABLAS PRINCIPALES (Sin dependencias)
CREATE TABLE USUARIO (
    ID_Usuario INT PRIMARY KEY,
    Nombre_Invocador VARCHAR(50) NOT NULL,
    Nivel INT DEFAULT 1,
    Rango_Clasificatoria VARCHAR(20),
    Servidor VARCHAR(10)
);

CREATE TABLE PARTIDA (
    ID_Partida INT PRIMARY KEY,
    Duracion_Minutos FLOAT,
    Modo_Juego VARCHAR(30),
    Version_Parche VARCHAR(10)
);

CREATE TABLE CAMPEON (
    ID_Campeon INT PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL,
    Titulo VARCHAR(100),
    Tipo_Recurso VARCHAR(20),
    Fecha_Lanzamiento DATE
);

CREATE TABLE ROL (
    ID_Rol INT PRIMARY KEY,
    Nombre_Rol VARCHAR(30) NOT NULL
);

CREATE TABLE ITEM (
    ID_Item INT PRIMARY KEY,
    Nombre_Item VARCHAR(50) NOT NULL,
    Costo_Total INT,
    Costo_Venta INT,
    Pasiva_Unica VARCHAR(255)
);

CREATE TABLE ARBOL_RUNA (
    ID_Arbol INT PRIMARY KEY,
    Nombre_Arbol VARCHAR(30) NOT NULL,
    Descripcion_Estilo VARCHAR(150)
);

-- 2. TABLAS DE PRIMER NIVEL DE DEPENDENCIA
CREATE TABLE HABILIDAD (
    ID_Habilidad INT PRIMARY KEY,
    ID_Campeon INT,
    Tecla VARCHAR(10),
    Nombre_Habilidad VARCHAR(50),
    Descripcion VARCHAR(255),
    FOREIGN KEY (ID_Campeon) REFERENCES CAMPEON(ID_Campeon)
);

CREATE TABLE CAMPEON_ROL (
    ID_Campeon_Rol INT PRIMARY KEY,
    ID_Campeon INT,
    ID_Rol INT,
    FOREIGN KEY (ID_Campeon) REFERENCES CAMPEON(ID_Campeon),
    FOREIGN KEY (ID_Rol) REFERENCES ROL(ID_Rol)
);

CREATE TABLE COUNTER (
    ID_Matchup INT PRIMARY KEY,
    ID_Campeon_Base INT,
    ID_Campeon_Counter INT,
    Tasa_Victoria FLOAT,
    Dificultad INT,
    FOREIGN KEY (ID_Campeon_Base) REFERENCES CAMPEON(ID_Campeon),
    FOREIGN KEY (ID_Campeon_Counter) REFERENCES CAMPEON(ID_Campeon)
);

CREATE TABLE ATRIBUTO_ITEM (
    ID_Atributo INT PRIMARY KEY,
    ID_Item INT,
    Nombre_Estadistica VARCHAR(50),
    Valor_Estadistica INT,
    FOREIGN KEY (ID_Item) REFERENCES ITEM(ID_Item)
);

CREATE TABLE RUNA (
    ID_Runa INT PRIMARY KEY,
    ID_Arbol INT,
    Nombre_Runa VARCHAR(50),
    Tipo_Ranura VARCHAR(30),
    Descripcion_Efecto VARCHAR(255),
    FOREIGN KEY (ID_Arbol) REFERENCES ARBOL_RUNA(ID_Arbol)
);

-- 3. TABLAS DE SEGUNDO NIVEL (Transaccionales / Relaciones Complejas)
CREATE TABLE HISTORIAL_PARTIDA (
    ID_Historial INT PRIMARY KEY,
    ID_Usuario INT,
    ID_Partida INT,
    ID_Campeon INT,
    Kills INT,
    Deaths INT,
    Assists INT,
    Resultado VARCHAR(20),
    FOREIGN KEY (ID_Usuario) REFERENCES USUARIO(ID_Usuario),
    FOREIGN KEY (ID_Partida) REFERENCES PARTIDA(ID_Partida),
    FOREIGN KEY (ID_Campeon) REFERENCES CAMPEON(ID_Campeon)
);

CREATE TABLE BUILD (
    ID_Build INT PRIMARY KEY,
    ID_Usuario INT,
    ID_Campeon INT,
    Nombre_Build VARCHAR(50),
    Descripcion_Uso VARCHAR(255),
    FOREIGN KEY (ID_Usuario) REFERENCES USUARIO(ID_Usuario),
    FOREIGN KEY (ID_Campeon) REFERENCES CAMPEON(ID_Campeon)
);

CREATE TABLE BUILD_ITEM (
    ID_Build_Item INT PRIMARY KEY,
    ID_Build INT,
    ID_Item INT,
    Orden_Compra INT,
    FOREIGN KEY (ID_Build) REFERENCES BUILD(ID_Build),
    FOREIGN KEY (ID_Item) REFERENCES ITEM(ID_Item)
);

CREATE TABLE BUILD_RUNA (
    ID_Build_Runa INT PRIMARY KEY,
    ID_Build INT,
    ID_Runa INT,
    Es_Principal BOOLEAN,
    FOREIGN KEY (ID_Build) REFERENCES BUILD(ID_Build),
    FOREIGN KEY (ID_Runa) REFERENCES RUNA(ID_Runa)
);

-- ==========================================
-- TABLA DE OBJETOS (ITEMS)
-- ==========================================
CREATE TABLE IF NOT EXISTS OBJETO (
    ID_Objeto INTEGER PRIMARY KEY,
    Nombre_Objeto TEXT NOT NULL,
    Costo_Oro INTEGER,
    Descripcion_Efecto TEXT
);
