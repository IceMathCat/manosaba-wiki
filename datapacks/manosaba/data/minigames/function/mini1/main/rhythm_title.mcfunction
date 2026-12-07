title @a[scores={Playing=2,miniFailed=0}] times 0 90 10
title @a[scores={Playing=2,miniFailed=0}] title ""

execute if score minigame:data g1RhythmT matches 7 run title @a[scores={Playing=2,miniFailed=0}] subtitle [\
{text:"",color:light_purple},\
{text:"波",color:gray},\
]

execute if score minigame:data g1RhythmT matches 6 run title @a[scores={Playing=2,miniFailed=0}] subtitle [\
{text:"波  ",color:light_purple},\
{text:"波",color:gray},\
]

execute if score minigame:data g1RhythmT matches 5 run title @a[scores={Playing=2,miniFailed=0}] subtitle [\
{text:"波  波  ",color:light_purple},\
{text:"集",color:gray},\
]

execute if score minigame:data g1RhythmT matches 4 run title @a[scores={Playing=2,miniFailed=0}] subtitle [\
{text:"波  波  集  ",color:light_purple},\
{text:"呀",color:gray},\
]

execute if score minigame:data g1RhythmT matches 3 run title @a[scores={Playing=2,miniFailed=0}] subtitle [\
{text:"",color:light_purple},\
{text:"波",color:gray},\
]

execute if score minigame:data g1RhythmT matches 2 run title @a[scores={Playing=2,miniFailed=0}] subtitle [\
{text:"波  ",color:light_purple},\
{text:"波",color:gray},\
]

execute if score minigame:data g1RhythmT matches 1 run title @a[scores={Playing=2,miniFailed=0}] subtitle [\
{text:"波  波  ",color:light_purple},\
{text:"?",color:yellow,bold:true},\
]

#sound
execute if score minigame:data g1RhythmT matches 1..7 as @a[scores={Playing=2,miniFailed=0}] at @s run playsound block.note_block.snare ambient @s ~ ~ ~ 1 1
execute if score minigame:data g1RhythmT matches 1..7 as @a[scores={Playing=2,miniFailed=0}] at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 1 1.5
execute if score minigame:data g1RhythmT matches 2..3 as @a[scores={Playing=2,miniFailed=0}] at @s run playsound block.note_block.chime ambient @s ~ ~ ~ 1 1.5
execute if score minigame:data g1RhythmT matches 1 as @a[scores={Playing=2,miniFailed=0}] at @s run playsound block.note_block.chime ambient @s ~ ~ ~ 1 2
#1 sound
execute if score minigame:data g1RhythmT matches 1 as @a[scores={Playing=2,miniFailed=0}] at @s run playsound block.anvil.land ambient @s ~ ~ ~ 0.5 1.25