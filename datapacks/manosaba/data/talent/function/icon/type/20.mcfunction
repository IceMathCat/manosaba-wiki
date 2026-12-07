#item replace entity @s container.34 with minecraft:barrier[\
#    custom_name={text:"「余音绕梁」",color:"#C0C0C0","bold":true},\
#   item_model="minecraft:cooked_chicken",\
#  lore=[\
#        {"text":""},\
#        {"text":"你擅长与他人分享食物带来的喜悦",color:"#C3C3C3"},\
#        {"text":"然而，过度的投入会让你感到沉重的负担",color:"#C3C3C3"},\
#        {"text":""},\
#        {text:"食用食物或饮用药水时，周围队友获得随机增益。频繁使用会加重负担，使效果失控，甚至反噬自身","color":"#C0C0C0"},\
#    ],\
#    custom_data={slotLimit:1b},\
#    !max_stack_size,\
#]
item replace entity @s container.34 with minecraft:barrier[\
    custom_name={text:"「狂嗜无度」",color:"#c16372","bold":true},\
    item_model="minecraft:red_bed",\
    lore=[\
        {"text":""},\
        {"text":"只有在药物的帮助下，你才能真正发挥出力量",color:"#c16372"},\
        {"text":"但是，任何药都会有后遗症，你能承受住吗",color:"#c16372"},\
        {"text":""},\
        {text:"初始携带药瓶，服药之后获得 +15% ⚔ 增益，但效果结束时会受到头晕影响","color":"#c16372"},\
    ],\
    custom_data={slotLimit:1b},\
    !max_stack_size,\
]