execute store result score minigame:data g5captureCheckPlayerCount positioned -55.5 44 3977.5 if entity @a[distance=0..12,scores={Playing=2,miniFailed=0}]



#execute if score minigame:data g5captureCheckPlayerCount matches 2.. positioned -55.5 44 3977.5 as @a[distance=0..12,scores={Playing=2,miniFailed=0,g5captureProgress=1..}] run tellraw @a[scores={Playing=2}] ["*  ",{"selector":"@s","color":"gray"}," ",{"text":"的占领进度被重置了！","color":"red"}]
execute if score minigame:data g5captureCheckPlayerCount matches 2.. positioned -55.5 44 3977.5 as @a[distance=0..12,scores={Playing=2,miniFailed=0,g5captureProgress=1..}] run scoreboard players reset @a[distance=0..12,scores={Playing=2,miniFailed=0}] g5captureProgress

execute if score minigame:data g5captureCheckPlayerCount matches 1 positioned -55.5 44 3977.5 run scoreboard players add @a[distance=0..12,scores={Playing=2,miniFailed=0}] g5captureProgress 1
execute if score minigame:data g5captureCheckPlayerCount matches 1 positioned -55.5 44 3977.5 as @a[distance=0..12,scores={Playing=2,miniFailed=0,g5captureProgress=1..}] run title @a[scores={Playing=2}] actionbar [{"text":"中岛正在被","color":"red"},{"selector":"@s","color":"gray"},{"text":"占领！","color":"red"}]

execute positioned -55.5 44 3977.5 as @a[distance=0..12,scores={Playing=2,miniFailed=0,g5captureProgress=1..}] if score @s g5captureProgress matches 160.. at @s run scoreboard players set @a[scores={miniFailed=0,Playing=2},distance=0.1..100] miniFailed 1
execute positioned -55.5 44 3977.5 as @a[distance=0..12,scores={Playing=2,miniFailed=0,g5captureProgress=1..}] if score @s g5captureProgress matches 160.. at @s run function minigames:mini5/main/game_end/g5_end1
