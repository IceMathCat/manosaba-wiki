##预备魔女胜利
#sound stop
stopsound @a
#sound
execute as @a[scores={volume=3}] at @s run playsound manosaba:bloom ambient @s ~ ~ ~ 0.15
execute as @a[scores={volume=2}] at @s run playsound manosaba:bloom ambient @s ~ ~ ~ 0.1
execute as @a[scores={volume=1}] at @s run playsound manosaba:bloom ambient @s ~ ~ ~ 0.05

#title
title @a times 10 70 20
title @a subtitle [{text:"预备魔女齐心协力，最终逃出了这座监狱岛...",color:yellow}]
title @a title {text:"HAPPY END",color:"#FFA634",bold:true}

#darkness
effect give @a darkness 9 0 true

#reset 5s
schedule function manosaba:game/game_end/game_reset 2s