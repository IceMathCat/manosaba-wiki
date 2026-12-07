#execute if score minigame:data g4RandomMap matches 1 run execute store result storage minigame:g4_random_props_coord x int 1.0 run random value -70..70
#execute if score minigame:data g4RandomMap matches 1 run execute store result storage minigame:g4_random_props_coord z int 1.0 run random value 2730..2870

execute if score minigame:data g4RandomMap matches 2 run execute store result storage minigame:g4_random_props_coord x int 1.0 run random value -70..70
execute if score minigame:data g4RandomMap matches 2 run execute store result storage minigame:g4_random_props_coord z int 1.0 run random value 2930..3070

execute if score minigame:data g4RandomMap matches 3 run execute store result storage minigame:g4_random_props_coord x int 1.0 run random value -70..70
execute if score minigame:data g4RandomMap matches 3 run execute store result storage minigame:g4_random_props_coord z int 1.0 run random value 3130..3270

function minigames:mini4/main/loot_spawn_macro with storage minigame:g4_random_props_coord

execute if entity @a[scores={Playing=2,miniFailed=0}] run schedule function minigames:mini4/main/loot_spawn 20s