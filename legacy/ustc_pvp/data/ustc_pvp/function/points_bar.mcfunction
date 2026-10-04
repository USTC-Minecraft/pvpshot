team modify pvpshot.mark.A color aqua
team modify pvpshot.mark.B color green
team modify pvpshot.mark.C color yellow
team modify pvpshot.mark.D color dark_green
team modify pvpshot.mark.E color light_purple
execute as @e[type=slime,tag=pvpshot.wp.A,limit=1] run waypoint modify @s style set minecraft:default
execute as @e[type=slime,tag=pvpshot.wp.A,limit=1] run waypoint modify @s color aqua
execute as @e[type=slime,tag=pvpshot.wp.B,limit=1] run waypoint modify @s style set minecraft:default
execute as @e[type=slime,tag=pvpshot.wp.B,limit=1] run waypoint modify @s color green
execute as @e[type=slime,tag=pvpshot.wp.C,limit=1] run waypoint modify @s style set minecraft:default
execute as @e[type=slime,tag=pvpshot.wp.C,limit=1] run waypoint modify @s color yellow
execute as @e[type=slime,tag=pvpshot.wp.D,limit=1] run waypoint modify @s style set minecraft:default
execute as @e[type=slime,tag=pvpshot.wp.D,limit=1] run waypoint modify @s color dark_green
execute as @e[type=slime,tag=pvpshot.wp.E,limit=1] run waypoint modify @s style set minecraft:default
execute as @e[type=slime,tag=pvpshot.wp.E,limit=1] run waypoint modify @s color light_purple
execute as @a run waypoint modify @s style reset
