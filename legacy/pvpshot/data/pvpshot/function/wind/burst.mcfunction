particle minecraft:gust_emitter_large ~ ~ ~ 0 0 0 0 1 force
particle minecraft:gust_emitter_small ~ ~ ~ 0 0 0 0 1 force
particle minecraft:gust ~ ~ ~ 1.4 0.6 1.4 0.15 48 force
playsound minecraft:entity.wind_charge.wind_burst player @a ~ ~ ~ 1 1
execute as @a[gamemode=!spectator,distance=..1.2] run damage @s 0.1 minecraft:wind_charge
summon marker ~ ~ ~ {Tags:["pvp.wind.origin"]}
execute as @e[distance=..4] if data entity @s Health at @s run function pvpshot:wind/push
kill @e[type=marker,tag=pvp.wind.origin]
kill @s
