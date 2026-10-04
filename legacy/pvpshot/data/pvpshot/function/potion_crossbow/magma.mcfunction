fill ~-1 ~ ~-1 ~1 ~ ~1 fire replace #minecraft:air
execute positioned ~-1 ~-1 ~-1 as @a[dx=2,dy=2,dz=2,gamemode=!spectator,tag=!pvpshot.potion_owner] run damage @s 2 minecraft:on_fire
execute positioned ~-1 ~-1 ~-1 as @a[dx=2,dy=2,dz=2,gamemode=!spectator,tag=!pvpshot.potion_owner] run data modify entity @s Fire set value 80
playsound minecraft:block.lava.extinguish block @a ~ ~ ~ 1 0.6
