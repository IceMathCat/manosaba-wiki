advancement revoke @s only props_tiroaw:bandage
execute unless score @s bleed_degree matches 1.. run return 0

execute if score @s bleed_degree matches 1 run return run function damage:damages/bleed_damage/bleed_clear
##治疗无效反馈
execute if score @s bleed_degree matches 3 run return run tellraw @s [{text:"* ",color:white,italic:false},{text:"异常状态:",color:yellow,italic:true},{text:"『静脉出血』",color:dark_red,italic:true,bold:true,hover_event:{action:"show_text",value:[{text:"静脉出血需使用医疗包或加压止血带治愈",color:gray}]}},{text:" 未见好转",color:yellow,italic:true,bold:false}]
execute if score @s bleed_degree matches 4.. run return run tellraw @s [{text:"* ",color:white,italic:false},{text:"异常状态:",color:yellow,italic:true},{text:"『大出血』",color:dark_red,italic:true,bold:true,hover_event:{action:"show_text",value:[{text:"大出血需使用加压止血带治愈",color:gray}]}},{text:" 未见好转",color:yellow,italic:true,bold:false}]

scoreboard players remove @s bleed_degree 1
tellraw @s [{text:"* ",color:white,italic:false},{text:"异常状态:",color:yellow,italic:true},{text:"『浅表出血 II』",color:dark_red,italic:true,bold:true,hover_event:{action:"show_text",value:[{text:"浅表性出血，缓慢损失生命值，较容易自愈",color:gray}]}},{text:" 已变更为 ",color:green,italic:true,bold:false},{text:"『浅表出血 I』",color:dark_red,italic:true,bold:true,hover_event:{action:"show_text",value:[{text:"浅表性出血，缓慢损失生命值，容易自愈",color:gray}]}}]
