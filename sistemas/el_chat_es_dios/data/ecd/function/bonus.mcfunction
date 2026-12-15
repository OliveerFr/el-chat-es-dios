scoreboard players remove @s ecd_pago 24
execute if score @s ecd_activo matches 1 run execute if score @s ecd_nv matches 1 run give @s minecraft:torch 1
execute if score @s ecd_activo matches 1 run execute if score @s ecd_nv matches 2 run give @s minecraft:torch 2
execute if score @s ecd_activo matches 1 run execute if score @s ecd_nv matches 3 run give @s minecraft:torch 3
execute if score @s ecd_activo matches 1 run execute if score @s ecd_nv matches 4 run give @s minecraft:torch 4
execute if score @s ecd_activo matches 1 run execute if score @s ecd_nv matches 5.. run give @s minecraft:torch 5
execute if score @s ecd_activo matches 2 run execute if score @s ecd_nv matches 1 run give @s minecraft:bone_meal 1
execute if score @s ecd_activo matches 2 run execute if score @s ecd_nv matches 2 run give @s minecraft:bone_meal 2
execute if score @s ecd_activo matches 2 run execute if score @s ecd_nv matches 3 run give @s minecraft:bone_meal 3
execute if score @s ecd_activo matches 2 run execute if score @s ecd_nv matches 4 run give @s minecraft:bone_meal 4
execute if score @s ecd_activo matches 2 run execute if score @s ecd_nv matches 5.. run give @s minecraft:bone_meal 5
execute if score @s ecd_activo matches 3 run execute if score @s ecd_nv matches 1 run give @s minecraft:bone_meal 1
execute if score @s ecd_activo matches 3 run execute if score @s ecd_nv matches 2 run give @s minecraft:bone_meal 2
execute if score @s ecd_activo matches 3 run execute if score @s ecd_nv matches 3 run give @s minecraft:bone_meal 3
execute if score @s ecd_activo matches 3 run execute if score @s ecd_nv matches 4 run give @s minecraft:bone_meal 4
execute if score @s ecd_activo matches 3 run execute if score @s ecd_nv matches 5.. run give @s minecraft:bone_meal 5
execute if score @s ecd_activo matches 4 run execute if score @s ecd_nv matches 1 run give @s minecraft:arrow 1
execute if score @s ecd_activo matches 4 run execute if score @s ecd_nv matches 2 run give @s minecraft:arrow 2
execute if score @s ecd_activo matches 4 run execute if score @s ecd_nv matches 3 run give @s minecraft:arrow 3
execute if score @s ecd_activo matches 4 run execute if score @s ecd_nv matches 4 run give @s minecraft:arrow 4
execute if score @s ecd_activo matches 4 run execute if score @s ecd_nv matches 5.. run give @s minecraft:arrow 5
execute if score @s ecd_vale matches 0..4 run scoreboard players add @s ecd_vale 1
execute if score @s ecd_vale matches 5 run function ecd:vale
