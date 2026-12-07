##仅支持单人

##初调用尸体func
#sound
execute if entity @s[scores={EditCorpse=0}] at @s as @n[type=mannequin,tag=Corpse,distance=..2,scores={EditCorpse=0}] run playsound item.armor.equip_leather ambient @a ~ ~ ~ 1 0.7
#func
execute if entity @s[scores={EditCorpse=0}] at @s as @n[type=mannequin,tag=Corpse,distance=..2,scores={EditCorpse=0}] run function manosaba:framework/corpse/relic/relic_main with entity @s

##优化版
#drop
execute at @s run summon item ~ ~ ~ {Tags:[uninitialized],Item:{id:structure_void}}
item replace block 1029 43 999 container.0 from entity @s container.26
execute at @s run data modify entity @n[type=item,tag=uninitialized] Item set from block 1029 43 999 Items[0]
tag @n[type=item,tag=uninitialized] remove uninitialized
#callback

#barrier replace
item replace entity @s container.26 with minecraft:barrier[\
    custom_name=[{text:"搜索遗体",color:"#880D1D",bold:true}],\
    custom_data={slotLimit:1b},\
    !max_stack_size,\
    item_model="slot:corpse_search",\
lore=[\
        [{"text":"物品栏道具","color":"#ff9cba"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"单击以搜索附近遗体物品，一具尸体仅支持同时一人操作","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"摸索遗物和搜刮战利品的区别，仅仅在于你脸上是否挂着恰如其分的悲哀...","italic":false,"color":"gray"}],\
        ]]
#finish
return 1

# #tag(+)
# tag @s add item_drop26
# #marker(+)
# execute as @a[tag=item_drop26] at @s positioned ~ ~100 ~ run summon armor_stand ~ ~ ~ {Tags:["drop26"],Marker:true}
# #container
# execute at @e[tag=drop26,limit=1] run setblock ~ ~ ~ barrel
# #replace
# execute at @e[tag=drop26,limit=1] run item replace block ~ ~ ~ container.0 from entity @a[tag=item_drop26,limit=1] container.26
# #destroy
# execute at @e[tag=drop26,limit=1] run setblock ~ ~ ~ air destroy
# #item data merge
# execute at @e[tag=drop26,limit=1] as @e[type=item,distance=..3] run data merge entity @s {PickupDelay:30}
# #teleport item
# execute at @e[tag=drop26,limit=1] run tp @e[type=item,distance=..3] @a[tag=item_drop26,limit=1]
# #callback
# execute as @a[tag=item_drop26] at @s if entity @e[distance=..0.5,type=item] run playsound manosaba:illegal ambient @s ~ ~ ~
# #barrier replace
# item replace entity @s container.26 with minecraft:barrier[custom_name=[{text:"搜索遗体",color:"#880D1D",bold:true}],custom_data={slotLimit:1b},!max_stack_size,item_model="slot:corpse_search",lore=[{text:">>单击以搜索附近遗体物品<<",color:yellow,italic:false},{text:"一具尸体仅支持同时一人操作!",color:red,italic:false}]]
# #marker(-)
# kill @e[tag=drop26]
# #tag(-)
# tag @a remove item_drop26


