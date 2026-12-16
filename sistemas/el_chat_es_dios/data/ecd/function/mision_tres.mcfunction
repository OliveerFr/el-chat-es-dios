scoreboard players operation @s ecd_qt = @s ecd_qemer
scoreboard players operation @s ecd_qt -= @s ecd_qsemer
execute if score @s ecd_qt matches 1.. run scoreboard players operation @s ecd_mpro1 += @s ecd_qt
scoreboard players operation @s ecd_qsemer = @s ecd_qemer
scoreboard players operation @s ecd_qt = @s ecd_qlapis
scoreboard players operation @s ecd_qt -= @s ecd_qslapis
execute if score @s ecd_qt matches 1.. run scoreboard players operation @s ecd_mpro2 += @s ecd_qt
scoreboard players operation @s ecd_qslapis = @s ecd_qlapis
scoreboard players operation @s ecd_qt = @s ecd_qcorazon
scoreboard players operation @s ecd_qt -= @s ecd_qscorazon
execute if score @s ecd_qt matches 1.. run scoreboard players operation @s ecd_mpro3 += @s ecd_qt
scoreboard players operation @s ecd_qscorazon = @s ecd_qcorazon
execute if score @s ecd_mpro1 matches 6.. run scoreboard players set @s ecd_mpro1 5
execute if score @s ecd_mpro2 matches 17.. run scoreboard players set @s ecd_mpro2 16
execute if score @s ecd_mpro3 matches 2.. run scoreboard players set @s ecd_mpro3 1
title @s actionbar [{"text":"Misión 3 · Esmeraldas ","color":"aqua"},{"score":{"name":"@s","objective":"ecd_mpro1"}},{"text":"/5 · Lapislázuli ","color":"aqua"},{"score":{"name":"@s","objective":"ecd_mpro2"}},{"text":"/16 · Corazón ","color":"aqua"},{"score":{"name":"@s","objective":"ecd_mpro3"}},{"text":"/1","color":"aqua"}]
execute store result score @s ecd_i1 run clear @s minecraft:emerald 0
execute store result score @s ecd_i2 run clear @s minecraft:lapis_lazuli 0
execute store result score @s ecd_i3 run clear @s minecraft:heart_of_the_sea 0
execute if score @s ecd_mpro1 matches 5.. if score @s ecd_mpro2 matches 16.. if score @s ecd_mpro3 matches 1.. if score @s ecd_i1 matches 5.. if score @s ecd_i2 matches 16.. if score @s ecd_i3 matches 1.. run function ecd:mision_entregar
