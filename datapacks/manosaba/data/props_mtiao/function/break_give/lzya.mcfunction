#sound
playsound entity.item.break ambient @a ~ ~ ~ 1
#replace item
item replace entity @s weapon.mainhand with minecraft:amethyst_shard[\
        item_model="manosaba:darkened_yourworth",\
        item_name="special_clue",\
        custom_name={"text":"黯淡的白笛",color:gray},\
        lore=[\
        {"text":"曾经闪耀着月之光的白色哨笛","color":"dark_gray","italic":false,"bold":false},\
        {"text":"在过度的使用之后，已然变得黯淡","color":"gray","italic":false,"bold":false},\
        {"text":"虽然已经没有能力再吹响它，但是或许可以当作某种证据","color":"gray","italic":false,"bold":false},\
        {"text":"不过依旧能听到这样的低语：","color":"white","italic":false,"bold":false},\
        {"text":"“这东西设定上根本不会坏啊————！”","color":"white","italic":false,"bold":false},\
        {"text":">>该道具掉落物状态可被调查<<",color:red,italic:false,bold:false},\
        {"text":"surveyable",color:green,italic:true,bold:true}],\
        max_stack_size=1,\
        max_damage=4,\
        custom_data={surveyable:1b}\
        ]
        