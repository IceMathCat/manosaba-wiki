##掉落物生成
execute at @s run summon item ~ ~ ~ {Tags:[uninitialized],Item:{id:music_disc_11},PickupDelay:5}
$data modify entity @n[type=item,tag=uninitialized] Item set from block 1027 41 $(posZ) Items[$(item_num)]
tag @n[type=item,tag=uninitialized] remove uninitialized
execute at @s run playsound minecraft:block.amethyst_block.step master @a ~ ~ ~ 2
execute at @s run particle witch ~ ~ ~ 0.1 0.1 0.1 1 10 force

$execute if block 1027 41 $(posZ) barrel{Items:[{Slot:$(item_num)b,components:{"minecraft:item_name":"unique"}}]} run data modify block 1027 41 $(posZ) Items[$(item_num)] set from block 1027 44 $(posZ) Items[$(item_num)]

tellraw @s {"text":"获得了物资奖励",color:green}


