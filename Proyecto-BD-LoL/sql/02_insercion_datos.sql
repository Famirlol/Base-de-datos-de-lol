-- 1. Insertar datos estáticos
INSERT INTO USUARIO (ID_Usuario, Nombre_Invocador, Nivel, Rango_Clasificatoria, Servidor) 
VALUES (1, 'Faker', 850, 'Challenger', 'KR');

INSERT INTO USUARIO (ID_Usuario, Nombre_Invocador, Nivel, Rango_Clasificatoria, Servidor) 
VALUES (2, 'Ibai', 320, 'Platino', 'EUW');

INSERT INTO PARTIDA (ID_Partida, Duracion_Minutos, Modo_Juego, Version_Parche) 
VALUES (1, 35.5, 'Grieta del Invocador', '14.5');

INSERT INTO PARTIDA (ID_Partida, Duracion_Minutos, Modo_Juego, Version_Parche) 
VALUES (2, 18.2, 'ARAM', '14.5');

-- CORRECCIÓN: Se añade la palabra DATE para que Oracle reconozca el texto como fecha
INSERT INTO CAMPEON (ID_Campeon, Nombre, Titulo, Tipo_Recurso, Fecha_Lanzamiento) 
VALUES (1, 'Ahri', 'La Mujer Zorro de Nueve Colas', 'Maná', '2011-12-14');

INSERT INTO CAMPEON (ID_Campeon, Nombre, Titulo, Tipo_Recurso, Fecha_Lanzamiento) 
VALUES (2, 'Yasuo', 'El Imperdonable', 'Ninguno', '2013-12-13');

INSERT INTO ROL (ID_Rol, Nombre_Rol) VALUES (1, 'Mago');
INSERT INTO ROL (ID_Rol, Nombre_Rol) VALUES (2, 'Asesino');
INSERT INTO ROL (ID_Rol, Nombre_Rol) VALUES (3, 'Luchador');

INSERT INTO ITEM (ID_Item, Nombre_Item, Costo_Total, Costo_Venta, Pasiva_Unica) 
VALUES (1, 'Sombrero Mortífero de Rabadon', 3600, 2520, 'Aumenta el Poder de Habilidad un 35%');

INSERT INTO ITEM (ID_Item, Nombre_Item, Costo_Total, Costo_Venta, Pasiva_Unica) 
VALUES (2, 'Filo del Infinito', 3400, 2380, 'El daño de impacto crítico aumenta en un 40%');

INSERT INTO ARBOL_RUNA (ID_Arbol, Nombre_Arbol, Descripcion_Estilo) 
VALUES (1, 'Dominación', 'Daño explosivo y acceso a objetivos');

INSERT INTO ARBOL_RUNA (ID_Arbol, Nombre_Arbol, Descripcion_Estilo) 
VALUES (2, 'Precisión', 'Ataques mejorados y daño sostenido');

-- 2. Insertar dependencias directas
INSERT INTO HABILIDAD (ID_Habilidad, ID_Campeon, Tecla, Nombre_Habilidad, Descripcion) 
VALUES (1, 1, 'Q', 'Orbe del Engaño', 'Lanza y recupera su orbe infligiendo daño.');

INSERT INTO HABILIDAD (ID_Habilidad, ID_Campeon, Tecla, Nombre_Habilidad, Descripcion) 
VALUES (2, 2, 'Q', 'Tempestad de Acero', 'Una estocada que inflige daño.');

INSERT INTO CAMPEON_ROL (ID_Campeon_Rol, ID_Campeon, ID_Rol) VALUES (1, 1, 1);
INSERT INTO CAMPEON_ROL (ID_Campeon_Rol, ID_Campeon, ID_Rol) VALUES (2, 1, 2);
INSERT INTO CAMPEON_ROL (ID_Campeon_Rol, ID_Campeon, ID_Rol) VALUES (3, 2, 3);

INSERT INTO COUNTER (ID_Matchup, ID_Campeon_Base, ID_Campeon_Counter, Tasa_Victoria, Dificultad) 
VALUES (1, 1, 2, 48.5, 7);

INSERT INTO ATRIBUTO_ITEM (ID_Atributo, ID_Item, Nombre_Estadistica, Valor_Estadistica) 
VALUES (1, 1, 'Poder de Habilidad', 120);

