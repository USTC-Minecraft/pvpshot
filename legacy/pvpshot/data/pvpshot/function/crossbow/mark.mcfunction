scoreboard players add #bolt.id pvp.bolt 1
scoreboard players operation @s pvp.bolt = #bolt.id pvp.bolt
summon marker ~ ~ ~ {Tags:["pvp.bolt.origin"]}
scoreboard players operation @e[type=marker,tag=pvp.bolt.origin,limit=1,sort=nearest] pvp.bolt = @s pvp.bolt
