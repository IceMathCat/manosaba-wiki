##杀意魔女胜利
#sound stop
stopsound @a
#sound
execute as @a[scores={volume=3}] at @s run playsound manosaba:ainozz ambient @s ~ ~ ~ 0.1
execute as @a[scores={volume=2}] at @s run playsound manosaba:ainozz ambient @s ~ ~ ~ 0.05
execute as @a[scores={volume=1}] at @s run playsound manosaba:ainozz ambient @s ~ ~ ~ 0.025

#title
title @a times 10 70 20
title @a subtitle [{text:"真相往往是残酷的，不是么...",color:gray}]
title @a title {text:"TRUE END?",color:"#791d1d",bold:true}

#darkness
effect give @a darkness 9 0 true

#reset 5s
schedule function manosaba:game/game_end/game_reset 2s