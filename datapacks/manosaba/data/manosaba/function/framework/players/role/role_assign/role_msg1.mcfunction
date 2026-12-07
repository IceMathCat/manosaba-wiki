
title @a times 10 70 20

title @a[scores={ready=1,role=1}] title [{text:"『  ",color:white,bold:true,italic:false},{text:"预备魔女",color:"#33BAFF",bold:true,italic:false},{text:"  』",color:white,bold:true,italic:false}]

title @a[scores={ready=1,role=2}] title [{text:"『  ",color:white,bold:true,italic:false},{text:"共犯",color:"#EE9650",bold:true,italic:false},{text:"  』",color:white,bold:true,italic:false}]

title @a[scores={ready=1,role=3}] title [{text:"『  ",color:white,bold:true,italic:false},{text:"魔女",color:"#FFD2E9",bold:true,italic:false},{text:"  』",color:white,bold:true,italic:false}]

execute as @a[scores={ready=1}] at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 1 0.5

schedule function manosaba:framework/players/role/role_assign/role_msg2 3s