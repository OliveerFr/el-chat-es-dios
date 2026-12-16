# EL CHAT ES DIOS · Java 1.21.11

## Sistema de trabajos de OliveerF

Escribe `/trigger ecd_oficio set 1` y sustituye el número por el oficio elegido. Usa `/trigger ecd_nivel` para consultar el oficio, nivel, XP hacia el siguiente nivel y avance del bonus. Sin oficio muestra la ayuda. Espera un segundo tras entrar o cambiar. Solo hay un oficio activo y cada uno conserva su progreso individual.

| Número | Trabajo | Actividad | XP | Bonus |
|---|---|---|---|---|
| 1 | Minero | Menas normales y profundas, oro y cuarzo del Nether, escombros ancestrales | 2 | Antorchas |
| 2 | Leñador | Troncos sin pelar y tallos del Nether | 1 | Polvo de hueso para los brotes |
| 3 | Granjero | Trigo, zanahorias, patatas, remolachas, verrugas del Nether, cacao, sandías y calabazas | 1 | Polvo de hueso para los cultivos |
| 4 | Cazador | Bajas de monstruos como zombis, esqueletos, creepers, arañas y saqueadores | 4 | Flechas |

Cada 24 XP recibes tantas unidades como niveles tengas, hasta cinco. Empiezas en nivel 1. Los ascensos cuestan 40, 80, 140, 220 y luego 320 XP por nivel. Desde el ascenso al 6 ganas también una esmeralda por ascenso. Se conserva el sobrante.

Se cuentan estadísticas de rotura y bajas atribuidas al jugador, hasta 12 XP por segundo de juego. No distinguen bloques colocados ni madurez del cultivo. Las cosechas automáticas sin rotura del jugador no cuentan. Las acciones del segundo del cambio se liquidan con el oficio anterior.

## Élitras de Julito_0328

Cada jugador recibe un par una sola vez al conectarse o en el primer pulso tras instalar el sistema. Con el inventario lleno, deja un hueco y espera un segundo. Equípalas en el pecho y pulsa salto en plena caída para planear. Tienen desgaste normal y no incluyen cohetes.

Cada cinco bonus de cualquier oficio desbloqueas un recambio. Usa `/trigger ecd_alas` para consultar el progreso o recibirlo si ya está listo y has perdido o roto las élitras. Deja un hueco y repite el comando si no caben. Las rotas se conservan. Se comprueban el pecho, la mano secundaria, la barra rápida y el inventario principal. Las guardadas en contenedores no cuentan. Solo se guarda un recambio y el progreso vuelve a cero al recibirlo.

## Funciones en ecd

- `cargar` crea objetivos sin borrar puntuaciones y programa el primer pulso al cargar.
- `pulso` procesa a cada jugador conectado y se programa de nuevo a los 20 ticks.
- `inicio` prepara los cuatro perfiles y enseña los comandos una vez.
- `jugador` ordena el recuento, las solicitudes y la reactivación de los tres triggers y la entrega inicial de élitras.
- `contar` suma las estadísticas del oficio activo y vacía todos los contadores de actividad. Contiene la lista exacta de bloques y criaturas.
- `ganar` aplica los pesos y el límite, suma XP, comprueba ascensos y bonus y guarda el perfil.
- `elegir` recupera el perfil seleccionado y muestra su ficha.
- `meta` fija el coste del próximo nivel según el nivel actual.
- `ficha` muestra el progreso o la ayuda inicial.
- `subir` descuenta la meta, aumenta el nivel, actualiza el coste y anuncia el ascenso con su posible esmeralda.
- `bonus` descuenta 24 puntos del contador de bonus y entrega los materiales y suma un bonus para el recambio si hay progreso pendiente.
- `entregar` busca un hueco libre y avisa si falta espacio. El valor -1 de ecd_vale indica entrega inicial pendiente con aviso enviado.
- `alas` entrega un par sin cambiar el equipo, reinicia el contador y explica el planeo y el recambio.
- `vale` pasa el contador de 5 a 6 para marcar el recambio disponible y avisar una sola vez.
- `recuperar` muestra el avance o solicita la entrega si hay un recambio disponible y no se llevan élitras utilizables.

## Represalia de OliveerF

Si OliveerF recibe daño de una flecha disparada por un esqueleto, el esqueleto que disparó muere al instante. Solo se activa con esa combinación exacta de jugador, proyectil y atacante; no afecta a otros jugadores ni criaturas y no da progreso ni premios.

- `represalia.json` detecta el daño exacto y llama a la represalia.
- `represalia` comprueba de nuevo a OliveerF, marca al atacante exacto tras `on attacker`, lo mata y revoca el avance para que pueda repetirse.

## Tablón de misiones de Julito_0328

Escribe `!misiones` para ver el encargo actual en la barra de acción. Hay tres encargos que van rotando: diamantes, esmeraldas y escombros ancestrales; oro, amatista y conchas; o esmeraldas, lapislázuli y un corazón del mar. Cada uno pide cantidades concretas.

El progreso cuenta los objetos que recoges desde que aparece el encargo y se conserva aunque cierres el juego. Cuando completas las cantidades, guarda los objetos en tu inventario y vuelve a usar `!misiones`: se retiran solo las cantidades pedidas y recibes 8 puntos de experiencia y objetos útiles. La recompensa crece en hitos pequeños (zanahorias doradas, una perla de Ender y después una esmeralda), para que el tablón ayude sin inundar el mundo de riquezas.

- `mision_iniciar` crea el primer encargo y registra el punto de partida de cada jugador.
- `misiones` muestra el encargo y reinicia la solicitud del chat.
- `mision_una`, `mision_dos` y `mision_tres` cuentan recogidas, enseñan el avance y comprueban la entrega.
- `mision_entregar` retira los objetos, paga la recompensa y rota al siguiente encargo.
