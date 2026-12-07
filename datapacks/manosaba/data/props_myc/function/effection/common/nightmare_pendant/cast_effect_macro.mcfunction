##接收参数 $(num)

#nightmared
$scoreboard players set @a[scores={ready=1,dead=0,num=$(num)}] nightmared 1

#text
$tellraw @a[scores={ready=1,dead=0,num=$(num)}] [{text:"*  "},{text:"你的一缕思绪伴随着神秘力量从意识中抽离...",color:dark_purple,italic:true}]
#sound
$execute as @a[scores={ready=1,dead=0,num=$(num)}] at @s run playsound minecraft:block.note_block.flute ambient @s ~ ~ ~ 1 0.1

#effect
$effect give @a[scores={ready=1,dead=0,num=$(num)}] blindness 2 255 true
$effect give @a[scores={ready=1,dead=0,num=$(num)}] nausea 6 255 true
$effect give @a[scores={ready=1,dead=0,num=$(num)}] darkness 6 255 true