tag @s remove using_stone
tag @s add stone_attack
execute unless items entity @s weapon.mainhand stone \
unless items entity @s weapon.offhand stone \
at @s positioned ^ ^ ^1.8 unless entity @a[scores={ready=1,dead=0},distance=..1.5,tag=!stone_attack] \
run return fail

playsound minecraft:block.stone.break master @a ~ ~ ~ 1 1
execute at @s positioned ^ ^ ^1.8 run damage @p[scores={ready=1,dead=0},distance=..1.5,tag=!stone_attack] 12 player_attack by @s
execute if items entity @s weapon.mainhand stone run function clues:api/broken_item/broken_replace {\
    name:"碎石",\
    color:"white",\
    desc:"遍布裂纹的石材，似乎稍有用力便会解体",\
    item_model:"minecraft:cobblestone",\
}
execute unless items entity @s weapon.mainhand stone run function clues:api/broken_item/broken_replace {\
    name:"碎石",\
    color:"white",\
    desc:[{text:"遍布裂纹的石材，似乎稍有用力便会解体"}],\
    item_model:"minecraft:cobblestone",\
}
tag @s remove stone_attack