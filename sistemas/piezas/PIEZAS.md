# Piezas probadas (Minecraft 26.4 en Soulshale, 19 dic 2026)

Funcionan en ESTE servidor: se cargaron sin un solo error. Úsalas como base y copia su sintaxis en vez de escribirla de memoria.
El datapack completo está en /piezas/probado: cópialo y cambia lo que necesites. Los nombres «ecd_…» son ejemplos.

| Necesitas | Pieza | Archivo |
|---|---|---|
| Algo cada segundo | `schedule function ecd:bucle 1s replace` al final de bucle y en cargar | cargar, bucle |
| Comando de chat «!premio» | objetivo `trigger` + `scoreboard players enable @a premio` en el bucle + `execute as @a[scores={premio=1..}]` y volver a 0 | bucle, premio |
| Enfriamiento por jugador | marcador dummy que el bucle baja 1 por segundo; `execute if/unless score @s ecd_espera matches 1..` | bucle, premio |
| Contar lo que hace la gente | `minecraft.killed:minecraft.zombie`, `minecraft.mined:minecraft.stone`, `minecraft.custom:minecraft.jump`, `deathCount` | cargar |
| Dinero o puntos | marcador dummy con nombre visible `"Monedas"` | cargar, dar |
| Premio con objeto especial | `give @s minecraft:iron_pickaxe[minecraft:enchantments={"minecraft:efficiency":2},minecraft:custom_name={"text":"…","italic":false}] 1` | dar |
| Progreso sin spam | `title @s actionbar [{"text":"…"},{"score":{"name":"@s","objective":"…"}}]` | dar |
| Sonido de logro | `playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1` | dar |
| Primera vez que entra | `execute as @a[tag=!ecd_visto] run function …` y dentro `tag @s add ecd_visto` | bucle, bienvenida |
| Según el bioma | `execute as @a at @s if biome ~ ~ ~ minecraft:desert run …` | bucle |
| Cuenta atrás de evento | `bossbar add` / `set … max|value|color|players|visible` | cargar, evento |
| Equipos | `team add ecd_rojo {"text":"Rojos"}`, `team modify … color red`, `team join` | cargar, evento |
| Al comer / usar algo | logro con `"trigger": "minecraft:consume_item"` y `"rewards":{"function":…}`; la función hace `advancement revoke @s only …` para que se repita | advancement/comer.json, comer |

Ojo con 26.4: las reglas del juego van en snake_case; un logro con condición de jugador abreviada NO carga (rompió el
arranque el 19 dic). Si necesitas un logro distinto, copia el formato de uno vanilla de /vanilla.
