execute if score @s ecd_mision matches 1 run function ecd:mision_una
execute if score @s ecd_mision matches 2 run function ecd:mision_dos
execute if score @s ecd_mision matches 3 run function ecd:mision_tres
scoreboard players set @s ecd_misiones 0
scoreboard players enable @s ecd_misiones
scoreboard players set @s misiones 0
scoreboard players enable @s misiones
