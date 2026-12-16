execute unless score @s ecd_activo matches 0..4 run function ecd:inicio
execute unless score @s ecd_mision matches 1..3 run function ecd:mision_iniciar
execute if score @s trabajo matches 1..4 run scoreboard players operation @s ecd_oficio = @s trabajo
execute if score @s nivel matches 1.. run scoreboard players set @s ecd_nivel 1
execute if score @s alas matches 1.. run scoreboard players set @s ecd_alas 1
execute if score @s misiones matches 1.. run scoreboard players set @s ecd_misiones 1
scoreboard players set @s ecd_lote 0
function ecd:contar
execute if score @s ecd_lote matches 1.. run function ecd:ganar
execute if score @s ecd_oficio matches 1..4 run function ecd:elegir
execute unless score @s ecd_oficio matches 0..4 if score @s ecd_oficio = @s ecd_oficio run tellraw @s [{"text": "Oficios · ", "color": "gold"}, {"text": "/trigger ecd_oficio set 1", "color": "white"}, {"text": "  (1 Minero · 2 Leñador · 3 Granjero · 4 Cazador)  |  /trigger ecd_nivel", "color": "white"}]
execute if score @s ecd_nivel matches 1.. unless score @s ecd_oficio matches 1..4 run function ecd:ficha
scoreboard players set @s ecd_oficio 0
scoreboard players enable @s ecd_oficio
scoreboard players set @s trabajo 0
scoreboard players enable @s trabajo
scoreboard players set @s ecd_nivel 0
scoreboard players enable @s ecd_nivel
scoreboard players set @s nivel 0
scoreboard players enable @s nivel
execute unless score @s ecd_vale matches 0.. unless entity @s[nbt={Health:0.0f}] run function ecd:entregar
execute if score @s ecd_alas matches 1.. if score @s ecd_vale matches 0.. unless entity @s[nbt={Health:0.0f}] run function ecd:recuperar
execute if score @s ecd_misiones matches 1.. unless entity @s[nbt={Health:0.0f}] run function ecd:misiones
scoreboard players set @s ecd_alas 0
scoreboard players enable @s ecd_alas
scoreboard players set @s alas 0
scoreboard players enable @s alas
