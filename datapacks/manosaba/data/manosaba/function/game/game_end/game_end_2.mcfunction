##魔女胜利
#sound stop
stopsound @a
#sound
execute as @a[scores={volume=3}] at @s run playsound manosaba:bloom_piano ambient @s ~ ~ ~ 0.3
execute as @a[scores={volume=2}] at @s run playsound manosaba:bloom_piano ambient @s ~ ~ ~ 0.2
execute as @a[scores={volume=1}] at @s run playsound manosaba:bloom_piano ambient @s ~ ~ ~ 0.1

#title
title @a times 10 70 20
title @a subtitle [{text:"这批预备魔女最终还是被全数处分了...",color:gray}]
title @a title {text:"BAD END",color:"#c71b06",bold:true}

#darkness
effect give @a darkness 9 0 true

#reset 5s
schedule function manosaba:game/game_end/game_reset 2s