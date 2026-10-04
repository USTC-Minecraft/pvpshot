scoreboard objectives add pvp.bolt dummy
execute as @e[type=arrow,nbt={weapon:{id:"minecraft:crossbow"}}] at @s run function pvpshot:crossbow/bolt
execute as @e[type=arrow,nbt={Weapon:{id:"minecraft:crossbow"}},tag=!pvp.bolt] at @s run function pvpshot:crossbow/bolt
