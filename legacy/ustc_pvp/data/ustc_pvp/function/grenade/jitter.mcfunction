tag @s add pvpshot.fuse_jitter
execute store result score @s pvpshot.cal run data get entity @s fuse
execute store result score #grenade.jitter pvpshot.cal run random value -6..6
execute if score @s pvpshot.cal matches ..6 run scoreboard players set #grenade.jitter pvpshot.cal 0
scoreboard players operation @s pvpshot.cal += #grenade.jitter pvpshot.cal
execute if score @s pvpshot.cal matches ..0 run scoreboard players set @s pvpshot.cal 1
execute store result entity @s fuse int 1 run scoreboard players get @s pvpshot.cal
