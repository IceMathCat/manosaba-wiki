
title @a times 10 70 20

title @a[tag=trans_killer] title [{text:"『  ",color:white,bold:true,italic:false},{text:"杀意魔女",color:"#E1001B",bold:true,italic:false},{text:"  』",color:white,bold:true,italic:false}]

execute as @a[tag=trans_killer] at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 1 0.375

scoreboard players set @a[tag=trans_killer] role 4
effect give @a[tag=trans_killer] night_vision 3 255 true

schedule function manosaba:framework/players/role/role_assign/killermajo/killer_msg2 3s