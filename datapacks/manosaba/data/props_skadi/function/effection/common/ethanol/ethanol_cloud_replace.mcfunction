summon area_effect_cloud ~ ~ ~ {Tags:["ignitable"],Radius:2,RadiusPerTick:0.005,Duration:200,custom_particle:{type:splash},potion_contents:{custom_color:8647166}}
function clues:api/broken_item/broken_summon {\
        name:"破碎的试剂瓶",\
        color:"green",\
        desc:[{"text":"一个已经破碎的透明试剂瓶，曾经装有某种液体",color:"gray",italic:false,bold:false}],\
        item_model:"minecraft:glass_bottle",\
    }
kill @s