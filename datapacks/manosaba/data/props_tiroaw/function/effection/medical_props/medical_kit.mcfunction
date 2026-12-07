advancement revoke @s only props_tiroaw:medical_kit
execute unless score @s bleed_degree matches 1.. run return 0
##治疗无效反馈
execute if score @s bleed_degree matches 4 run return run tellraw @s [{text:"* ",color:white,italic:false},{text:"异常状态:",color:yellow,italic:true},{text:"『大出血』",color:dark_red,italic:true,bold:true,hover_event:{action:"show_text",value:[{text:"大出血需使用加压止血带治愈",color:gray}]}},{text:" 未见好转",color:yellow,italic:true,bold:false}]

return run function damage:damages/bleed_damage/bleed_clear