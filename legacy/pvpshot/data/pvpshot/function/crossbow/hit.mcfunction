execute store result storage pvpshot:bolt dmg int 1 run scoreboard players get #bolt.dmg pvpshot.cal
function pvpshot:crossbow/hurt with storage pvpshot:bolt
execute as @e[type=arrow,tag=pvp.bolt,limit=1,sort=nearest] run function pvpshot:crossbow/end
