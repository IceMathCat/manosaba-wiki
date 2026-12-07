
#get score
execute store result storage nightmare:data get.num int 1.0 run scoreboard players get @s nightmareChoose

#func
function props_myc:effection/common/nightmare_pendant/cast_effect_macro with storage nightmare:data get

#sound
playsound minecraft:block.note_block.flute ambient @s ~ ~ ~ 1 0.1

#text
tellraw @s [{text:"*  "},{text:"你的一缕思绪伴随着神秘力量从意识中抽离...",color:dark_purple,italic:true}]

#score reset
execute as @s run trigger nightmareChoose set 0
scoreboard players set @s nightmareChoosing 0
scoreboard players set @s nightmareChoose 0