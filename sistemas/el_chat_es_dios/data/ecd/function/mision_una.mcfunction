scoreboard players operation @s ecd_qt = @s ecd_qdiam
scoreboard players operation @s ecd_qt -= @s ecd_qsdiam
execute if score @s ecd_qt matches 1.. run scoreboard players operation @s ecd_mpro1 += @s ecd_qt
scoreboard players operation @s ecd_qsdiam = @s ecd_qdiam
scoreboard players operation @s ecd_qt = @s ecd_qemer
scoreboard players operation @s ecd_qt -= @s ecd_qsemer
execute if score @s ecd_qt matches 1.. run scoreboard players operation @s ecd_mpro2 += @s ecd_qt
scoreboard players operation @s ecd_qsemer = @s ecd_qemer
scoreboard players operation @s ecd_qt = @s ecd_qanc
scoreboard players operation @s ecd_qt -= @s ecd_qsanc
execute if score @s ecd_qt matches 1.. run scoreboard players operation @s ecd_mpro3 += @s ecd_qt
scoreboard players operation @s ecd_qsanc = @s ecd_qanc
execute if score @s ecd_mpro1 matches 4.. run scoreboard players set @s ecd_mpro1 3
execute if score @s ecd_mpro2 matches 3.. run scoreboard players set @s ecd_mpro2 2
execute if score @s ecd_mpro3 matches 2.. run scoreboard players set @s ecd_mpro3 1
title @s actionbar [{"text":"Misión 1 · Diamantes ","color":"aqua"},{"score":{"name":"@s","objective":"ecd_mpro1"}},{"text":"/3 · Esmeraldas ","color":"aqua"},{"score":{"name":"@s","objective":"ecd_mpro2"}},{"text":"/2 · Escombro ","color":"aqua"},{"score":{"name":"@s","objective":"ecd_mpro3"}},{"text":"/1","color":"aqua"}]
execute store result score @s ecd_i1 run clear @s minecraft:diamond 0
execute store result score @s ecd_i2 run clear @s minecraft:emerald 0
execute store result score @s ecd_i3 run clear @s minecraft:ancient_debris 0
execute if score @s ecd_mpro1 matches 3.. if score @s ecd_mpro2 matches 2.. if score @s ecd_mpro3 matches 1.. if score @s ecd_i1 matches 3.. if score @s ecd_i2 matches 2.. if score @s ecd_i3 matches 1.. run function ecd:mision_entregar
