advancement revoke @s only props_tiroaw:cane

execute if entity @s[scores={role=2..3}] run return run tellraw @s {"text":"手杖已销毁",color:"yellow",bold:true}

execute if entity @s[scores={role=4}] run tellraw @s {"text":"\n你的恨意不允许这种行为\n\n",color:"red",bold:true}
execute if entity @s[scores={role=4}] run return run function props_tiroaw:give/unique/cane/cane

execute store result storage props_tiroaw:data num int 1 run scoreboard players get @s num
function props_tiroaw:effection/cane/message_set with storage props_tiroaw:data

scoreboard players set @s role 2
title @s title [{text:"『  ",color:white,bold:true,italic:false},{text:"共犯",color:"#EE9650",bold:true,italic:false},{text:"  』",color:white,bold:true,italic:false}]
title @a[scores={ready=1,role=2}] subtitle [{text:"辅助魔女，处分掉岛上的所有预备魔女！",color:"gray"}]
schedule function manosaba:game/game_end/game_end_detect 4s replace
