execute if score @s ecd_mision matches 1 run clear @s minecraft:diamond 3
execute if score @s ecd_mision matches 1 run clear @s minecraft:emerald 2
execute if score @s ecd_mision matches 1 run clear @s minecraft:ancient_debris 1
execute if score @s ecd_mision matches 2 run clear @s minecraft:gold_ingot 12
execute if score @s ecd_mision matches 2 run clear @s minecraft:amethyst_shard 8
execute if score @s ecd_mision matches 2 run clear @s minecraft:nautilus_shell 1
execute if score @s ecd_mision matches 3 run clear @s minecraft:emerald 5
execute if score @s ecd_mision matches 3 run clear @s minecraft:lapis_lazuli 16
execute if score @s ecd_mision matches 3 run clear @s minecraft:heart_of_the_sea 1
scoreboard players add @s ecd_mhechas 1
experience add @s 8 points
give @s minecraft:iron_ingot 3
execute if score @s ecd_mhechas matches 2 run give @s minecraft:golden_carrot 2
execute if score @s ecd_mhechas matches 3 run give @s minecraft:ender_pearl 1
execute if score @s ecd_mhechas matches 4.. run give @s minecraft:emerald 1
tellraw @s {"text":"¡Encargo entregado! Premio: 3 lingotes de hierro y 8 puntos de experiencia.","color":"gold"}
scoreboard players add @s ecd_mision 1
execute if score @s ecd_mision matches 4.. run scoreboard players set @s ecd_mision 1
scoreboard players set @s ecd_mpro1 0
scoreboard players set @s ecd_mpro2 0
scoreboard players set @s ecd_mpro3 0
scoreboard players operation @s ecd_qsdiam = @s ecd_qdiam
scoreboard players operation @s ecd_qsemer = @s ecd_qemer
scoreboard players operation @s ecd_qsanc = @s ecd_qanc
scoreboard players operation @s ecd_qsoro = @s ecd_qoro
scoreboard players operation @s ecd_qsamat = @s ecd_qamat
scoreboard players operation @s ecd_qsnaut = @s ecd_qnaut
scoreboard players operation @s ecd_qslapis = @s ecd_qlapis
scoreboard players operation @s ecd_qscorazon = @s ecd_qcorazon
