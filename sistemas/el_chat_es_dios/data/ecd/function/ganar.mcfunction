execute if score @s ecd_activo matches 1 run scoreboard players operation @s ecd_lote += @s ecd_lote
execute if score @s ecd_activo matches 4 run scoreboard players operation @s ecd_lote += @s ecd_lote
execute if score @s ecd_activo matches 4 run scoreboard players operation @s ecd_lote += @s ecd_lote
execute if score @s ecd_lote matches 13.. run scoreboard players set @s ecd_lote 12
scoreboard players operation @s ecd_xp += @s ecd_lote
scoreboard players operation @s ecd_pago += @s ecd_lote
execute if score @s ecd_xp >= @s ecd_meta run function ecd:subir
execute if score @s ecd_pago matches 24.. run function ecd:bonus
execute if score @s ecd_activo matches 1 run scoreboard players operation @s ecd_nv1 = @s ecd_nv
execute if score @s ecd_activo matches 1 run scoreboard players operation @s ecd_xp1 = @s ecd_xp
execute if score @s ecd_activo matches 1 run scoreboard players operation @s ecd_pago1 = @s ecd_pago
execute if score @s ecd_activo matches 2 run scoreboard players operation @s ecd_nv2 = @s ecd_nv
execute if score @s ecd_activo matches 2 run scoreboard players operation @s ecd_xp2 = @s ecd_xp
execute if score @s ecd_activo matches 2 run scoreboard players operation @s ecd_pago2 = @s ecd_pago
execute if score @s ecd_activo matches 3 run scoreboard players operation @s ecd_nv3 = @s ecd_nv
execute if score @s ecd_activo matches 3 run scoreboard players operation @s ecd_xp3 = @s ecd_xp
execute if score @s ecd_activo matches 3 run scoreboard players operation @s ecd_pago3 = @s ecd_pago
execute if score @s ecd_activo matches 4 run scoreboard players operation @s ecd_nv4 = @s ecd_nv
execute if score @s ecd_activo matches 4 run scoreboard players operation @s ecd_xp4 = @s ecd_xp
execute if score @s ecd_activo matches 4 run scoreboard players operation @s ecd_pago4 = @s ecd_pago
