execute store result score #id pvp.bolt run scoreboard players get @s pvp.bolt
execute as @e[type=marker,tag=pvp.bolt.origin] if score @s pvp.bolt = #id pvp.bolt run kill @s
kill @s
