tag @s add pvp.bolt
execute unless score @s pvp.bolt matches 1.. run function pvpshot:crossbow/mark
execute store result score #id pvp.bolt run scoreboard players get @s pvp.bolt
execute as @e[type=marker,tag=pvp.bolt.origin] if score @s pvp.bolt = #id pvp.bolt run tag @s add pvp.bolt.current
execute at @e[type=marker,tag=pvp.bolt.current,limit=1] if entity @s[distance=200..] run return run function pvpshot:crossbow/end
execute if entity @s[nbt={inGround:1b}] run return run function pvpshot:crossbow/end
execute if data entity @s {Motion:[0.0d,0.0d,0.0d]} run return run function pvpshot:crossbow/end
function pvpshot:crossbow/carve
execute at @e[type=marker,tag=pvp.bolt.current,limit=1] if entity @s[distance=..20] run scoreboard players set #bolt.dmg pvpshot.cal 4
execute at @e[type=marker,tag=pvp.bolt.current,limit=1] unless entity @s[distance=..20] run scoreboard players set #bolt.dmg pvpshot.cal 100
execute on origin run tag @s add pvp.bolt.shooter
execute store result storage pvpshot:bolt dmg int 1 run scoreboard players get #bolt.dmg pvpshot.cal
execute at @s as @a[gamemode=!spectator,distance=..2.2] run function pvpshot:crossbow/hurt with storage pvpshot:bolt
execute if entity @a[gamemode=!spectator,distance=..2.2] run return run function pvpshot:crossbow/end
tag @e[tag=pvp.bolt.current] remove pvp.bolt.current
tag @a[tag=pvp.bolt.shooter] remove pvp.bolt.shooter
