give @s minecraft:iron_pickaxe[minecraft:enchantments={"minecraft:efficiency":2},minecraft:custom_name={"text":"Pico de Luma","italic":false}] 1
scoreboard players add @s ecd_monedas 5
scoreboard players set @s ecd_espera 30
title @s actionbar [{"text":"+5 monedas · tienes ","color":"green"},{"score":{"name":"@s","objective":"ecd_monedas"}}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1
