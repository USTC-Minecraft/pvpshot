tag @s add pvpshot.potion_burst
execute on origin run tag @s add pvpshot.potion_owner
execute store result score #potion.roll pvpshot.cal run random value 1..5
execute if score #potion.roll pvpshot.cal matches 1 run function pvpshot:potion_crossbow/magma
execute if score #potion.roll pvpshot.cal matches 2 run function pvpshot:potion_crossbow/arrows
execute if score #potion.roll pvpshot.cal matches 3 run function pvpshot:potion_crossbow/creeper
execute if score #potion.roll pvpshot.cal matches 4 run function pvpshot:potion_crossbow/lightning
execute if score #potion.roll pvpshot.cal matches 5 run function pvpshot:potion_crossbow/lift
tag @a[tag=pvpshot.potion_owner] remove pvpshot.potion_owner
kill @s
