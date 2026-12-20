scoreboard players add #reloj ecd_seg 1
scoreboard players enable @a premio
execute as @a[scores={premio=1..}] run function ecd:premio
scoreboard players remove @a[scores={ecd_espera=1..}] ecd_espera 1
execute as @a[tag=!ecd_visto] run function ecd:bienvenida
execute as @a at @s if biome ~ ~ ~ minecraft:desert run title @s actionbar {"text":"Hace calor aquí","color":"gold"}
schedule function ecd:bucle 1s replace
