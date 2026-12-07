# Revoke immediately so minecraft:using_item can grant this again next tick.
advancement revoke @s only minigames:g4/boat/gun_fire

# Only active riders of tagged boats may fire.
execute if entity @s[tag=g4_boat_rider] unless score @s g4Overheat matches 160.. run scoreboard players add @s g4Overheat 4
execute if entity @s[tag=g4_boat_rider] unless score @s g4Overheat matches 160.. on vehicle unless score @s g4OutControl matches 1.. on passengers at @s run function minigames:mini4/main/boat/gun/fire
execute if entity @s[tag=g4_boat_rider] if score @s g4Overheat matches 160.. run playsound minecraft:block.fire.extinguish player @a ~ ~ ~ 1 2
execute if entity @s[tag=g4_boat_rider] if score @s g4Overheat matches 160.. run title @s title {"text":"枪管过热！","bold":true,"color":"yellow"}
execute if entity @s[tag=g4_boat_rider] if score @s g4Overheat matches 160.. run title @s times 0 2 0
