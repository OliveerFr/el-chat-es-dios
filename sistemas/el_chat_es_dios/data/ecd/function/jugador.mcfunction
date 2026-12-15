execute unless score @s ecd_activo matches 0..4 run function ecd:inicio
scoreboard players set @s ecd_lote 0
function ecd:contar
execute if score @s ecd_lote matches 1.. run function ecd:ganar
execute if score @s ecd_oficio matches 1..4 run function ecd:elegir
execute unless score @s ecd_oficio matches 0..4 if score @s ecd_oficio = @s ecd_oficio run tellraw @s [{"text": "Oficios · ", "color": "gold"}, {"text": "/trigger ecd_oficio set 1", "color": "white"}, {"text": "  (1 Minero · 2 Leñador · 3 Granjero · 4 Cazador)  |  /trigger ecd_nivel", "color": "white"}]
execute if score @s ecd_nivel matches 1.. unless score @s ecd_oficio matches 1..4 run function ecd:ficha
scoreboard players set @s ecd_oficio 0
scoreboard players enable @s ecd_oficio
scoreboard players set @s ecd_nivel 0
scoreboard players enable @s ecd_nivel
execute unless score @s ecd_vale matches 0.. unless entity @s[nbt={Health:0.0f}] run function ecd:entregar
execute if score @s ecd_alas matches 1.. if score @s ecd_vale matches 0.. unless entity @s[nbt={Health:0.0f}] run function ecd:recuperar
scoreboard players set @s ecd_alas 0
scoreboard players enable @s ecd_alas
