
#sound
playsound minecraft:block.glass.break ambient @a ~ ~ ~ 2 0.2

#area cloud
summon area_effect_cloud ~ ~ ~ {Radius:4,RadiusPerTick:0.0025,Duration:400,custom_particle:{type:item,item:diorite},Tags:["ticl4_pool","summon"]}

#poof
particle poof ~ ~ ~ 0.5 0.5 0.5 0.2 128 force

#clue
function clues:api/broken_item/broken_summon {\
        name:"破碎的试剂瓶",\
        color:"dark_purple",\
        desc:[{"text":"一个已经破碎的茶色试剂瓶，曾经装有某种液体",color:"white",italic:false,bold:false}],\
        item_model:"minecraft:brown_candle",\
    }

#area cloud T init
scoreboard players set @e[type=area_effect_cloud,tag=ticl4_pool,tag=summon] ticl4SusT 20
#summon tag (-)
tag @e[type=area_effect_cloud,tag=ticl4_pool,tag=summon] remove summon

#function pool progress
schedule function props_myc:effection/common/ticl4/ticl4_pool 10t replace

#tail
kill @n[type=item,tag=ticl4_display]
kill @s