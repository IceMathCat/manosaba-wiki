
title @a times 10 70 20

title @a[tag=trans_killer] subtitle [{text:"难以抑制的冲动唆使你妄图杀掉这座岛上的所有人...",color:"gray"}]
title @a[tag=trans_killer] title [{text:"『  ",color:white,bold:true,italic:false},{text:"杀意魔女",color:"#E1001B",bold:true,italic:false},{text:"  』",color:white,bold:true,italic:false}]

execute as @a[tag=trans_killer] at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 1 0.625

#tellraw
tellraw @a[tag=trans_killer] [{text:"* ",color:white},{text:" 现在，你可以任选一把武器拾取了...",color:red,italic:true}]

tag @a remove trans_killer
