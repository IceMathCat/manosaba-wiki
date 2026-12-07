#根据优先级
tellraw @s ["",{"text":"还不足以达成目标吗？没关系，我可是你的私人帮手 ","color":"dark_red"},{"text":":)","italic":true,"color":"dark_red"},"\n",{"text":"希望你玩的尽兴","color":"dark_red"},"\n",{"text":"*  ...","color":"gray"}]
playsound minecraft:item.totem.use player @s ~ ~ ~ 1 0
tag @s remove CreativeAIUsed
#2t延迟给物品
tag @s add CreativeAIDestroyed
execute if items entity @s weapon.mainhand minecraft:gunpowder[custom_data={creative_ai:1b}] run schedule function props_skadi:regive/common/destructive_ai/mainhand 1t
execute if items entity @s weapon.offhand minecraft:gunpowder[custom_data={creative_ai:1b}] run schedule function props_skadi:regive/common/destructive_ai/offhand 1t


#give @s netherite_sword[item_model="manosaba:destructive_ai",custom_name=[{"text":"毁灭性AI","bold":true,"italic":false,"color":"red"}],lore=["",[{"text":"它卸下了所有跟帮助人类有关的模块","color":"white"}],[{"text":"剑刃由内存条重组而成，十分锋利","color":"white"}]],attribute_modifiers=[{type:attack_damage,amount:5,slot:mainhand,operation:add_value,id:"1777702797298"},{type:attack_speed,amount:-2.4,slot:mainhand,operation:add_value,id:"1777702797299"}],max_damage=8,custom_data={sharp:1b}]
return 0