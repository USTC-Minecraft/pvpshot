execute store result storage pvpshot:tmp i int 1 run scoreboard players get #xb.i pvpshot.cal
function pvpshot:crossbow/one with storage pvpshot:tmp
scoreboard players add #xb.i pvpshot.cal 1
execute if score #xb.i pvpshot.cal matches ..35 run function pvpshot:crossbow/walk
