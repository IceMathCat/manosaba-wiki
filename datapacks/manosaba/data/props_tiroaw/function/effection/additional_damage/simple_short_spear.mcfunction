##获取攻击对象
function props_tiroaw:asks/common/attack_detect/backstab

damage @p[tag=be_attacked] 16 player_attack by @s
execute if entity @p[tag=be_attacked] run function clues:api/broken_item/broken_replace {\
    name:"断裂的简易短矛",\
    color:"white",\
    desc:[{text:"一根折断的中庭栅栏，其尖端留有少量血液"}],\
    item_model:"manosaba:broken_simple_short_spear",\
}
tag @a remove be_attacked
advancement revoke @s only props_tiroaw:simple_short_spear