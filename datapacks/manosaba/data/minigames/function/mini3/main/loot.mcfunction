execute if score minigame:data g3randomMode matches 1..6 run loot give @a[scores={miniFailed=0,Playing=2}] loot minigames:g3/arrows
execute if score minigame:data g3randomMode matches 7..9 run loot give @a[scores={miniFailed=0,Playing=2}] loot minigames:g3/arrows_crazy
execute if score minigame:data g3randomMode matches 10 run loot give @a[scores={miniFailed=0,Playing=2}] loot minigames:g3/whoisjujipiggod_adminhavebigd1ck

execute if entity @a[scores={Playing=2,miniFailed=0}] run schedule function minigames:mini3/main/loot 2s