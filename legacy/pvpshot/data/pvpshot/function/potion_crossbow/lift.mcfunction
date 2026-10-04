summon area_effect_cloud ~ ~ ~ {Radius:2.5f,Duration:40,RadiusPerTick:0f,potion_contents:{custom_effects:[{id:"minecraft:levitation",amplifier:0,duration:200}]}}
execute positioned ~-2 ~-1 ~-2 as @a[dx=4,dy=3,dz=4,gamemode=!spectator,tag=!pvpshot.potion_owner] run effect give @s minecraft:levitation 10 0
playsound minecraft:entity.splash_potion.break player @a ~ ~ ~ 1 1
