#say init
$item replace entity @s container.$(unlocking) with barrier[item_model="manosaba:rotating_scope",custom_name={text:"搜索中...",color:gray}]

$execute if data entity @s {data:{Items:[{Slot:$(unlocking)b,components:{"minecraft:custom_name":{color:"white"}}}]}} run return run scoreboard players set @s searching_time 4

$execute if data entity @s {data:{Items:[{Slot:$(unlocking)b,components:{"minecraft:custom_name":{color:"green"}}}]}} run return run scoreboard players set @s searching_time 6

$execute if data entity @s {data:{Items:[{Slot:$(unlocking)b,components:{"minecraft:custom_name":{color:"blue"}}}]}} run return run scoreboard players set @s searching_time 9

$execute if data entity @s {data:{Items:[{Slot:$(unlocking)b,components:{"minecraft:custom_name":{color:"purple"}}}]}} run return run scoreboard players set @s searching_time 14

$execute if data entity @s {data:{Items:[{Slot:$(unlocking)b,components:{"minecraft:custom_name":{color:"gold"}}}]}} run return run scoreboard players set @s searching_time 21

scoreboard players set @s searching_time 32