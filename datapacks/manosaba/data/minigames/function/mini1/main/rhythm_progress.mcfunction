##自调用组件 -10t

#kill props drop
kill @e[type=item,nbt={Item:{components:{"minecraft:item_name":"noDrop"}}}]
#clear
execute if score minigame:data g1RhythmT matches 7 run clear @a[scores={Playing=2,miniFailed=0}]
#7 -unfreeze -defend give -accumulate give
execute if score minigame:data g1RhythmT matches 7 as @a[scores={Playing=2,miniFailed=0}] at @s run function minigames:mini1/main/rhythm7

#title
execute if score minigame:data g1RhythmT matches 1..7 run function minigames:mini1/main/rhythm_title

#1 -freeze -attack give
execute if score minigame:data g1RhythmT matches 1 as @a[scores={Playing=2,miniFailed=0}] at @s run function minigames:mini1/main/rhythm1

#rhythmT --
scoreboard players remove minigame:data g1RhythmT 1

##module tail
#legal check
execute if score minigame:data g1RhythmT matches 0 run scoreboard players set minigame:data g1RhythmT 11

#自调用
execute if score minigame:data miniGaming matches 1 run schedule function minigames:mini1/main/rhythm_progress 10t