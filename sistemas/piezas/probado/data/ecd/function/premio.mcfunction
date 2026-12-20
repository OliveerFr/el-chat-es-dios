# comando de chat con enfriamiento
execute if score @s ecd_espera matches 1.. run tellraw @s [{"text":"Espera ","color":"gray"},{"score":{"name":"@s","objective":"ecd_espera"}},{"text":" s"}]
execute unless score @s ecd_espera matches 1.. run function ecd:dar
scoreboard players set @s premio 0
