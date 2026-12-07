execute if score manosaba:data executeT matches 10 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 哎，还真是令人痛心啊...",color:yellow,bold:false}]
execute if score manosaba:data executeT matches 10 run execute as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data executeT matches 10 run execute as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data executeT matches 10 run execute as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.2 1.0

execute if score manosaba:data executeT matches 7 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 那么，第 ",color:yellow,bold:false},{score:{name:"manosaba:data",objective:"case"},color:red,bold:false},{text:" 次魔女审判就此闭庭",color:yellow,bold:false}]
execute if score manosaba:data executeT matches 7 run execute as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data executeT matches 7 run execute as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data executeT matches 7 run execute as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.2 1.0
#处刑台上升
execute if score manosaba:data executeT matches 7 run scoreboard players set manosaba:data defaultT 11
execute if score manosaba:data executeT matches 7 run function manosaba:framework/tribunal/execution/anim/default/default_ascend

#clear display
function manosaba:framework/tribunal/execution/anim/display_entity_clear

execute if score manosaba:data executeT matches 4 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 稍后各位将被送回自己的牢房",color:yellow,bold:false}]
execute if score manosaba:data executeT matches 4 run execute as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data executeT matches 4 run execute as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data executeT matches 4 run execute as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.2 1.0