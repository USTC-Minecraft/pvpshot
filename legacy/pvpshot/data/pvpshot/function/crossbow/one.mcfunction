$execute if score #xb.sel pvpshot.cal matches $(i) run return 0
$execute if items entity @s container.$(i) minecraft:crossbow[minecraft:custom_data={pvpshot:{weapon:"crossbow"}}] if score #xb.kept pvpshot.cal matches 0 run return run scoreboard players set #xb.kept pvpshot.cal 1
$execute if items entity @s container.$(i) minecraft:crossbow[minecraft:custom_data={pvpshot:{weapon:"crossbow"}}] run scoreboard players set #xb.removed pvpshot.cal 1
$execute if items entity @s container.$(i) minecraft:crossbow[minecraft:custom_data={pvpshot:{weapon:"crossbow"}}] run item replace entity @s container.$(i) with minecraft:air
