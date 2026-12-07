tag @s add highlighter
execute if items entity @s weapon.mainhand minecraft:gold_nugget[item_model="manosaba:highlighter"] run schedule function props_songbing:regive/common/highlighter/highlighter_mainhand 2t replace
execute if items entity @s weapon.offhand minecraft:gold_nugget[item_model="manosaba:highlighter"] run schedule function props_songbing:regive/common/highlighter/highlighter_offhand 2t replace
scoreboard players enable @s color_select
playsound item.brush.brushing.gravel master @s ~ ~ ~
advancement revoke @s only props_songbing:palette_use
tellraw @s {text:"选择画笔要装填的颜色……",color:aqua,bold:true}
tellraw @s [{text:"你当前拥有:",color:aqua}]
tellraw @s [{score:{"name":"@s","objective":"yellow_dye_count"},color:yellow},{text:"份黄色颜料",color:yellow}]
#tellraw @s [{score:{"name":"@s","objective":"red_dye_count"},color:red},{text:"份红色颜料",color:red}]
tellraw @s [{score:{"name":"@s","objective":"blue_dye_count"},color:blue},{text:"份蓝色颜料",color:blue}]
tellraw @s [{score:{"name":"@s","objective":"purple_dye_count"},color:dark_purple},{text:"份紫色颜料",color:dark_purple}]
tellraw @s {text:"[黄]",color:yellow,bold:true,click_event:{"action":"run_command","command":"trigger color_select set 0"},hover_event:{"action":"show_text","value":{text:"长时间的令离你最近的玩家发光",color:yellow,bold:true}}}
#tellraw @s {text:"[红]",color:red,bold:true,click_event:{"action":"run_command","command":"trigger color_select set 1"},hover_event:{"action":"show_text","value":{text:"",color:red,bold:true}}}
tellraw @s {text:"[蓝]",color:blue,bold:true,click_event:{"action":"run_command","command":"trigger color_select set 2"},hover_event:{"action":"show_text","value":{text:"为距离你三格以内的玩家附加暂时少量伤害吸收效果与抗性提升效果",color:blue,bold:true}}}
tellraw @s {text:"[紫]",color:dark_purple,bold:true,click_event:{"action":"run_command","command":"trigger color_select set 3"},hover_event:{"action":"show_text","value":{text:"发射一枚颜料子弹，长时间禁锢被命中玩家，并令目标处于无敌状态",color:dark_purple,bold:true}}}
execute as @s if score @s color_select matches 0 run tellraw @s {text:"你的画笔当前染成黄色……",color:yellow,italic:true}
#execute as @s if score @s color_select matches 1 run tellraw @s {text:"你的画笔当前染成红色……",color:red,italic:true}
execute as @s if score @s color_select matches 2 run tellraw @s {text:"你的画笔当前染成蓝色……",color:blue,italic:true}
execute as @s if score @s color_select matches 3 run tellraw @s {text:"你的画笔当前染成紫色……",color:dark_purple,italic:true}

schedule function props_songbing:effection/highlight/palette_end 2t replace
