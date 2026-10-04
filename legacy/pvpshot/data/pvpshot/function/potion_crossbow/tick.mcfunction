execute as @e[type=arrow,tag=!pvpshot.potion_burst] if data entity @s weapon.components."minecraft:custom_data".pvpshot{weapon:"potion_crossbow"} run tag @s add pvpshot.potion_bolt
execute as @e[type=arrow,tag=pvpshot.potion_bolt,tag=!pvpshot.potion_burst] at @s run function pvpshot:potion_crossbow/check
