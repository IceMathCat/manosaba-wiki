##掉落物生成
execute at @s run summon item ~ ~ ~ {Tags:[uninitialized],Item:{id:music_disc_11},PickupDelay:5}
$data modify entity @n[type=item,tag=uninitialized] Item set from block 1029 41 $(posZ) Items[$(item_num)]
tag @n[type=item,tag=uninitialized] remove uninitialized
execute at @s run playsound minecraft:block.amethyst_block.step master @a ~ ~ ~ 2
execute at @s run particle witch ~ ~ ~ 0.1 0.1 0.1 1 10 force

$execute if block 1029 41 $(posZ) barrel{Items:[{Slot:$(item_num)b,components:{"minecraft:item_name":"unique"}}]} run data modify block 1029 41 $(posZ) Items[$(item_num)] set from block 1029 44 $(posZ) Items[$(item_num)]

##重复调用可实现双倍给与
#艾玛-汉娜-雪莉饰品效果

scoreboard players remove @s pluginEmaHannaSherii 1

execute if score @s pluginEmaHannaSherii matches 1.. \
if items entity @s container.30 minecraft:popped_chorus_fruit[item_model="plugin:hanna"] \
if items entity @s container.27 minecraft:popped_chorus_fruit[item_model="plugin:sherii"] \
if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:ema"] \
run function supplies:supply_frame/supply_give with storage supplies:data

return 1

##测试用范例
function supplies:supply_frame/supply_give {"posZ":1000,"item_num":0}
