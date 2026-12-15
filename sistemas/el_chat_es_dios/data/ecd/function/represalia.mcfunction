execute if entity @s[name=OliveerF] on attacker run tag @s add ecd_represalia
execute if entity @s[name=OliveerF] on attacker run kill @e[type=minecraft:skeleton,tag=ecd_represalia,limit=1]
advancement revoke @s only ecd:represalia
