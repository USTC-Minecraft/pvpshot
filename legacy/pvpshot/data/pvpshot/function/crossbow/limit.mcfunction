execute store result score #xb pvpshot.cal run clear @s minecraft:crossbow[minecraft:custom_data={pvpshot:{weapon:"crossbow"}}] 0
execute unless score #xb pvpshot.cal matches 2.. run return fail
scoreboard players set #xb.kept pvpshot.cal 0
scoreboard players set #xb.removed pvpshot.cal 0
execute if items entity @s weapon.mainhand minecraft:crossbow[minecraft:custom_data={pvpshot:{weapon:"crossbow"}}] run scoreboard players set #xb.kept pvpshot.cal 1
execute if score #xb.kept pvpshot.cal matches 0 if items entity @s weapon.offhand minecraft:crossbow[minecraft:custom_data={pvpshot:{weapon:"crossbow"}}] run scoreboard players set #xb.kept pvpshot.cal 1
execute if items entity @s weapon.mainhand minecraft:crossbow[minecraft:custom_data={pvpshot:{weapon:"crossbow"}}] if items entity @s weapon.offhand minecraft:crossbow[minecraft:custom_data={pvpshot:{weapon:"crossbow"}}] run scoreboard players set #xb.removed pvpshot.cal 1
execute if items entity @s weapon.mainhand minecraft:crossbow[minecraft:custom_data={pvpshot:{weapon:"crossbow"}}] if items entity @s weapon.offhand minecraft:crossbow[minecraft:custom_data={pvpshot:{weapon:"crossbow"}}] run item replace entity @s weapon.offhand with minecraft:air
execute store result score #xb.sel pvpshot.cal run data get entity @s SelectedItemSlot
scoreboard players set #xb.i pvpshot.cal 0
function pvpshot:crossbow/walk
execute if score #xb.kept pvpshot.cal matches 1 if items entity @s player.cursor minecraft:crossbow[minecraft:custom_data={pvpshot:{weapon:"crossbow"}}] run scoreboard players set #xb.removed pvpshot.cal 1
execute if score #xb.kept pvpshot.cal matches 1 if items entity @s player.cursor minecraft:crossbow[minecraft:custom_data={pvpshot:{weapon:"crossbow"}}] run item replace entity @s player.cursor with minecraft:air
execute if score #xb.removed pvpshot.cal matches 1 run tellraw @s {"text":"每人仅可携带 1 把狙击重弩，多余的已移除","color":"red"}
