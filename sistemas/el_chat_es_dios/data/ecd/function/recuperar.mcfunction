execute if score @s ecd_vale matches 0..4 run tellraw @s [{"text":"Élitras · Bonus de oficio: ","color":"aqua"},{"score":{"name":"@s","objective":"ecd_vale"}},{"text":"/5 · /trigger ecd_nivel"}]
execute unless score @s ecd_vale matches 6 run return 0
execute if items entity @s armor.chest minecraft:elytra[minecraft:damage~{durability:{min:2}}] run return run tellraw @s {"text":"Ya llevas élitras útiles. Conservas el recambio.","color":"yellow"}
execute if items entity @s weapon.offhand minecraft:elytra[minecraft:damage~{durability:{min:2}}] run return run tellraw @s {"text":"Ya llevas élitras útiles. Conservas el recambio.","color":"yellow"}
execute if items entity @s inventory.* minecraft:elytra[minecraft:damage~{durability:{min:2}}] run return run tellraw @s {"text":"Ya llevas élitras útiles. Conservas el recambio.","color":"yellow"}
execute if items entity @s hotbar.* minecraft:elytra[minecraft:damage~{durability:{min:2}}] run return run tellraw @s {"text":"Ya llevas élitras útiles. Conservas el recambio.","color":"yellow"}
function ecd:entregar
