scoreboard players add @s pvpshot.cal 1
execute if score @s pvpshot.cal matches ..1 run return fail
execute on origin run tag @s add pvpshot.potion_owner
execute if entity @s[nbt={inGround:1b}] run return run function pvpshot:potion_crossbow/burst
execute if entity @a[gamemode=!spectator,tag=!pvpshot.potion_owner,distance=..1.6] run return run function pvpshot:potion_crossbow/burst
execute positioned ^ ^ ^1.6 if entity @a[gamemode=!spectator,tag=!pvpshot.potion_owner,distance=..1.6] run return run function pvpshot:potion_crossbow/burst
execute positioned ^ ^ ^3.2 if entity @a[gamemode=!spectator,tag=!pvpshot.potion_owner,distance=..1.6] run return run function pvpshot:potion_crossbow/burst
execute unless block ~ ~ ~ #minecraft:air run return run function pvpshot:potion_crossbow/burst
tag @a[tag=pvpshot.potion_owner] remove pvpshot.potion_owner
