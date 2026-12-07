##仅支持单人

##优化版
#drop
execute at @s run summon item ~ ~ ~ {Tags:[uninitialized],Item:{id:structure_void}}
item replace block 1029 43 999 container.0 from entity @s container.4
execute at @s run data modify entity @n[type=item,tag=uninitialized] Item set from block 1029 43 999 Items[0]
tag @n[type=item,tag=uninitialized] remove uninitialized
#callback

#barrier replace
execute unless entity @s[scores={role=3,cereUnlock=1}] run item replace entity @s container.4 with minecraft:barrier[custom_name={text:"",color:"#4be2ff"},custom_data={slotLimit:1b},!max_stack_size,item_model="slot:hotbar"]
#ceremonial replace
execute as @s[scores={role=3,cereT=0,cereUnlock=1}] run function props_myc:regive/unique/ceremonial/ceremonial_regive
execute as @s[scores={role=3,cereT=1..,cereUnlock=1}] run function props_myc:regive/unique/ceremonial/ceremonial_actived_regive



