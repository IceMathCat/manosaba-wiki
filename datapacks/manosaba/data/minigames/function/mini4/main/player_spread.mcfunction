execute if score minigame:data g4RandomMap matches 1 run spreadplayers 0 2800 0 30 false @a[scores={Playing=2}]
execute if score minigame:data g4RandomMap matches 2 run spreadplayers 0 3000 0 30 false @a[scores={Playing=2}]
execute if score minigame:data g4RandomMap matches 3 run spreadplayers 0 3200 0 30 false @a[scores={Playing=2}]
execute as @a[scores={Playing=2}] at @s run tp @s ~ ~-14 ~
execute as @a[scores={Playing=2}] at @s run summon pale_oak_chest_boat ~ ~ ~ {Tags:["g4_boat"],Invulnerable:true}
execute as @a[scores={Playing=2}] at @s run ride @s mount @e[type=#minigames:g4_boats,limit=1,sort=nearest,distance=0..4]