give @s minecraft:crossbow[\
    item_model="manosaba:stun_gun",\
    custom_name={text:"审判之铳",color:"gold",bold:true},\
    lore=[\
        {text:""},\
        {text:"电磁驱动机簧，两发即止",color:white,bold:false,italic:true},\
        "",\
        {text:"设定为低功率近防模式",color:gray,bold:false,italic:true},\
        {text:"击中目标可使其短暂丧失行动能力",color:gray,bold:false,italic:true},\
        {text:"弹药耗尽后需回充，否则无法继续使用",color:gray,bold:false,italic:true},\
        "",\
        {text:"持有时需保持敬畏之心。亵渎审判者，必将自食其果。",color:dark_red,bold:false,italic:true},\
        "",\
        {text:"weapon/magical props",color:"red",bold:true,italic:true}\
    ],\
    max_stack_size=1,\
    damage=0,\
    max_damage=2,\
    custom_data={stun_gun:1},\
    use_cooldown={\
        seconds:0.5,\
        cooldown_group:"stun_gun"\
    }\
] 1

function props_anan:effection/stun_gun/stun_init