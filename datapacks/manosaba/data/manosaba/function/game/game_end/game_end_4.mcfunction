##杀意魔女胜利
#sound stop
stopsound @a
#sound
execute as @a[scores={volume=3}] at @s run playsound manosaba:bg_funny ambient @s ~ ~ ~ 0.2
execute as @a[scores={volume=2}] at @s run playsound manosaba:bg_funny ambient @s ~ ~ ~ 0.1
execute as @a[scores={volume=1}] at @s run playsound manosaba:bg_funny ambient @s ~ ~ ~ 0.05

#title
title @a times 10 70 20
title @a subtitle [{text:"所有人幸终...监狱岛的故事还会继续吗?",color:gray}]
title @a title {text:"HAPPY END?",color:"#791d1d",bold:true}

#darkness
effect give @a darkness 9 0 true

#reset 5s
schedule function manosaba:game/game_end/game_reset 2s