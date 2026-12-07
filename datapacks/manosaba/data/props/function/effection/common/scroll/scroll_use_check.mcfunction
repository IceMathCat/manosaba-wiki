execute if entity @s[tag=talent_draw] run return run function props:effection/common/scroll/give_activated_scroll
tellraw @s {"text":"\n怎么会有人试图把绘卷投入绘卷呢？",italic:true,bold:true,color:aqua}
scoreboard players set @s ScrollTimer 2
