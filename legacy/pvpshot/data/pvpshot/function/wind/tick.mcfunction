tag @e[type=wind_charge] add pvpshot.wind
execute as @e[type=wind_charge,tag=pvpshot.wind] at @s run function pvpshot:wind/check
