scoreboard players operation @s ecd_qt = @s ecd_qoro
scoreboard players operation @s ecd_qt -= @s ecd_qsoro
execute if score @s ecd_qt matches 1.. run scoreboard players operation @s ecd_mpro1 += @s ecd_qt
scoreboard players operation @s ecd_qsoro = @s ecd_qoro
scoreboard players operation @s ecd_qt = @s ecd_qamat
scoreboard players operation @s ecd_qt -= @s ecd_qsamat
execute if score @s ecd_qt matches 1.. run scoreboard players operation @s ecd_mpro2 += @s ecd_qt
scoreboard players operation @s ecd_qsamat = @s ecd_qamat
scoreboard players operation @s ecd_qt = @s ecd_qnaut
scoreboard players operation @s ecd_qt -= @s ecd_qsnaut
execute if score @s ecd_qt matches 1.. run scoreboard players operation @s ecd_mpro3 += @s ecd_qt
scoreboard players operation @s ecd_qsnaut = @s ecd_qnaut
execute if score @s ecd_mpro1 matches 13.. run scoreboard players set @s ecd_mpro1 12
execute if score @s ecd_mpro2 matches 9.. run scoreboard players set @s ecd_mpro2 8
execute if score @s ecd_mpro3 matches 2.. run scoreboard players set @s ecd_mpro3 1
title @s actionbar [{"text":"Misión 2 · Oro ","color":"aqua"},{"score":{"name":"@s","objective":"ecd_mpro1"}},{"text":"/12 · Amatista ","color":"aqua"},{"score":{"name":"@s","objective":"ecd_mpro2"}},{"text":"/8 · Concha ","color":"aqua"},{"score":{"name":"@s","objective":"ecd_mpro3"}},{"text":"/1","color":"aqua"}]
execute store result score @s ecd_i1 run clear @s minecraft:gold_ingot 0
execute store result score @s ecd_i2 run clear @s minecraft:amethyst_shard 0
execute store result score @s ecd_i3 run clear @s minecraft:nautilus_shell 0
execute if score @s ecd_mpro1 matches 12.. if score @s ecd_mpro2 matches 8.. if score @s ecd_mpro3 matches 1.. if score @s ecd_i1 matches 12.. if score @s ecd_i2 matches 8.. if score @s ecd_i3 matches 1.. run function ecd:mision_entregar
