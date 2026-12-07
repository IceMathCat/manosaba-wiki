#初始化
scoreboard players set @s count_a 0
scoreboard players set @s count_b 0
#检查栏位
#武器
execute as @s if entity @s[nbt={Inventory:[{Slot:0b,id:"minecraft:blaze_rod"}]}] run scoreboard players add @s count_a 1
execute as @s if entity @s[nbt={Inventory:[{Slot:1b,id:"minecraft:blaze_rod"}]}] run scoreboard players add @s count_a 1
execute as @s if entity @s[nbt={Inventory:[{Slot:2b,id:"minecraft:blaze_rod"}]}] run scoreboard players add @s count_a 1
execute as @s if entity @s[nbt={Inventory:[{Slot:3b,id:"minecraft:blaze_rod"}]}] run scoreboard players add @s count_a 1
execute as @s if entity @s[nbt={Inventory:[{Slot:99b,id:"minecraft:blaze_rod"}]}] run scoreboard players add @s count_a 1
#防具
execute as @s if items entity @s armor.head leather_helmet run scoreboard players add @s count_b 1
execute as @s if items entity @s armor.chest leather_chestplate run scoreboard players add @s count_b 1
execute as @s if items entity @s armor.legs leather_leggings run scoreboard players add @s count_b 1
execute as @s if items entity @s armor.feet leather_boots run scoreboard players add @s count_b 1
#比较
execute as @s if score @s count_a > @s count_b run effect give @s strength 10 0 true
execute as @s if score @s count_b > @s count_a run effect give @s resistance 10 0 true
execute as @s if score @s count_a = @s count_b run effect give @s speed 10 0 true
#撤销进度
advancement revoke @s only props_mtiao:hold
scoreboard players set @s count_a 0
scoreboard players set @s count_b 0