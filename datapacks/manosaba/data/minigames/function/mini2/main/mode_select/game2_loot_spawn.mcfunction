execute store result storage minigame:g2m2_random_props_coord x int 1.0 run random value 206..255
execute store result storage minigame:g2m2_random_props_coord z int 1.0 run random value 991..1079
function minigames:mini2/main/mode_select/game2_loot_spawn_macro with storage minigame:g2m2_random_props_coord

execute if entity @a[scores={Playing=2,miniFailed=0}] run schedule function minigames:mini2/main/mode_select/game2_loot_spawn 2s