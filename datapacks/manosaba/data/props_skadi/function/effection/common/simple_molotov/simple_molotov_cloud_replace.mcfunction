summon area_effect_cloud ~ ~ ~ {Radius:3,RadiusPerTick:0.008,Duration:200,custom_particle:{type:flame},potion_contents:{custom_effects:[{id:unluck,duration:2,amplifier:102,show_particles:0b}]}}
function clues:api/broken_item/broken_summon {\
        name:"破碎的试剂瓶",\
        color:"green",\
        desc:[{"text":"一个已经破碎的透明试剂瓶，曾经装有某种液体；里面也有烧焦布料和火柴头的痕迹",color:"gray",italic:false,bold:false}],\
        item_model:"minecraft:glass_bottle",\
    }
kill @s





