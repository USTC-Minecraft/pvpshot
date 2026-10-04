execute if entity @a[gamemode=!spectator,distance=..1.5] run return run function pvpshot:wind/burst
execute unless block ~ ~ ~ #minecraft:air run return run function pvpshot:wind/burst
execute positioned ^ ^ ^0.8 if entity @a[gamemode=!spectator,distance=..1.2] run return run function pvpshot:wind/burst
execute positioned ^ ^ ^0.8 unless block ~ ~ ~ #minecraft:air run return run function pvpshot:wind/burst
execute positioned ^ ^ ^1.6 unless block ~ ~ ~ #minecraft:air run return run function pvpshot:wind/burst
