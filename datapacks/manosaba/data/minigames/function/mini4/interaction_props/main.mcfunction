#香蕉皮
execute positioned 0 0 3000 as @e[type=item_display,tag=g4_banana_peel,distance=0..300] unless score @s g4BananaPeelCD matches 20.. at @s run scoreboard players add @s g4BananaPeelCD 1
execute positioned 0 0 3000 as @e[type=item_display,tag=g4_banana_peel,distance=0..300] if score @s g4BananaPeelCD matches 20.. at @s as @e[type=#minigames:g4_boats,tag=g4_boat,distance=..2.5] run function minigames:mini4/interaction_props/banana_peel_activate
execute positioned 0 0 3000 as @e[type=item_display,tag=g4_banana_peel,distance=0..300] if score @s g4BananaPeelCD matches 20.. at @s if entity @e[type=#minigames:g4_boats,tag=g4_boat,distance=..2.5] run kill @s
#地雷
execute positioned 0 0 3000 as @e[type=item_display,tag=g4_landmine,distance=0..300] unless score @s g4BananaPeelCD matches 20.. at @s run scoreboard players add @s g4BananaPeelCD 1
execute positioned 0 0 3000 as @e[type=item_display,tag=g4_landmine,distance=0..300] if score @s g4BananaPeelCD matches 20.. at @s as @e[type=#minigames:g4_boats,tag=g4_boat,distance=..4] run function minigames:mini4/interaction_props/landmine_activate
execute positioned 0 0 3000 as @e[type=item_display,tag=g4_landmine,distance=0..300] if score @s g4BananaPeelCD matches 20.. at @s if entity @e[type=#minigames:g4_boats,tag=g4_boat,distance=..4] run kill @s