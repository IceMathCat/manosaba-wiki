##仅支持单人

##优化版
#drop
execute at @s run summon item ~ ~ ~ {Tags:[uninitialized],Item:{id:structure_void}}
item replace block 1029 43 999 container.0 from entity @s container.35
execute at @s run data modify entity @n[type=item,tag=uninitialized] Item set from block 1029 43 999 Items[0]
tag @n[type=item,tag=uninitialized] remove uninitialized
#callback

#score change
execute if items entity @s[scores={volume=3}] player.cursor iron_ingot[custom_data={noDrop:1b,volume:1b}] run scoreboard players set @s volume 0
execute if items entity @s[scores={volume=0..2}] player.cursor iron_ingot[custom_data={noDrop:1b,volume:1b}] run scoreboard players add @s volume 1
#voice repo
execute if items entity @s[scores={volume=1}] player.cursor iron_ingot[custom_data={noDrop:1b,volume:1b}] at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 0.2
execute if items entity @s[scores={volume=2}] player.cursor iron_ingot[custom_data={noDrop:1b,volume:1b}] at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 0.4
execute if items entity @s[scores={volume=3}] player.cursor iron_ingot[custom_data={noDrop:1b,volume:1b}] at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 0.6
#replace
execute if entity @s[scores={volume=1}] run item replace entity @s container.35 with minecraft:iron_ingot[\
    custom_name={text:"音乐音量",color:"#26C5FF"},\
    custom_data={noDrop:1b,volume:1b},\
    !max_stack_size,\
    item_model="slot:voice_1",\
    lore=[\
        [{"text":"物品栏道具","color":"#ff9cba"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"单击以调整音乐音量","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"当前音量：1","italic":false,"color":"gray"}],\
        ],\
        ]

execute if entity @s[scores={volume=2}] run item replace entity @s container.35 with minecraft:iron_ingot[\
    custom_name={text:"音乐音量",color:"#26C5FF"},\
    custom_data={noDrop:1b,volume:1b},\
    !max_stack_size,\
    item_model="slot:voice_2",\
    lore=[\
        [{"text":"物品栏道具","color":"#ff9cba"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"单击以调整音乐音量","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"当前音量：2","italic":false,"color":"gray"}],\
        ],\
        ]

execute if entity @s[scores={volume=3}] run item replace entity @s container.35 with minecraft:iron_ingot[\
    custom_name={text:"音乐音量",color:"#26C5FF"},\
    custom_data={noDrop:1b,volume:1b},\
    !max_stack_size,item_model="slot:voice_3",\
    lore=[\
        [{"text":"物品栏道具","color":"#ff9cba"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"单击以调整音乐音量","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"当前音量：3","italic":false,"color":"gray"}],\
        ],\
        ]

#cursor clear
execute if items entity @s player.cursor minecraft:iron_ingot[custom_data={noDrop:1b,volume:1b}] run item replace entity @s player.cursor with air
#finish
return 1

# #tag(+)
# tag @s add item_drop35
# #marker(+)
# execute as @a[tag=item_drop35] at @s positioned ~ ~100 ~ run summon armor_stand ~ ~ ~ {Tags:["drop35"],Marker:true}
# #container
# execute at @e[tag=drop35,limit=1] run setblock ~ ~ ~ barrel
# #replace
# execute at @e[tag=drop35,limit=1] run item replace block ~ ~ ~ container.0 from entity @a[tag=item_drop35,limit=1] container.35
# #destroy
# execute at @e[tag=drop35,limit=1] run setblock ~ ~ ~ air destroy
# #item data merge
# execute at @e[tag=drop35,limit=1] as @e[type=item,distance=..3] run data merge entity @s {PickupDelay:30}
# #teleport item
# execute at @e[tag=drop35,limit=1] run tp @e[type=item,distance=..3] @a[tag=item_drop35,limit=1]
# #callback
# execute as @a[tag=item_drop35] at @s if entity @e[distance=..0.5,type=item] run playsound manosaba:illegal ambient @s ~ ~ ~
# #score change
# execute if items entity @s[scores={volume=3}] player.cursor iron_ingot[custom_data={noDrop:1b,volume:1b}] run scoreboard players set @s volume 0
# execute if items entity @s[scores={volume=0..2}] player.cursor iron_ingot[custom_data={noDrop:1b,volume:1b}] run scoreboard players add @s volume 1
# #voice repo
# execute if items entity @s[scores={volume=1}] player.cursor iron_ingot[custom_data={noDrop:1b,volume:1b}] at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 0.2
# execute if items entity @s[scores={volume=2}] player.cursor iron_ingot[custom_data={noDrop:1b,volume:1b}] at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 0.4
# execute if items entity @s[scores={volume=3}] player.cursor iron_ingot[custom_data={noDrop:1b,volume:1b}] at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 0.6
# #replace
# execute if entity @s[scores={volume=1}] run item replace entity @s container.35 with minecraft:iron_ingot[custom_name={text:"音乐音量",color:"#26C5FF"},custom_data={noDrop:1b,volume:1b},!max_stack_size,item_model="slot:voice_1",lore=[{text:"单击以调整音乐音量！\r",color:yellow},{text:"当前音量:",color:gray},{text:" 1",color:red}]]
# execute if entity @s[scores={volume=2}] run item replace entity @s container.35 with minecraft:iron_ingot[custom_name={text:"音乐音量",color:"#26C5FF"},custom_data={noDrop:1b,volume:1b},!max_stack_size,item_model="slot:voice_2",lore=[{text:"单击以调整音乐音量！\r",color:yellow},{text:"当前音量:",color:gray},{text:" 2",color:yellow}]]
# execute if entity @s[scores={volume=3}] run item replace entity @s container.35 with minecraft:iron_ingot[custom_name={text:"音乐音量",color:"#26C5FF"},custom_data={noDrop:1b,volume:1b},!max_stack_size,item_model="slot:voice_3",lore=[{text:"单击以调整音乐音量！\r",color:yellow},{text:"当前音量:",color:gray},{text:" 3",color:green}]]
# #cursor clear
# execute if items entity @s player.cursor minecraft:iron_ingot[custom_data={noDrop:1b,volume:1b}] run item replace entity @s player.cursor with air
# #marker(-)
# kill @e[tag=drop35]
# #tag(-)
# tag @a remove item_drop35