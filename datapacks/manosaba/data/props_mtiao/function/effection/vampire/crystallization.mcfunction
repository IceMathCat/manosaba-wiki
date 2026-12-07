tellraw @s[tag=vampire] [{"text":"担雪填井而已，被欲望操纵的可怜家伙","color":red,bold:true}]
#音效
execute at @s run playsound entity.phantom.ambient master @a[distance=..5] ~ ~ ~ 1.0 1.0
#撤销进度
advancement revoke @s only props_mtiao:blood_crystallization
#怕火效果（给标签触发进度筛选
tag @s add vampire
#减上限
attribute @s max_health base set 1
#伤害吸收
execute unless score @s TalentSort matches 4 run effect give @s absorption infinite 2 true
execute if score @s TalentSort matches 4 run effect give @s absorption infinite 6 true
#吸血鬼计时
execute unless score @s TalentSort matches 4 run scoreboard players set @s vampire 3600
execute if score @s TalentSort matches 4 run scoreboard players set @s vampire 7200
function props_mtiao:effection/vampire/vampire_tick
#粒子
function props_mtiao:effection/vampire/particle
#书
item replace entity @s weapon.mainhand with minecraft:amethyst_shard[\
        item_model="manosaba:parchment",\
        item_name="special_clue",\
        custom_name={"text":"血族须知",color:green,"bold":true},\
    lore=[\
        {text:"线索",color:"#A9E5FE",italic:true,bold:false},\
        {text:"该道具掉落物状态可被调查",color:gold,italic:false,bold:true},\
        {text:""},\
        [{"text":"⊱  ","italic":false,"color":"yellow"},{text:"被血液浸染的羊皮卷",color:"gray",bold:false,italic:false}],\
        [{"text":"     ","italic":false,"color":"yellow"},{text:"1.血族多舛也，久为血咒困，发之不详，前体锐脆，故难得见",color:"gray",bold:false,italic:false}],\
        [{"text":"     ","italic":false,"color":"yellow"},{text:"2.血族坚毅也，自受祖祉福，俄而皆不得入，有滴血复生之能",color:"gray",bold:false,italic:false}],\ 
        [{"text":"     ","italic":false,"color":"yellow"},{text:"3.血族自然也，非惟心所欲，先祖残形犹燃，至今不灭，况我辈孱懦之苗裔？",color:"gray",bold:false,italic:false}],\
        [{"text":"     ","italic":false,"color":"yellow"},{text:"拥有着强大的防御力和再生力，散发着不详的气息，转变期间十分脆弱，血脉稀薄的后代极度害怕火焰",color:"gray",bold:false,italic:false}],\
    ],\
        max_stack_size=1,\
        max_damage=5,\
        custom_data={surveyable:1b}\
        ]