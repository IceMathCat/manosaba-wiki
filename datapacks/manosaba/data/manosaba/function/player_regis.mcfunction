
#tele
tp @s -7 0 -198 0 0

#effect
effect give @s blindness 7 255 true
effect give @s darkness 8 255 true

#sound
stopsound @s
execute as @s at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 1 0.8

#music
execute as @s at @s run playsound manosaba:menu ambient @s ~ ~ ~ 0.3 1

#title
title @s times 30 200 30
title @s subtitle [{text:"Acacia   原著",color:white,bold:true}]
title @s title [{text:"缘",color:"#FF75B1",bold:true},{text:"梦",color:"#A87AFC",bold:true},{text:"织",color:"#FCF283",bold:true},{text:"绘",color:"#83FCB4",bold:true},{text:"   出品",color:white,bold:true}]

#reset
function manosaba:framework/reset/player_reset