execute store result score #px pvpshot.cal run data get entity @s Pos[0] 100
execute store result score #py pvpshot.cal run data get entity @s Pos[1] 100
execute store result score #pz pvpshot.cal run data get entity @s Pos[2] 100
execute store result score #ox pvpshot.cal run data get entity @e[type=marker,tag=pvp.wind.origin,limit=1] Pos[0] 100
execute store result score #oy pvpshot.cal run data get entity @e[type=marker,tag=pvp.wind.origin,limit=1] Pos[1] 100
execute store result score #oz pvpshot.cal run data get entity @e[type=marker,tag=pvp.wind.origin,limit=1] Pos[2] 100
scoreboard players operation #dx pvpshot.cal = #px pvpshot.cal
scoreboard players operation #dy pvpshot.cal = #py pvpshot.cal
scoreboard players operation #dz pvpshot.cal = #pz pvpshot.cal
scoreboard players operation #dx pvpshot.cal -= #ox pvpshot.cal
scoreboard players operation #dy pvpshot.cal -= #oy pvpshot.cal
scoreboard players operation #dz pvpshot.cal -= #oz pvpshot.cal
scoreboard players operation #d2 pvpshot.cal = #dx pvpshot.cal
scoreboard players operation #d2 pvpshot.cal *= #dx pvpshot.cal
scoreboard players operation #t pvpshot.cal = #dy pvpshot.cal
scoreboard players operation #t pvpshot.cal *= #dy pvpshot.cal
scoreboard players operation #d2 pvpshot.cal += #t pvpshot.cal
scoreboard players operation #t pvpshot.cal = #dz pvpshot.cal
scoreboard players operation #t pvpshot.cal *= #dz pvpshot.cal
scoreboard players operation #d2 pvpshot.cal += #t pvpshot.cal
execute if score #d2 pvpshot.cal matches 160001.. run return 0
execute if score #d2 pvpshot.cal matches ..9999 run scoreboard players set #pow pvpshot.cal 230
execute if score #d2 pvpshot.cal matches 10000..39999 run scoreboard players set #pow pvpshot.cal 170
execute if score #d2 pvpshot.cal matches 40000..89999 run scoreboard players set #pow pvpshot.cal 100
execute if score #d2 pvpshot.cal matches 90000..160000 run scoreboard players set #pow pvpshot.cal 45
execute if score #d2 pvpshot.cal matches ..24 run return run data modify entity @s Motion set value [0.0d,1.8d,0.0d]
execute at @s facing entity @e[type=marker,tag=pvp.wind.origin,limit=1] feet rotated ~180 0 positioned 0.0 0.0 0.0 run summon marker ^ ^ ^1 {Tags:["pvp.wind.dir"]}
execute store result score #ux pvpshot.cal run data get entity @e[type=marker,tag=pvp.wind.dir,limit=1] Pos[0] 100
execute store result score #uy pvpshot.cal run data get entity @e[type=marker,tag=pvp.wind.dir,limit=1] Pos[1] 100
execute store result score #uz pvpshot.cal run data get entity @e[type=marker,tag=pvp.wind.dir,limit=1] Pos[2] 100
scoreboard players operation #ux pvpshot.cal *= #pow pvpshot.cal
scoreboard players operation #uy pvpshot.cal *= #pow pvpshot.cal
scoreboard players operation #uz pvpshot.cal *= #pow pvpshot.cal
scoreboard players add #uy pvpshot.cal 5000
execute store result storage pvpshot:wind mx double 0.0001 run scoreboard players get #ux pvpshot.cal
execute store result storage pvpshot:wind my double 0.0001 run scoreboard players get #uy pvpshot.cal
execute store result storage pvpshot:wind mz double 0.0001 run scoreboard players get #uz pvpshot.cal
function pvpshot:wind/motion with storage pvpshot:wind
kill @e[type=marker,tag=pvp.wind.dir]
