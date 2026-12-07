##玩家触发攻击后延迟调用 -delay for 2t

#temp tag (+)
tag @a[scores={deadtest=1..,Playing=2}] add g1failed

#title
title @a[tag=g1failed] subtitle [{text:"不要气馁，下次继续努力吧~",color:gray,italic:false,bold:false}]
title @a[tag=g1failed] title [{text:"游戏失败",color:red,italic:false,bold:true}]
execute if entity @a[tag=g1failed] run tellraw @a[scores={Playing=2}] ["* ",{"selector":"@a[tag=g1failed]","color":"dark_gray"},{"text":"在小游戏中淘汰了！","color":"red"}]

#sound
execute as @a[tag=g1failed] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 1 0.5

#游戏失败状态
scoreboard players set @a[tag=g1failed] miniFailed 1
#deadtest reset
scoreboard players set @a[tag=g1failed] deadtest 0
#attribute
execute as @a[tag=g1failed] run function minigames:mini1/init/attributes_remove

#tele
##暂空

##全局胜负判定
#stat alive players
execute as @a[scores={Playing=2,miniFailed=0}] run scoreboard players add minigame:data alive 1

#只剩一人
execute if score minigame:data alive matches 1 run schedule function minigames:mini1/main/game_end/g1_end1 3s

#全员淘汰
execute if score minigame:data alive matches 0 run schedule function minigames:mini1/main/game_end/g1_end2 3s

#stat reset
scoreboard players set minigame:data alive 0

#temp tag (-)
tag @a remove g1failed