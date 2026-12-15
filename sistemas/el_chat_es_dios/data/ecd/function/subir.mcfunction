scoreboard players operation @s ecd_xp -= @s ecd_meta
scoreboard players add @s ecd_nv 1
execute if score @s ecd_nv matches 1..5 run function ecd:meta
execute if score @s ecd_nv matches 6.. run scoreboard players set @s ecd_meta 320
execute if score @s ecd_nv matches 1..5 run tellraw @s [{"text": "¡Nivel ", "color": "gold"}, {"score": {"name": "@s", "objective": "ecd_nv"}}, {"text": "! Mejora tu bonus cada 24 XP.", "color": "white"}]
execute if score @s ecd_nv matches 6.. run tellraw @s [{"text": "¡Nivel ", "color": "gold"}, {"score": {"name": "@s", "objective": "ecd_nv"}}, {"text": "! +1 esmeralda de maestría.", "color": "white"}]
execute if score @s ecd_nv matches 6.. run give @s minecraft:emerald 1
