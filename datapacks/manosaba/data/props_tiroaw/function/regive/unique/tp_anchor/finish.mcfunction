
$execute if entity @e[limit=1,type=item_display,scores={num=$(num)}] run function manosaba:game/operation/num_assign
$execute if entity @e[limit=1,type=item_display,scores={num=$(num)}] run return 0

function props_tiroaw:give/unique/tp_cnchor/binded_tp_anchor with storage props_tirow:anchor
summon item_display ~ ~1 ~ {\
    billboard: "vertical",\
    NoGravity:true,\
    item:{\
        "id":glowstone,\
        components:{\
            enchantments:{unbreaking:3},\
        }\
    },\
    CustomName:"传送锚点",\
    Tags:[uninitialized,anchor],\
    Silent:true,\
    transformation: {\
        left_rotation: [0.0f, 1.0f, 0.0f, 0.0f], \
        right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], \
        scale: [0.2f, 0.2f, 0.2f], \
        translation: [0.0f, 0.0f, 0.0f] \
    }\
}
$scoreboard players set @n[tag=uninitialized,tag=anchor,type=item_display] num $(num)
tag @n[tag=uninitialized,tag=anchor,type=item_display] remove uninitialized