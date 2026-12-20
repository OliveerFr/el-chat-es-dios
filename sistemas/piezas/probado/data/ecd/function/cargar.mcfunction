# 1 bucle cada segundo + marcadores
scoreboard objectives add ecd_seg dummy
scoreboard objectives add ecd_espera dummy
scoreboard objectives add ecd_monedas dummy "Monedas"
scoreboard objectives add ecd_zombis minecraft.killed:minecraft.zombie
scoreboard objectives add ecd_piedra minecraft.mined:minecraft.stone
scoreboard objectives add ecd_saltos minecraft.custom:minecraft.jump
scoreboard objectives add ecd_muertes deathCount
scoreboard objectives add premio trigger
bossbar add ecd:cuenta {"text":"Evento"}
bossbar set ecd:cuenta max 60
bossbar set ecd:cuenta color yellow
team add ecd_rojo {"text":"Rojos"}
team modify ecd_rojo color red
schedule function ecd:bucle 1s replace
