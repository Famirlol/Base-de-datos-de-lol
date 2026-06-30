// ==========================================
// 1. NAVEGACIÓN Y MENÚ
// ==========================================

function cambiarPestana(idPestana) {
    const pestañas = document.querySelectorAll('.tab-content');
    pestañas.forEach(pestaña => pestaña.classList.remove('active'));
    document.getElementById(idPestana).classList.add('active');

    if (idPestana === 'campeones') {
        cargarCampeonesDesdeBD();
    } else if (idPestana === 'runas') {
        cargarRunasDesdeBD();
    } else if (idPestana === 'items') {
        cargarItemsDesdeBD();
    } else if (idPestana === 'summoners') {
        cargarHechizosDesdeBD();
    } else {
        volverListaCampeones();
    }
}
// ==========================================
// 2. CONEXIONES CON LA BASE DE DATOS (API)
// ==========================================

async function cargarCampeonesDesdeBD() {
    try {
        const respuesta = await fetch('/api/campeones');
        const campeonesBD = await respuesta.json(); 
        
        const contenedor = document.getElementById('champion-list');
        contenedor.innerHTML = ''; 

        campeonesBD.forEach(campeon => {
            // 1. Limpiamos el nombre (quitamos espacios y apóstrofes)
            let nombreRiot = campeon.nombre.replace(/['. ]/g, "");
            
// 2. Excepciones oficiales de Riot (Adaptadas al español)
            const excepciones = {
                "Wukong": "MonkeyKing", "RenataGlasc": "Renata", "BelVeth": "Belveth",
                "ChoGath": "Chogath", "KaiSa": "Kaisa", "KhaZix": "Khazix",
                "LeBlanc": "Leblanc", "VelKoz": "Velkoz", "Nunu&Willump": "Nunu",
                "NunuyWillump": "Nunu", "MaestroYi": "MasterYi", "Bardo": "Bard", "Locke": "Locke" // <-- Nuevos añadidos
            };

            if (excepciones[nombreRiot]) {
                nombreRiot = excepciones[nombreRiot];
            }

            const card = document.createElement('div');
            card.className = 'champion-card';
            
            // Usamos Data Dragon (He actualizado la versión a la 16.11.1 que extrajiste)
            card.innerHTML = `
                <img src="https://ddragon.leagueoflegends.com/cdn/16.11.1/img/champion/${nombreRiot}.png" alt="${campeon.nombre}">
                <span>${campeon.nombre}</span>
                <p style="font-size: 10px; color: #888;">${campeon.titulo}</p>
            `;
            
            card.onclick = () => verDetalleCampeon(campeon.nombre);
            contenedor.appendChild(card);
        });

    } catch (error) {
        console.error("Error al conectar con la base de datos:", error);
    }
}

async function verDetalleCampeon(nombreCampeon) {
    document.getElementById('champion-list').classList.add('hidden');
    document.getElementById('champion-details').classList.remove('hidden');
    document.getElementById('champ-name').innerText = `Detalles de ${nombreCampeon}`;

    try {
        const respuesta = await fetch(`/api/campeon/${nombreCampeon}`);
        const datos = await respuesta.json();

// Inyectar habilidades con su descripción y formato
        const ulHabilidades = document.getElementById('champ-abilities');
        ulHabilidades.innerHTML = ''; // Limpiamos la lista previa
        
        if (datos.habilidades.length === 0) {
            ulHabilidades.innerHTML = '<li style="color: #888;">No hay habilidades registradas.</li>';
        } else {
            datos.habilidades.forEach(h => {
                const li = document.createElement('li');
                li.style.marginBottom = '10px'; // Un poco de espacio entre habilidades
                li.innerHTML = `<strong style="color: #c8aa6e;">[${h.tecla}] ${h.nombre}:</strong> ${h.descripcion}`;
                ulHabilidades.appendChild(li);
            });
        }
        llenarLista('champ-counters', datos.counters);
        
        // ¡NUEVO! Ahora recibe la lista de "Le gana a"
        llenarLista('champ-strong', datos.le_gana);

    } catch (error) {
        console.error("Error al cargar detalles del campeón:", error);
    }
}

// ==========================================
// 3. FUNCIONES AUXILIARES (UI)
// ==========================================

function volverListaCampeones() {
    const championDetails = document.getElementById('champion-details');
    const championList = document.getElementById('champion-list');
    
    if(championDetails && championList) {
        championDetails.classList.add('hidden');
        championList.classList.remove('hidden');
    }
}

function llenarLista(idElementoHTML, arrayDatos) {
    const lista = document.getElementById(idElementoHTML);
    if (!lista) return;

    lista.innerHTML = ''; 
    
    if (!arrayDatos || arrayDatos.length === 0) {
        const li = document.createElement('li');
        li.innerText = "No hay datos registrados.";
        li.style.color = "#888";
        lista.appendChild(li);
        return;
    }

    arrayDatos.forEach(item => {
        const li = document.createElement('li');
        li.innerText = item;
        lista.appendChild(li);
    });
}

// ==========================================
// 4. SECCIÓN DE RUNAS
// ==========================================

async function cargarRunasDesdeBD() {
    try {
        const respuesta = await fetch('/api/runas');
        const runasBD = await respuesta.json();
        
        const contenedor = document.getElementById('runes-list');
        contenedor.innerHTML = '';

        // El secreto de Riot: Inspiración se llama "Whimsy" internamente
        const iconosArboles = {
            "Precisión": "7201_Precision.png",
            "Dominación": "7200_Domination.png",
            "Brujería": "7202_Sorcery.png",
            "Valor": "7204_Resolve.png",
            "Inspiración": "7203_Whimsy.png", 
            "Inspiracion": "7203_Whimsy.png" // Por si acaso no tiene tilde
        };

        runasBD.forEach(arbol => {
            const card = document.createElement('div');
            card.className = 'rune-tree-card';
            
            const nombreIcono = iconosArboles[arbol.nombre] || "7201_Precision.png";
            const urlImagen = `https://ddragon.leagueoflegends.com/cdn/img/perk-images/Styles/${nombreIcono}`;

            card.innerHTML = `
                <img src="${urlImagen}" alt="${arbol.nombre}">
                <h3>${arbol.nombre}</h3>
                <p>${arbol.descripcion}</p>
            `;
            
            // Le agregamos el evento de clic a la tarjeta
            card.onclick = () => verDetalleRuna(arbol.nombre);
            
            contenedor.appendChild(card);
        });
    } catch (error) {
        console.error("Error al cargar runas:", error);
    }
}

// Función asíncrona para buscar y mostrar las runas de un árbol
async function verDetalleRuna(nombreArbol) {
    const listaRunas = document.getElementById('runes-list');
    const detallesRuna = document.getElementById('rune-details');
    
    listaRunas.classList.add('hidden');
    detallesRuna.classList.remove('hidden');
    document.getElementById('rune-tree-name').innerText = `Runas de ${nombreArbol}`;

    try {
        const respuesta = await fetch(`/api/runa/${nombreArbol}`);
        const datosRunas = await respuesta.json();

        // Limpiamos AMBAS columnas
        const contenedorPrimarias = document.getElementById('primary-runes-list');
        const contenedorSecundarias = document.getElementById('secondary-runes-list');
        contenedorPrimarias.innerHTML = '';
        contenedorSecundarias.innerHTML = '';

        if (datosRunas.length === 0) {
            contenedorPrimarias.innerHTML = '<p style="color: #888;">No hay runas registradas.</p>';
            return;
        }

// Diccionario unificado: Dominación + Precisión
        const imagenesRunas = {
            // --- DOMINACIÓN ---
            "Electrocutar": "Styles/Domination/Electrocute/Electrocute.png",
            "Cosecha Oscura": "Styles/Domination/DarkHarvest/DarkHarvest.png",
            "Depredador": "Styles/Domination/Predator/Predator.png",
            "Lluvia de Espadas": "Styles/Domination/HailOfBlades/HailOfBlades.png",
            "Golpe Bajo": "Styles/Domination/CheapShot/CheapShot.png",
            "Sabor a Sangre": "Styles/Domination/TasteOfBlood/GreenTerror_TasteOfBlood.png",
            "Impacto Repentino": "Styles/Domination/SuddenImpact/SuddenImpact.png",
            "Centinela Zombi": "Styles/Domination/ZombieWard/ZombieWard.png",
            "Poro Fantasmal": "Styles/Domination/GhostPoro/GhostPoro.png",
            "Coleccionista de Ojos": "Styles/Domination/EyeballCollection/EyeballCollection.png",
            "Cazador Tesorero": "Styles/Domination/TreasureHunter/TreasureHunter.png",
            "Cazador Incesante": "Styles/Domination/RelentlessHunter/RelentlessHunter.png",
            "Cazador Ingenioso": "Styles/Domination/IngeniousHunter/IngeniousHunter.png",
            "Cazador Definitivo": "Styles/Domination/UltimateHunter/UltimateHunter.png",

            // --- PRECISIÓN ---
            "Ataque Intensificado": "Styles/Precision/PressTheAttack/PressTheAttack.png",
            "Pies Veloces": "Styles/Precision/FleetFootwork/FleetFootwork.png",
            "Conquistador": "Styles/Precision/Conqueror/Conqueror.png",
            "Cadencia Letal": "Styles/Precision/LethalTempo/LethalTempoTemp.png", // <--- NUEVA RUNA
            "Supercuración": "Styles/Precision/Overheal.png",
            "Triunfo": "Styles/Precision/Triumph.png",
            "Claridad Mental": "Styles/Precision/PresenceOfMind/PresenceOfMind.png",
            "Leyenda: Presteza": "Styles/Precision/LegendAlacrity/LegendAlacrity.png",
            "Leyenda: Tenacidad": "Styles/Precision/LegendTenacity/LegendTenacity.png",
            "Leyenda: Linaje": "Styles/Precision/LegendBloodline/LegendBloodline.png",
            "Golpe de Gracia": "Styles/Precision/CoupDeGrace/CoupDeGrace.png",
            "Derribado": "Styles/Precision/CutDown/CutDown.png",
            "Último Esfuerzo": "Styles/Sorcery/LastStand/LastStand.png", // Con tilde
            "Ultimo Esfuerzo": "Styles/Sorcery/LastStand/LastStand.png",  // Sin tilde (Respaldo)

            // --- BRUJERÍA ---
            "Cometa Arcano": "Styles/Sorcery/ArcaneComet/ArcaneComet.png",
            "Invocar a Aery": "Styles/Sorcery/SummonAery/SummonAery.png",
            "Fase Veloz": "Styles/Sorcery/PhaseRush/PhaseRush.png",
            "Arcanista Axiomático": "Styles/Sorcery/TheUltimateHat/TheUltimateHat.png", // <--- EL NOMBRE INTERNO REAL
            "Orbe Anulador": "Styles/Sorcery/NullifyingOrb/Pokeshield.png",
            "Banda de Maná": "Styles/Sorcery/ManaflowBand/ManaflowBand.png",
            "Capa del Nimbo": "Styles/Sorcery/NimbusCloak/6361.png",
            "Trascendencia": "Styles/Sorcery/Transcendence/Transcendence.png",
            "Celeridad": "Styles/Sorcery/Celerity/CelerityTemp.png",
            "Concentración Absoluta": "Styles/Sorcery/AbsoluteFocus/AbsoluteFocus.png",
            "Quemadura": "Styles/Sorcery/Scorch/Scorch.png",
            "Caminar sobre el Agua": "Styles/Sorcery/Waterwalking/Waterwalking.png",
            "Se avecina Tormenta": "Styles/Sorcery/GatheringStorm/GatheringStorm.png",

            // --- VALOR ---
            "Garras del Inmortal": "Styles/Resolve/GraspOfTheUndying/GraspOfTheUndying.png",
            "Reverberación": "Styles/Resolve/VeteranAftershock/VeteranAftershock.png",
            "Protector": "Styles/Resolve/Guardian/Guardian.png",
            "Demolición": "Styles/Resolve/Demolish/Demolish.png",
            "Fuente de Vida": "Styles/Resolve/FontOfLife/FontOfLife.png",
            "Golpe de Escudo": "Styles/Resolve/MirrorShell/MirrorShell.png", // El nombre interno secreto de Riot
            "Acondicionamiento": "Styles/Resolve/Conditioning/Conditioning.png",
            "Fuerzas Renovadas": "Styles/Resolve/SecondWind/SecondWind.png",
            "Coraza Ósea": "Styles/Resolve/BonePlating/BonePlating.png",
            "Sobrecrecimiento": "Styles/Resolve/Overgrowth/Overgrowth.png",
            "Revitalizar": "Styles/Resolve/Revitalize/Revitalize.png",
            "Inquebrantable": "Styles/Sorcery/Unflinching/Unflinching.png",

            // --- INSPIRACIÓN ---
            "Aumento Glacial": "Styles/Inspiration/GlacialAugment/GlacialAugment.png",
            "Libro de Hechizos Abierto": "Styles/Inspiration/UnsealedSpellbook/UnsealedSpellbook.png",
            "Primer Golpe": "Styles/Inspiration/FirstStrike/FirstStrike.png",
            "Destello Hextech": "Styles/Inspiration/HextechFlashtraption/HextechFlashtraption.png",
            "Calzado Mágico": "Styles/Inspiration/MagicalFootwear/MagicalFootwear.png",
            "Momento Oportuno": "Styles/Inspiration/PerfectTiming/PerfectTiming.png",
            "Mercado del Futuro": "Styles/Inspiration/FuturesMarket/FuturesMarket.png",
            "Desmaterializador de Súbditos": "Styles/Inspiration/MinionDematerializer/MinionDematerializer.png",
            "Entrega de Galletas": "Styles/Inspiration/BiscuitDelivery/BiscuitDelivery.png",
            "Perspicacia Cósmica": "Styles/Inspiration/CosmicInsight/CosmicInsight.png",
            "Velocidad de Aproximación": "Styles/Resolve/ApproachVelocity/ApproachVelocity.png",
            "Velocidad de Acercamiento": "Styles/Resolve/ApproachVelocity/ApproachVelocity.png",
            "Tónico de Distorsión Temporal": "Styles/Inspiration/TimeWarpTonic/TimeWarpTonic.png"
        };

        datosRunas.forEach(r => {
            const rutaIcono = imagenesRunas[r.nombre] || "Styles/RunesIcon.png"; 
            const urlImagen = `https://ddragon.leagueoflegends.com/cdn/img/perk-images/${rutaIcono}`;

            const div = document.createElement('div');
            div.className = 'individual-rune-card';
            div.innerHTML = `
                <img src="${urlImagen}" alt="${r.nombre}">
                <div class="rune-info">
                    <span class="rune-tag">${r.tipo}</span>
                    <h5>${r.nombre}</h5>
                    <p>${r.efecto}</p>
                </div>
            `;
            
            // Mandamos la runa a la izquierda o derecha dependiendo de su Tipo
            if (r.tipo === 'Clave') {
                contenedorPrimarias.appendChild(div);
            } else {
                contenedorSecundarias.appendChild(div);
            }
        });

    } catch (error) {
        console.error("Error al cargar detalles de la runa:", error);
    }
}

// ==========================================
// 5. SECCIÓN DE ITEMS
// ==========================================

async function cargarItemsDesdeBD() {
    try {
        const respuesta = await fetch('/api/items');
        const itemsBD = await respuesta.json();
        
        const contenedor = document.getElementById('items-list');
        contenedor.innerHTML = '';

        const itemsClasificados = {};
        itemsBD.forEach(item => {
            if (!itemsClasificados[item.categoria]) {
                itemsClasificados[item.categoria] = [];
            }
            itemsClasificados[item.categoria].push(item);
        });

        const ordenDeseado = [
            "Iniciales y Consumibles",
            "Botas",
            "Básicos",
            "Épicos",
            "Luchador",
            "Asesino",
            "Mago",
            "Tirador",
            "Tanque",
            "Soporte"
        ];

        ordenDeseado.forEach(categoria => {
            if (itemsClasificados[categoria] && itemsClasificados[categoria].length > 0) {
                
                const titulo = document.createElement('h3');
                titulo.innerText = categoria;
                titulo.style.color = '#c8aa6e';
                titulo.style.borderBottom = '1px solid #333';
                titulo.style.paddingBottom = '10px';
                titulo.style.marginTop = '40px';
                titulo.style.marginBottom = '20px';
                titulo.style.textTransform = 'uppercase';
                titulo.style.letterSpacing = '2px';
                contenedor.appendChild(titulo);

                const grid = document.createElement('div');
                grid.className = 'items-grid';

                itemsClasificados[categoria].forEach(item => {
                    const card = document.createElement('div');
                    card.className = 'item-card';
                    
                    const urlImagen = `https://ddragon.leagueoflegends.com/cdn/16.13.1/img/item/${item.id}.png`;

                    card.innerHTML = `
                        <img src="${urlImagen}" alt="${item.nombre}" onerror="this.src='https://ddragon.leagueoflegends.com/cdn/16.13.1/img/item/3340.png'">
                        <h4>${item.nombre}</h4>
                        <div class="item-cost">${item.costo}</div>
                        <p class="item-desc">${item.descripcion}</p>
                    `;
                    
                    grid.appendChild(card);
                });

                contenedor.appendChild(grid);
            }
        });
    } catch (error) {
        console.error("Error al cargar items:", error);
    }
}

// ==========================================
// 6. SECCIÓN DE SUMMONERS
// ==========================================

async function cargarHechizosDesdeBD() {
    try {
        const respuesta = await fetch('/api/hechizos');
        const hechizosBD = await respuesta.json();
        
        const contenedor = document.getElementById('summoners-list'); // Debe coincidir con tu ID en HTML
        contenedor.innerHTML = '<h2>Hechizos de Invocador</h2><div class="items-grid"></div>';
        const grid = contenedor.querySelector('.items-grid');

        hechizosBD.forEach(h => {
            const card = document.createElement('div');
            card.className = 'item-card'; // Reutilizamos el estilo de items para consistencia
            
            // URL oficial de Data Dragon para hechizos
            const urlImagen = `https://ddragon.leagueoflegends.com/cdn/16.13.1/img/spell/${h.id}.png`;

            card.innerHTML = `
                <img src="${urlImagen}" alt="${h.nombre}">
                <h4>${h.nombre}</h4>
                <p style="font-size: 12px; color: #888;">Enfriamiento: ${h.enfriamiento}s</p>
                <p class="item-desc">${h.descripcion}</p>
            `;
            grid.appendChild(card);
        });
    } catch (error) {
        console.error("Error al cargar hechizos:", error);
    }
}

function volverListaRunas() {
    document.getElementById('rune-details').classList.add('hidden');
    document.getElementById('runes-list').classList.remove('hidden');
}
