
title @a times 0 70 30

title @a[scores={ready=1,role=1}] subtitle [{text:"与其他人合作，逃离这座与世隔绝的监牢！",color:"gray"}]

title @a[scores={ready=1,role=2}] subtitle [{text:"辅助魔女，处分掉岛上的所有预备魔女！",color:"gray"}]

title @a[scores={ready=1,role=3}] subtitle [{text:"在共犯的协作下快快解决这一批预备魔女吧...",color:"gray"}]

#tellraw
tellraw @a[scores={ready=1,role=1}] [{text:"*  ",color:white,bold:false,italic:false},{text:"你的本局身份为 ",color:green,bold:false,italic:false},{text:"预备魔女",color:"#33BAFF",bold:false,italic:false},{text:" ...",color:green,bold:false,italic:false}]

tellraw @a[scores={ready=1,role=2}] [{text:"*  ",color:white,bold:false,italic:false},{text:"你的本局身份为 ",color:yellow,bold:false,italic:false},{text:"共犯",color:"#EE9650",bold:false,italic:false},{text:" ...",color:yellow,bold:false,italic:false}]

tellraw @a[scores={ready=1,role=3}] [{text:"*  ",color:white,bold:false,italic:false},{text:"你的本局身份为 ",color:red,bold:false,italic:false},{text:"魔女",color:"#FFD2E9",bold:false,italic:false},{text:" ...",color:red,bold:false,italic:false}]

execute as @a[scores={ready=1}] at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 1 0.875