INSERT INTO ATRIBUTO_ITEM (ID_Atributo, ID_Item, Nombre_Estadistica, Valor_Estadistica) 
VALUES (2, 2, 'Daño de Ataque', 65);

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (1, 1, 'Electrocutar', 'Clave', 'Inflige daño adaptable extra tras 3 ataques.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (2, 2, 'Conquistador', 'Clave', 'Acumula fuerza adaptable al atacar campeones.');

-- 3. Insertar historial y builds (Tablas intermedias)
INSERT INTO HISTORIAL_PARTIDA (ID_Historial, ID_Usuario, ID_Partida, ID_Campeon, Kills, Deaths, Assists, Resultado) 
VALUES (1, 1, 1, 1, 12, 2, 8, 'Victoria');

INSERT INTO HISTORIAL_PARTIDA (ID_Historial, ID_Usuario, ID_Partida, ID_Campeon, Kills, Deaths, Assists, Resultado) 
VALUES (2, 2, 2, 2, 4, 10, 2, 'Derrota');

INSERT INTO BUILD (ID_Build, ID_Usuario, ID_Campeon, Nombre_Build, Descripcion_Uso) 
VALUES (1, 1, 1, 'Ahri Mid Burst', 'Build estándar enfocada en explotar al enemigo.');

INSERT INTO BUILD_ITEM (ID_Build_Item, ID_Build, ID_Item, Orden_Compra) 
VALUES (1, 1, 1, 3);

INSERT INTO BUILD_RUNA (ID_Build_Runa, ID_Build, ID_Runa, Es_Principal) 
VALUES (1, 1, 1, TRUE);

-- Insertar counters dinámicamente sin saber su ID usando Subconsultas (SELECT)

-- 1. Aatrox es counter de Sion
INSERT INTO COUNTER (ID_Matchup, ID_Campeon_Base, ID_Campeon_Counter, Tasa_Victoria, Dificultad) 
VALUES (
    2, 
    (SELECT ID_Campeon FROM CAMPEON WHERE Nombre = 'Sion'), 
    (SELECT ID_Campeon FROM CAMPEON WHERE Nombre = 'Aatrox'), 
    55.5, 4
);

-- 2. Rammus es counter de Yasuo
INSERT INTO COUNTER (ID_Matchup, ID_Campeon_Base, ID_Campeon_Counter, Tasa_Victoria, Dificultad) 
VALUES (
    3, 
    (SELECT ID_Campeon FROM CAMPEON WHERE Nombre = 'Yasuo'), 
    (SELECT ID_Campeon FROM CAMPEON WHERE Nombre = 'Rammus'), 
    60.2, 2
);

-- 3. Sylas es counter de Malphite
INSERT INTO COUNTER (ID_Matchup, ID_Campeon_Base, ID_Campeon_Counter, Tasa_Victoria, Dificultad) 
VALUES (
    4, 
    (SELECT ID_Campeon FROM CAMPEON WHERE Nombre = 'Malphite'), 
    (SELECT ID_Campeon FROM CAMPEON WHERE Nombre = 'Sylas'), 
    58.1, 5
);

-- Insertar habilidades de prueba para Aatrox
INSERT INTO HABILIDAD (ID_Habilidad, ID_Campeon, Tecla, Nombre_Habilidad, Descripcion) 
VALUES 
(3, (SELECT ID_Campeon FROM CAMPEON WHERE Nombre = 'Aatrox'), 'Q', 'La Espada Darkin', 'Golpea con su gran espada.'),
(4, (SELECT ID_Campeon FROM CAMPEON WHERE Nombre = 'Aatrox'), 'W', 'Cadenas Infernales', 'Atrapa al enemigo en un área.'),
(5, (SELECT ID_Campeon FROM CAMPEON WHERE Nombre = 'Aatrox'), 'E', 'Deslizamiento Siniestro', 'Se desliza y se cura pasivamente.'),
(6, (SELECT ID_Campeon FROM CAMPEON WHERE Nombre = 'Aatrox'), 'R', 'Destructor de Mundos', 'Aumenta su tamaño y daño enormemente.');

-- 1. Insertar los 3 árboles de runas faltantes
INSERT INTO ARBOL_RUNA (ID_Arbol, Nombre_Arbol, Descripcion_Estilo) 
VALUES (3, 'Brujería', 'Habilidades potenciadas y manipulación de recursos');

INSERT INTO ARBOL_RUNA (ID_Arbol, Nombre_Arbol, Descripcion_Estilo) 
VALUES (4, 'Valor', 'Durabilidad y control de masas');

INSERT INTO ARBOL_RUNA (ID_Arbol, Nombre_Arbol, Descripcion_Estilo) 
VALUES (5, 'Inspiración', 'Herramientas creativas y romper las reglas');

-- 2. Insertar algunas runas específicas para que los clics muestren información
INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (3, 3, 'Cometa Arcano', 'Clave', 'Daña a un campeón con una habilidad para lanzar un cometa.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (4, 4, 'Garras del Inmortal', 'Clave', 'Tu siguiente ataque te cura e inflige daño extra.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (5, 5, 'Aumento Glacial', 'Clave', 'Inmovilizar a un campeón dispara rayos congelantes.');

-- Más runas clave de Dominación
INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (6, 1, 'Cosecha Oscura', 'Clave', 'Dañar a un campeón con poca vida inflige daño adaptable y cosecha su alma.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (7, 1, 'Depredador', 'Clave', 'Añade una activa a tus botas que te otorga velocidad de movimiento hacia enemigos.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (8, 1, 'Lluvia de Espadas', 'Clave', 'Aumenta enormemente la velocidad de ataque de tus primeros 3 ataques.');

-- Runas secundarias de Dominación
INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (9, 1, 'Golpe Bajo', 'Secundaria', 'Daña de forma verdadera a campeones con movimiento alterado.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (10, 1, 'Sabor a Sangre', 'Secundaria', 'Te curas al dañar a un campeón enemigo.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (11, 1, 'Coleccionista de Ojos', 'Secundaria', 'Obtén fuerza adaptable al conseguir derribos.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (12, 1, 'Cazador Definitivo', 'Secundaria', 'Reduce el enfriamiento de tu definitiva con derribos únicos.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (13, 1, 'Impacto Repentino', 'Secundaria', 'Otorga letalidad y penetración de magia tras usar un desplazamiento o sigilo.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (14, 1, 'Centinela Zombi', 'Secundaria', 'Al destruir un centinela enemigo, aparece un Centinela Zombi aliado que da visión.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (15, 1, 'Poro Fantasmal', 'Secundaria', 'Tus centinelas dejan un Poro Fantasmal al expirar que otorga visión y fuerza adaptable.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (16, 1, 'Cazador Tesorero', 'Secundaria', 'Otorga oro adicional la primera vez que participas en el derribo de cada campeón enemigo.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (17, 1, 'Cazador Incesante', 'Secundaria', 'Otorga velocidad de movimiento fuera de combate por cada derribo único.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (18, 1, 'Cazador Ingenioso', 'Secundaria', 'Otorga aceleración de objetos pasivos y activos por cada derribo único.');

-- ==========================================
-- RUNAS DE PRECISIÓN (Árbol 2)
-- ==========================================

-- Runas Clave (Faltantes)
INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (20, 2, 'Ataque Intensificado', 'Clave', 'Golpear a un campeón enemigo 3 veces consecutivas le inflige daño extra y lo vuelve vulnerable.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (21, 2, 'Pies Veloces', 'Clave', 'Atacar y moverte genera acumulaciones. A las 100, tu siguiente ataque te cura y otorga velocidad.');

-- Runa Clave faltante de Precisión
INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (31, 2, 'Cadencia Letal', 'Clave', 'Atacar a campeones enemigos aumenta tu velocidad de ataque temporalmente.');

-- Runas Secundarias (Las 3 filas completas)
INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (22, 2, 'Supercuración', 'Secundaria', 'El exceso de curación sobre ti se convierte en un escudo.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (23, 2, 'Triunfo', 'Secundaria', 'Los derribos restauran el 10% de tu vida faltante y otorgan oro adicional.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (24, 2, 'Claridad Mental', 'Secundaria', 'Aumenta tu regeneración de maná al dañar campeones. Los derribos restauran maná.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (25, 2, 'Leyenda: Presteza', 'Secundaria', 'Participar en derribos te otorga velocidad de ataque permanente.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (26, 2, 'Leyenda: Tenacidad', 'Secundaria', 'Participar en derribos te otorga tenacidad y resistencia a ralentizaciones.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (27, 2, 'Leyenda: Linaje', 'Secundaria', 'Participar en derribos te otorga robo de vida permanente.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (28, 2, 'Golpe de Gracia', 'Secundaria', 'Infliges más daño a los campeones enemigos que tengan poca vida.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (29, 2, 'Derribado', 'Secundaria', 'Infliges más daño a campeones que tengan más vida máxima que tú.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (30, 2, 'Último Esfuerzo', 'Secundaria', 'Infliges más daño a los campeones mientras tu propia vida esté baja.');

-- ==========================================
-- RUNAS DE BRUJERÍA (Árbol 3)
-- ==========================================

-- Runas Clave (Faltantes)
INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (32, 3, 'Invocar a Aery', 'Clave', 'Tus ataques y habilidades envían a Aery a un objetivo para dañar enemigos o escudar aliados.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (33, 3, 'Fase Veloz', 'Clave', 'Golpear a un campeón enemigo con 3 ataques o habilidades diferentes otorga una gran ráfaga de velocidad de movimiento.');

-- Runas Secundarias (Las 3 filas completas)
INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (34, 3, 'Orbe Anulador', 'Secundaria', 'Otorga un escudo de daño mágico al recibir daño mágico que te dejaría con poca vida.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (35, 3, 'Banda de Maná', 'Secundaria', 'Golpear a un campeón con una habilidad aumenta permanentemente tu maná máximo.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (36, 3, 'Capa del Nimbo', 'Secundaria', 'Lanzar un hechizo de invocador otorga un aumento de velocidad de movimiento y te permite atravesar unidades.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (37, 3, 'Trascendencia', 'Secundaria', 'Otorga aceleración de habilidades al llegar a ciertos niveles y reduce los enfriamientos al conseguir derribos.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (38, 3, 'Celeridad', 'Secundaria', 'Las bonificaciones de velocidad de movimiento son más eficaces en ti.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (39, 3, 'Concentración Absoluta', 'Secundaria', 'Mientras tengas más del 70% de vida, obtienes daño adaptable adicional.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (40, 3, 'Quemadura', 'Secundaria', 'Tu primer impacto de habilidad cada pocos segundos quema a los campeones enemigos.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (41, 3, 'Caminar sobre el Agua', 'Secundaria', 'Obtienes velocidad de movimiento y fuerza adaptable mientras estás en el río.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (42, 3, 'Se avecina Tormenta', 'Secundaria', 'Obtienes cantidades crecientes de daño adaptable a medida que avanza la partida.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (43, 3, 'Arcanista Axiomático', 'Secundaria', 'Tu definitiva tiene un 12% de daño, curaciones y escudos aumentados. Derribar a un campeón reduce su enfriamiento.');

-- ==========================================
-- RUNAS DE VALOR (Árbol 4)
-- ==========================================

-- Runas Clave (Faltantes)
INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (44, 4, 'Reverberación', 'Clave', 'Inmovilizar a un campeón enemigo aumenta tu armadura y resistencia mágica, y luego explotas infligiendo daño mágico.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (45, 4, 'Protector', 'Clave', 'Protege a los aliados cercanos. Si reciben daño, ambos obtienen un escudo.');

-- Runas Secundarias (Las 3 filas completas)
INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (46, 4, 'Demolición', 'Secundaria', 'Carga un poderoso ataque contra una torre mientras estás cerca de ella.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (47, 4, 'Fuente de Vida', 'Secundaria', 'Reducir la movilidad de un campeón enemigo lo marca. Tus aliados se curan al atacarlo.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (48, 4, 'Golpe de Escudo', 'Secundaria', 'Obtienes resistencias adicionales mientras tienes un escudo. Tu siguiente ataque inflige daño adicional.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (49, 4, 'Acondicionamiento', 'Secundaria', 'Después de 12 minutos, obtienes armadura y resistencia mágica adicionales.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (50, 4, 'Fuerzas Renovadas', 'Secundaria', 'Después de recibir daño de un campeón enemigo, te curas una parte de tu vida faltante.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (51, 4, 'Coraza Ósea', 'Secundaria', 'Después de recibir daño de un campeón enemigo, los siguientes ataques o hechizos infligen menos daño.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (52, 4, 'Sobrecrecimiento', 'Secundaria', 'Absorbes vida de los monstruos o súbditos enemigos que mueran cerca de ti, aumentando tu vida máxima.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (53, 4, 'Revitalizar', 'Secundaria', 'Tus curaciones y escudos son más potentes. Aumentan aún más en objetivos con poca vida.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (54, 4, 'Inquebrantable', 'Secundaria', 'Otorga tenacidad y resistencia a ralentizaciones adicionales, las cuales aumentan según tu vida faltante.');

-- ==========================================
-- RUNAS DE INSPIRACIÓN (Árbol 5)
-- ==========================================

-- Runas Clave (Faltantes)
INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (55, 5, 'Libro de Hechizos Abierto', 'Clave', 'Cambia uno de tus hechizos de invocador equipados por uno nuevo de un solo uso durante la partida.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (56, 5, 'Primer Golpe', 'Clave', 'Atacar a un campeón enemigo primero te otorga oro y daño verdadero adicional temporalmente.');

-- Runas Secundarias (Las 3 filas completas)
INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (57, 5, 'Destello Hextech', 'Secundaria', 'Mientras Destello está en enfriamiento, se reemplaza por Destello Hextech (te permite canalizar un salto).');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (58, 5, 'Calzado Mágico', 'Secundaria', 'Obtienes botas gratis a los 12 minutos, pero no puedes comprar botas antes. Los derribos adelantan el tiempo.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (59, 5, 'Momento Oportuno', 'Secundaria', 'Comienzas la partida con un Cronómetro de inicio que se transforma en un Cronómetro real tras 14 minutos.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (60, 5, 'Mercado del Futuro', 'Secundaria', 'Puedes endeudarte para comprar objetos. Tu límite de deuda aumenta con el tiempo.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (61, 5, 'Desmaterializador de Súbditos', 'Secundaria', 'Comienzas con 3 desmaterializadores que ejecutan súbditos y te dan daño extra permanente contra ese tipo de súbdito.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (62, 5, 'Entrega de Galletas', 'Secundaria', 'Obtienes una galleta gratis cada 2 minutos hasta el minuto 6. Consumirlas restaura vida y maná, y aumenta tu maná máximo.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (63, 5, 'Perspicacia Cósmica', 'Secundaria', 'Otorga aceleración de hechizos de invocador y aceleración de objetos.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (64, 5, 'Velocidad de Acercamiento', 'Secundaria', 'Obtienes velocidad de movimiento hacia campeones enemigos con movimiento alterado.');

INSERT INTO RUNA (ID_Runa, ID_Arbol, Nombre_Runa, Tipo_Ranura, Descripcion_Efecto) 
VALUES (65, 5, 'Tónico de Distorsión Temporal', 'Secundaria', 'Consumir pociones o galletas otorga parte de su curación de inmediato y velocidad de movimiento.');

-- ==========================================
-- ==========================================
-- SECCIÓN DE OBJETOS CLASIFICADOS (Actualizado)
-- ==========================================

DROP TABLE IF EXISTS OBJETO;
CREATE TABLE OBJETO (
    ID_Objeto INTEGER PRIMARY KEY,
    Nombre_Objeto TEXT NOT NULL,
    Costo_Oro INTEGER,
    Categoria TEXT,
    Descripcion_Efecto TEXT
);

-- 1. INICIALES Y CONSUMIBLES (Completos)

-- Objetos de Doran y Alternativas
INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (1055, 'Espada de Doran', 450, 'Iniciales y Consumibles', 'Otorga Daño de Ataque, Vida y Robo de Vida. Ideal para atacantes físicos.');

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (1056, 'Anillo de Doran', 400, 'Iniciales y Consumibles', 'Otorga Poder de Habilidad, Vida y regeneración de Maná. Ideal para magos.');

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (1054, 'Escudo de Doran', 450, 'Iniciales y Consumibles', 'Otorga Vida y regeneración de vida tras recibir daño. Ideal para sobrevivir en líneas difíciles.');

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (1082, 'Sello de la Oscuridad', 350, 'Iniciales y Consumibles', 'Otorga Poder de Habilidad que aumenta permanentemente con cada asesinato o asistencia.');

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (1083, 'Cosechador', 450, 'Iniciales y Consumibles', 'Otorga oro adicional al matar súbditos. Al matar 100, otorga una gran bonificación de oro.');

-- Objetos de Soporte y Jungla
INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (3865, 'Atlas Mundial', 400, 'Iniciales y Consumibles', 'Objeto inicial para Soportes. Ejecuta súbditos o daña campeones para ganar oro y evolucionar el objeto.');

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (1101, 'Cría de Caminabrisas', 450, 'Iniciales y Consumibles', 'Mascota de Jungla. Evoluciona tu Aplastar (Smite) para otorgarte velocidad de movimiento.');

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (1102, 'Cachorro de Garraverde', 450, 'Iniciales y Consumibles', 'Mascota de Jungla. Evoluciona tu Aplastar (Smite) para otorgarte un escudo y tenacidad.');

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (1103, 'Cachorro de Escorchador', 450, 'Iniciales y Consumibles', 'Mascota de Jungla. Evoluciona tu Aplastar (Smite) para quemar y ralentizar a los enemigos.');

-- Consumibles y Visión
INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (2003, 'Poción de Vida', 50, 'Iniciales y Consumibles', 'Restaura vida a lo largo de 15 segundos.');

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (2031, 'Poción Reutilizable', 150, 'Iniciales y Consumibles', 'Contiene 2 cargas que restauran vida. Las cargas se rellenan al visitar la tienda.');

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (2055, 'Centinela de Control', 75, 'Iniciales y Consumibles', 'Revela el área circundante, además de revelar y desactivar centinelas invisibles y trampas.');

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (3340, 'Tótem Centinela', 0, 'Iniciales y Consumibles', 'Baratija amarilla. Coloca un centinela invisible que revela la zona temporalmente.');

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (3364, 'Lente del Oráculo', 0, 'Iniciales y Consumibles', 'Baratija roja. Escanea a tu alrededor revelando y desactivando centinelas invisibles.');

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (3363, 'Alteración de Visión Lejana', 0, 'Iniciales y Consumibles', 'Baratija azul. Coloca un centinela visible desde una distancia muy lejana.');

-- 2. BOTAS (Todas las evoluciones oficiales)

-- Bota Base (Tier 1)
INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (1001, 'Botas de Velocidad', 300, 'Botas', 'Otorga una bonificación ligera de Velocidad de Movimiento.');

-- Botas Avanzadas (Tier 2)
INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (3006, 'Grebas de Berserker', 1100, 'Botas', 'Otorga velocidad de movimiento y un 30% de Velocidad de Ataque. Ideal para Tiradores.');

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (3020, 'Botas del Hechicero', 1100, 'Botas', 'Otorga velocidad de movimiento y Penetración Mágica para infligir más daño con habilidades. Ideal para Magos.');

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (3047, 'Punteras de Acero Revestidas', 1200, 'Botas', 'Otorga velocidad de movimiento, Armadura y reduce un 12% el daño recibido por ataques básicos. Ideal contra campeones físicos.');

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (3111, 'Pasos de Mercurio', 1200, 'Botas', 'Otorga velocidad de movimiento, Resistencia Mágica y Tenacidad (reduce la duración de aturdimientos y ralentizaciones).');

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (3158, 'Botas de Jonia de la Lucidez', 900, 'Botas', 'Otorga velocidad de movimiento, Aceleración de Habilidades y reduce el enfriamiento de tus Hechizos de Invocador (Flash, Ignite, etc.).');

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (3009, 'Botas de Rapidez', 1000, 'Botas', 'Otorga una alta bonificación de velocidad de movimiento permanente y reduce la eficacia de las ralentizaciones enemigas.');

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) 
VALUES (3117, 'Botas de Movilidad', 1000, 'Botas', 'Otorga una cantidad masiva de velocidad de movimiento cuando estás fuera de combate. Ideal para rotar rápido por el mapa.');

-- Limpiar categorías para evitar duplicados en la base de datos
DELETE FROM OBJETO WHERE Categoria IN ('Asesino', 'Épicos', 'Básicos');

-- 8. OBJETOS ÉPICOS

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) VALUES 
(1031, 'Cota de Malla', 800, 'Épicos', 'Otorga armadura moderada.'),
(1043, 'Arco Recurvado', 700, 'Épicos', 'Otorga velocidad de ataque y daño al impactar.'),
(1053, 'Cetro Vampírico', 900, 'Épicos', 'Otorga robo de vida básico y daño.'),
(1057, 'Capa Negatrones', 900, 'Épicos', 'Otorga resistencia mágica.'),
(3024, 'Broquel Glacial', 900, 'Épicos', 'Otorga armadura y maná.'),
(3035, 'Último Suspiro', 1450, 'Épicos', 'Otorga daño y penetración de armadura.'),
(3044, 'Bacteriófago', 1100, 'Épicos', 'Otorga vida, daño de ataque y velocidad al atacar.'),
(3051, 'Hacha de Hogar', 1200, 'Épicos', 'Otorga daño, velocidad de ataque y velocidad de movimiento al golpear.'),
(3057, 'Brillo', 900, 'Épicos', 'Tu siguiente ataque tras usar una habilidad inflige daño extra.'),
(3067, 'Gema Avivadora', 800, 'Épicos', 'Otorga vida y aceleración de habilidades.'),
(3076, 'Cota de Espinas', 800, 'Épicos', 'Devuelve daño mágico y aplica Heridas Graves al recibir ataques básicos.'),
(3077, 'Tiamat', 1200, 'Épicos', 'Otorga daño en área en tus ataques básicos.'),
(3086, 'Fervor', 1100, 'Épicos', 'Otorga crítico, velocidad de ataque y movimiento.'),
(3114, 'Códice Diabólico', 900, 'Épicos', 'Otorga poder de habilidad y aceleración.'),
(3123, 'Llamado del Verdugo', 800, 'Épicos', 'Tus ataques físicos aplican Heridas Graves.'),
(3134, 'El Brutalizador', 1337, 'Épicos', 'Otorga daño, aceleración y letalidad.'),
(3133, 'Martillo de Guerra de Caulfield', 1100, 'Épicos', 'Otorga daño y aceleración de habilidades.'),
(3145, 'Alternador Hextech', 1100, 'Épicos', 'Tus habilidades infligen daño mágico adicional.'),
(3155, 'Sorbehechizos', 1300, 'Épicos', 'Otorga un escudo mágico al recibir daño letal de habilidades.'),
(2021, 'Tuneladora', 1150, 'Épicos', 'Otorga vida y daño de ataque.'),
(6660, 'Ceniza de Bami', 1000, 'Épicos', 'Quema a los enemigos cercanos infligiendo daño mágico.'),
(3802, 'Capítulo Perdido', 1200, 'Épicos', 'Otorga maná, poder de habilidad y restaura maná al subir de nivel.'),
(3916, 'Orbe del Olvido', 800, 'Épicos', 'El daño mágico aplica Heridas Graves.'),
(6670, 'Carcaj del Mediodía', 1300, 'Épicos', 'Otorga daño y velocidad de ataque.'),
(6690, 'Réctrice', 900, 'Épicos', 'Otorga daño de ataque y velocidad de movimiento.');

-- 9. OBJETOS BÁSICOS

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) VALUES 
(1004, 'Amuleto de las Hadas', 250, 'Básicos', 'Otorga regeneración de maná.'),
(1018, 'Capa de Agilidad', 600, 'Básicos', 'Otorga probabilidad de golpe crítico.'),
(1026, 'Vara Explosiva', 850, 'Básicos', 'Otorga una cantidad moderada de poder de habilidad.'),
(1027, 'Cristal de Zafiro', 300, 'Básicos', 'Otorga maná.'),
(1028, 'Cristal de Rubí', 400, 'Básicos', 'Otorga vida.'),
(1029, 'Armadura de Tela', 300, 'Básicos', 'Otorga armadura básica.'),
(1033, 'Manto de Anulación de Magia', 400, 'Básicos', 'Otorga resistencia mágica.'),
(1036, 'Espada Larga', 350, 'Básicos', 'Otorga daño de ataque.'),
(1037, 'Pico', 875, 'Básicos', 'Otorga daño de ataque moderado.'),
(1038, 'Espadón', 1300, 'Básicos', 'Otorga una gran cantidad de daño de ataque.'),
(1042, 'Daga', 300, 'Básicos', 'Otorga velocidad de ataque.'),
(1052, 'Libro Amplificador', 400, 'Básicos', 'Otorga poder de habilidad.'),
(1058, 'Vara Innecesariamente Grande', 1250, 'Básicos', 'Otorga una gran cantidad de poder de habilidad.'),
(3070, 'Lágrima de la Diosa', 400, 'Básicos', 'Acumula maná máximo al usar habilidades.'),
(2022, 'Mota Brillante', 250, 'Básicos', 'Otorga aceleración de habilidades.');

-- 3. LUCHADOR

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) VALUES 
(6692, 'Eclipse', 2800, 'Luchador', 'Otorga daño y aceleración. Golpear a un campeón con 2 ataques o habilidades te otorga un escudo.'),
(3004, 'Manamune', 2900, 'Luchador', 'Otorga daño de ataque y maná. Evoluciona a Muramana al acumular maná.'),
(3091, 'Al Filo de la Cordura', 2900, 'Luchador', 'Otorga velocidad de ataque y resistencia mágica. Tus ataques infligen daño mágico adicional.'),
(6662, 'Guantelete de Hielo', 2900, 'Luchador', 'Otorga armadura y vida. Tras usar una habilidad, tu siguiente ataque crea un campo ralentizador.'),
(223742, 'Placa del Hombre Muerto', 2900, 'Luchador', 'Otorga vida y armadura. Te da velocidad de movimiento al moverte, que se consume al atacar.'),
(3302, 'Hexplaca Experimental', 3000, 'Luchador', 'Otorga daño y vida. Usar tu definitiva te da velocidad de ataque y movimiento.'),
(6609, 'Sierraespada Quimpunk', 3000, 'Luchador', 'Otorga daño, vida y aceleración. Tus ataques aplican Heridas Graves (reduce curaciones).'),
(3071, 'Cuchilla Oscura', 3000, 'Luchador', 'Otorga daño y vida. Infligir daño físico a un campeón reduce su armadura.'),
(3181, 'Rompecascos', 3000, 'Luchador', 'Otorga daño y vida. Los ataques acumulan daño extra. Potencia a los súbditos de asedio.'),
(6672, 'Matakrakens', 3100, 'Luchador', 'Otorga daño y velocidad de ataque. Cada tercer ataque inflige daño físico adicional.'),
(3156, 'Fauces de Malmortius', 3100, 'Luchador', 'Otorga daño y resistencia mágica. Otorga un escudo mágico y omnisucción al tener poca vida.'),
(3161, 'Lanza de Shojin', 3100, 'Luchador', 'Otorga daño y vida. Tus habilidades básicas obtienen daño amplificado y mucha aceleración.'),
(6610, 'Cielo Desgarrado', 3100, 'Luchador', 'Otorga daño y vida. El primer ataque contra un campeón asesta un crítico garantizado y te cura.'),
(3153, 'Espada del Rey Arruinado', 3200, 'Luchador', 'Otorga daño y robo de vida. Tus ataques infligen daño basado en la vida actual del enemigo.'),
(3026, 'Ángel Guardián', 3200, 'Luchador', 'Otorga daño y armadura. Al recibir daño letal, revives con parte de tu vida y maná.'),
(3139, 'Cimitarra Mercurial', 3200, 'Luchador', 'Otorga daño y resistencia mágica. Su activa elimina todos los efectos de control de masas.'),
(3053, 'Guantelete de Sterak', 3200, 'Luchador', 'Otorga vida y tenacidad. Al recibir mucho daño, te otorga un escudo masivo.'),
(6631, 'Rompeavances', 3300, 'Luchador', 'Otorga daño y velocidad de ataque. Su activa inflige daño en área, ralentiza y te da velocidad.'),
(3074, 'Hidra Voraz', 3300, 'Luchador', 'Otorga daño y robo de vida. Tus ataques y habilidades infligen daño en área.'),
(6333, 'Danza de la Muerte', 3200, 'Luchador', 'Otorga daño y armadura. Pospone daño recibido y te cura al conseguir derribos.'),
(3748, 'Hidra Titánica', 3300, 'Luchador', 'Otorga vida y daño. Tus ataques infligen daño en área basado en tu vida máxima.'),
(2504, 'Cota Sangrienta del Soberano', 3300, 'Luchador', 'Otorga gran cantidad de vida y daño de ataque adicional en base a tu vida máxima.'),
(3078, 'Fuerza de la Trinidad', 3333, 'Luchador', 'Otorga múltiples estadísticas. Tu siguiente ataque tras usar una habilidad inflige daño extra.'),
(3072, 'La Sanguinaria', 3400, 'Luchador', 'Otorga mucho daño de ataque y robo de vida. Además, te otorga un escudo si te curas en exceso.'),
(3748, 'Hidra Titánica', 2900, 'Luchador', 'Otorga mucha vida y daño. Tus ataques infligen daño en área basado en tu vida máxima.');

-- 4 Asesino

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) VALUES 
(6695, 'Colmillo de Serpiente', 2500, 'Asesino', 'Otorga daño y letalidad. Tus ataques y habilidades reducen los escudos enemigos.'),
(6696, 'Arco Axiomático', 2750, 'Asesino', 'Otorga daño y letalidad. Participar en derribos reduce drásticamente el enfriamiento de tu definitiva.'),
(3179, 'Espada de la Penumbra', 2800, 'Asesino', 'Otorga daño y letalidad. Te permite detectar, revelar y destruir rápidamente centinelas ocultos.'),
(6697, 'Arrogancia', 2800, 'Asesino', 'Otorga daño y letalidad. Derribar campeones genera una estatua tuya y otorga daño de ataque permanente.'),
(3142, 'Espada Fantasma de Youmuu', 2800, 'Asesino', 'Otorga daño y letalidad. Su activa te otorga un gran impulso de velocidad de movimiento.'),
(6701, 'Oportunidad', 2850, 'Asesino', 'Otorga letalidad. Obtienes velocidad de movimiento adicional que decae tras entrar en combate.'),
(3004, 'Manamune', 2900, 'Asesino', 'Otorga daño de ataque y maná. Evoluciona a Muramana al acumular maná.'),
(3143, 'Cicloespada Voltaica', 3000, 'Asesino', 'Otorga daño y letalidad. Tus ataques cargados infligen daño extra y ralentizan al enemigo.'),
(3814, 'Filo de la Noche', 3000, 'Asesino', 'Otorga daño, letalidad y vida. Genera un escudo de hechizos que bloquea la siguiente habilidad.'),
(6676, 'El Coleccionista', 3000, 'Asesino', 'Otorga daño, crítico y letalidad. Ejecuta al instante a campeones con menos del 5% de vida.'),
(3071, 'Cuchilla Oscura', 3000, 'Asesino', 'Otorga daño y vida. Infligir daño físico a un campeón reduce su armadura de forma acumulativa.'),
(6609, 'Sierraespada Quimpunk', 3000, 'Asesino', 'Otorga daño, vida y aceleración. Tus ataques aplican Heridas Graves (reduce curaciones).'),
(6694, 'Rencor de Serylda', 3000, 'Asesino', 'Otorga daño y penetración de armadura. Tus habilidades dañinas ralentizan a los enemigos.'),
(3156, 'Fauces de Malmortius', 3100, 'Asesino', 'Otorga daño y resistencia mágica. Otorga un escudo mágico y omnisucción al tener poca vida.'),
(6698, 'Hidra Profana', 3200, 'Asesino', 'Otorga daño y letalidad. Tus ataques infligen daño en área. Su activa remata a enemigos con poca vida.'),
(3026, 'Ángel Guardián', 3200, 'Asesino', 'Otorga daño y armadura. Al recibir daño letal, revives con parte de tu vida y maná.'),
(3074, 'Hidra Voraz', 3300, 'Asesino', 'Otorga daño y robo de vida. Tus ataques infligen daño en área.');

-- 5. MAGO (Objetos de Poder de Habilidad)

INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) VALUES 
(3041, 'Ladrón de Almas de Mejai', 1500, 'Mago', 'Otorga poder de habilidad que aumenta permanentemente por cada asesinato o asistencia.'),
(4005, 'Mandato Imperial', 2400, 'Mago', 'Tus habilidades de inmovilización marcan a los enemigos para que tus aliados les inflijan daño adicional.'),
(6657, 'Vara de las Edades', 2600, 'Mago', 'Otorga vida, maná y poder de habilidad que aumentan con el paso del tiempo.'),
(3116, 'Cetro de Cristal de Rylai', 2600, 'Mago', 'Tus habilidades dañinas ralentizan a los enemigos.'),
(3152, 'Cinturón Cohete Hextech', 2650, 'Mago', 'Otorga un desplazamiento hacia adelante y lanza un abanico de misiles mágicos.'),
(3118, 'Malignidad', 2700, 'Mago', 'Otorga poder de habilidad. Tu definitiva crea una zona que reduce la resistencia mágica y daña a los enemigos.'),
(4628, 'Enfoque al Horizonte', 2700, 'Mago', 'Dañar a campeones a distancia o inmovilizarlos los revela y aumenta el daño que reciben.'),
(6655, 'Compañero de Luden', 2750, 'Mago', 'Tus habilidades disparan proyectiles adicionales a los enemigos cercanos.'),
(3137, 'Criptoflora', 2800, 'Mago', 'Otorga penetración mágica. Conseguir derribos crea una nova que cura a los aliados cercanos.'),
(3102, 'Velo de la Banshee', 2800, 'Mago', 'Otorga resistencia mágica y un escudo pasivo que bloquea la siguiente habilidad enemiga.'),
(3165, 'Morellonomicón', 2850, 'Mago', 'Otorga poder de habilidad. El daño mágico aplica Heridas Graves a los enemigos.'),
(3003, 'Báculo del Arcángel', 2900, 'Mago', 'Otorga poder de habilidad basado en tu maná máximo. Evoluciona a Abrazo del Serafín.'),
(3100, 'Maldición del Liche', 2900, 'Mago', 'Después de usar una habilidad, tu siguiente ataque básico inflige daño mágico adicional.'),
(3115, 'Diente de Nashor', 2900, 'Mago', 'Otorga velocidad de ataque y poder de habilidad. Tus ataques infligen daño mágico extra.'),
(4646, 'Sobrecarga Tormentosa', 2900, 'Mago', 'Infligir gran cantidad de daño a un campeón invoca un relámpago y te da velocidad de movimiento.'),
(4629, 'Impulso Cósmico', 3000, 'Mago', 'Dañar a campeones con habilidades te otorga una gran bonificación de velocidad de movimiento.'),
(3135, 'Bastón del Vacío', 3000, 'Mago', 'Otorga una cantidad masiva de penetración mágica para ignorar la resistencia enemiga.'),
(4633, 'Creagrietas', 3000, 'Mago', 'Otorga omnisucción y aumenta tu daño mágico en combates prolongados.'),
(6653, 'Tormento de Liandry', 3000, 'Mago', 'Tus habilidades queman a los enemigos a lo largo del tiempo según su vida máxima.'),
(4645, 'Llamasombría', 3200, 'Mago', 'Tu daño mágico y daño verdadero asestan golpes críticos a los enemigos con poca vida.'),
(3157, 'Reloj de Arena de Zhonya', 3250, 'Mago', 'Otorga armadura y poder de habilidad. Su activa te vuelve invulnerable temporalmente.'),
(3089, 'Sombrero Mortífero de Rabadon', 3500, 'Mago', 'Aumenta enormemente tu poder de habilidad total.'),
(3157, 'Reloj de Arena de Zhonya', 2800, 'Mago', 'Otorga armadura y poder de habilidad. Su activa te vuelve invulnerable temporalmente.');

-- 6. TIRADOR
INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) VALUES 
(3046, 'Bailarín Espectral', 2650, 'Tirador', 'Otorga velocidad de ataque, crítico y velocidad de movimiento. Atacar otorga fantasmal.'),
(3085, 'Huracán de Runaan', 2650, 'Tirador', 'Tus ataques disparan proyectiles adicionales a los enemigos cercanos.'),
(6675, 'Cuchilla Rauda de Navori', 2650, 'Tirador', 'Tus ataques reducen el enfriamiento de tus habilidades no definitivas.'),
(3094, 'Cañón de Fuego Rápido', 2650, 'Tirador', 'Aumenta periódicamente el alcance de tu próximo ataque básico y lo energiza.'),
(3087, 'Daga de Statikk', 2800, 'Tirador', 'Tus ataques cargados liberan un relámpago que rebota y daña a múltiples enemigos.'),
(3091, 'Al Filo de la Cordura', 2800, 'Tirador', 'Otorga velocidad de ataque y resistencia mágica. Tus ataques infligen daño mágico adicional.'),
(3004, 'Manamune', 2900, 'Tirador', 'Otorga daño de ataque y maná. Evoluciona a Muramana al acumular maná máximo.'),
(3115, 'Diente de Nashor', 2900, 'Tirador', 'Otorga velocidad de ataque y poder de habilidad. Tus ataques infligen daño mágico extra.'),
(3302, 'Terminus', 3000, 'Tirador', 'Otorga daño y velocidad de ataque. Tus ataques alternan entre darte penetración y defensas.'),
(3124, 'Espada de la Furia de Guinsoo', 3000, 'Tirador', 'Convierte la probabilidad de crítico en daño al impactar. Tus ataques aplican efectos adicionales.'),
(6676, 'El Coleccionista', 3000, 'Tirador', 'Otorga daño, crítico y letalidad. Ejecuta al instante a campeones con menos del 5% de vida.'),
(3036, 'Recuerdos de Lord Dominik', 3000, 'Tirador', 'Otorga daño de ataque y una gran cantidad de penetración de armadura.'),
(3033, 'Recordatorio Mortal', 3000, 'Tirador', 'Otorga daño y penetración de armadura. Tus ataques físicos aplican Heridas Graves.'),
(6673, 'Arcoescudo Inmortal', 3000, 'Tirador', 'Otorga daño y robo de vida. Al recibir daño letal, te otorga un escudo salvavidas.'),
(3508, 'Saqueador de Esencias', 3000, 'Tirador', 'Otorga daño, probabilidad de crítico y aceleración. Tus ataques restauran maná.'),
(6672, 'Matakrakens', 3100, 'Tirador', 'Otorga daño y velocidad de ataque. Cada tercer ataque inflige daño físico adicional.'),
(3153, 'Espada del Rey Arruinado', 3200, 'Tirador', 'Tus ataques infligen daño físico adicional basado en la vida actual del enemigo.'),
(3026, 'Ángel Guardián', 3200, 'Tirador', 'Otorga daño y armadura. Al recibir daño letal, revives con parte de tu vida y maná.'),
(3139, 'Cimitarra Mercurial', 3200, 'Tirador', 'Otorga daño y resistencia mágica. Su activa elimina todos los efectos de control de masas.'),
(3031, 'Filo del Infinito', 3400, 'Tirador', 'Otorga mucho daño de ataque y aumenta enormemente el daño de tus golpes críticos.'),
(3072, 'La Sanguinaria', 3400, 'Tirador', 'Otorga mucho daño y robo de vida. Te da un escudo permanente si te curas en exceso.');

-- 7. TANQUE
INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) VALUES 
(3065, 'Apariencia Espiritual', 2200, 'Tanque', 'Otorga resistencia mágica, vida y aumenta los efectos de curación y escudos recibidos.'),
(3068, 'Égida de Fuego Solar', 2300, 'Tanque', 'Otorga vida y armadura. Quema a los enemigos cercanos infligiendo daño mágico.'),
(3075, 'Cota de Espinas', 2300, 'Tanque', 'Otorga armadura y vida. Devuelve daño a los atacantes y aplica Heridas Graves.'),
(223110, 'Corazón de Hielo', 2400, 'Tanque', 'Otorga armadura y aceleración. Reduce la velocidad de ataque de los enemigos cercanos.'),
(223050, 'Convergencia de Zeke', 2450, 'Tanque', 'Otorga armadura y maná. Tras usar tu definitiva, quemas y ralentizas a los enemigos cercanos.'),
(226662, 'Guantelete de Hielo', 2500, 'Tanque', 'Otorga armadura, vida y aceleración. Tras usar una habilidad, tu siguiente ataque crea un campo ralentizador.'),
(223109, 'Promesa del Caballero', 2650, 'Tanque', 'Otorga vida y aceleración. Te vinculas a un aliado y absorbes parte del daño que este recibe.'),
(8020, 'Mascara Abisal', 2700, 'Tanque', 'Otorga resistencia mágica, vida y reduce la resistencia mágica de los enemigos cercanos.'),
(3143, 'Presagio de Randuin', 2700, 'Tanque', 'Otorga vida y armadura. Su activa ralentiza a los enemigos cercanos y reduce el daño de los críticos.'),
(6664, 'Resplandor del Vacio', 2800, 'Tanque', 'Otorga vida y resistencia mágica. Quema a los enemigos cercanos infligiendo daño mágico y explotan causando daño en área.'),
(3748, 'Hidra Titánica', 2900, 'Tanque', 'Otorga mucha vida y daño. Tus ataques infligen daño en área basado en tu vida máxima.'),
(3742, 'Placa del Hombre Muerto', 2900, 'Tanque', 'Otorga vida y armadura. Te da velocidad de movimiento al moverte, que se consume al atacar.'),
(223084, 'Corazón de Acero', 3000, 'Tanque', 'Otorga mucha vida. Tus ataques contra campeones acumulan vida permanente.'),
(3083, 'Armadura de Warmog', 3100, 'Tanque', 'Otorga mucha vida y regeneración. Te cura rápidamente si no has recibido daño recientemente.');

-- 8. SOPORTE
INSERT INTO OBJETO (ID_Objeto, Nombre_Objeto, Costo_Oro, Categoria, Descripcion_Efecto) VALUES 
(3190, 'Relicario de los Solari de Hierro', 2200, 'Soporte', 'Otorga un escudo a los aliados cercanos.'),
(3065, 'Apariencia Espiritual', 2200, 'Soporte', 'Aumenta la curación y escudos recibidos.'),
(3068, 'Égida de Fuego Solar', 2200, 'Soporte', 'Inflige daño mágico a enemigos cercanos.'),
(223109, 'Promesa del Caballero', 2200, 'Soporte', 'Redirige parte del daño de un aliado hacia ti.'),
(223050, 'Convergencia de Zeke', 2200, 'Soporte', 'Potencia los ataques de un aliado tras usar tu definitiva.'),
(8020, 'Mascara Abisal', 2200, 'Soporte', 'Reduce la resistencia mágica de enemigos cercanos.'),
(222065, 'Canto de Guerra de Shurelya', 2250, 'Soporte', 'Otorga velocidad de movimiento a ti y tus aliados.'),
(3504, 'Pebetero Ardiente', 2250, 'Soporte', 'Otorga velocidad de ataque al curar o proteger aliados.'),
(226617, 'Renovador de Piedra Lunar', 2300, 'Soporte', 'Cura aliados cercanos al usar habilidades.'),
(3222, 'Benedicion de Mikael', 2300, 'Soporte', 'Elimina efectos de control de masas de aliados.'),
(4005, 'Mandato Imperial', 2300, 'Soporte', 'Tus habilidades de inmovilización marcan enemigos para daño extra.'),
(223742, 'Placa del Hombre Muerto', 2300, 'Soporte', 'Otorga velocidad y armadura al moverte.'),
(223110, 'Corazón de Hielo', 2400, 'Soporte', 'Reduce la velocidad de ataque de enemigos cercanos.'),
(226662, 'Guantelete de Hielo', 2500, 'Soporte', 'Ralentiza al atacar tras usar habilidades.'),
(3165, 'Morellonomicón', 2850, 'Soporte', 'Otorga poder de habilidad y 40% de Heridas Graves durante 3 segundos');

-- 1. Crear tabla de Hechizos
CREATE TABLE IF NOT EXISTS HECHIZO (
    ID_Hechizo VARCHAR(50) PRIMARY KEY,
    Nombre VARCHAR(50),
    Descripcion TEXT,
    Enfriamiento INT
);

-- 2. Insertar los hechizos vistos en imagen_6.jpg
INSERT INTO HECHIZO (ID_Hechizo, Nombre, Descripcion, Enfriamiento) VALUES 
('SummonerHeal', 'Curación', 'Restaura vida y otorga velocidad de movimiento a ti y al campeón aliado objetivo.', 240),
('SummonerHaste', 'Fantasma', 'Te otorga velocidad de movimiento y te permite atravesar unidades.', 210),
('SummonerSmite', 'Castigo', 'Inflige daño verdadero a monstruos épicos, grandes o súbditos.', 90),
('SummonerBarrier', 'Barrera', 'Te otorga un escudo que absorbe daño durante 2 segundos.', 180),
('SummonerExhaust', 'Extenuación', 'Ralentiza al campeón enemigo y reduce el daño que inflige.', 210),
('SummonerMana', 'Claridad', 'Restaura un porcentaje de tu maná máximo.', 240),
('SummonerSnowball', 'Marca', 'Lanza una bola de nieve en línea recta para marcar a un enemigo.', 80),
('SummonerFlash', 'Destello', 'Te teletransporta una corta distancia hacia el cursor.', 300),
('SummonerTeleport', 'Teleportación', 'Te teletransporta a una torreta, súbdito o centinela aliado.', 360),
('SummonerDot', 'Ignición', 'Prende fuego a un enemigo, infligiendo daño verdadero y aplicando Heridas Graves.', 180),
('SummonerBoost', 'Purificación', 'Elimina todos los efectos de control de masas y reduce la duración de los nuevos.', 210);