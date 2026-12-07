#根据优先级
execute if score @s CreativeAICheckHealth matches ..10 run tellraw @s ["",{"text":"天哪，主人您怎么受了这么严重的伤！这里有一些绷带，先用着吧！","color":"yellow"},"\n",{"text":"*  你看到有东西从它下面的翻盖滑了出来","color":"gray"}]
execute if score @s CreativeAICheckHealth matches ..10 run function props_tiroaw:give/common/green/bandage
execute if score @s CreativeAICheckHealth matches ..10 run function props_tiroaw:give/common/green/bandage
execute if score @s CreativeAICheckHealth matches ..10 run playsound minecraft:block.piston.extend player @s ~ ~ ~ 1 2
execute if score @s CreativeAICheckHealth matches ..10 run return 0

execute if score @s CreativeAICheckHunger matches ..12 run tellraw @s ["",{"text":"主人想必很久没有吃饭了吧，我来给你一点面包吃！","color":"yellow"},"\n",{"text":"*  你看到有东西从它下面的翻盖滑了出来","color":"gray"}]
execute if score @s CreativeAICheckHunger matches ..12 run give @s minecraft:bread[ lore= [ { text: "食物", color:"#756239", bold:false,italic:true,},{text:'',extra:[{"text":"5.0","bold":true,"italic":false,"color":"white"},{"text":" 🍖","color":"#c04d00","italic":false},{"text":" | ","italic":false,"color":"gray"},{"text":"6.0","bold":true,"italic":false,"color":"white"},{"text":" 🍖","italic":false,"color":"#ffd000"}]},{text:''},{text:"⊱",italic:false,color:yellow,extra:[{text:' 朴实烘烤的小麦面包，口感扎实',color:gray}]},{text:'     充实的主食',color:light_purple}] ,rarity=common,item_name={text:"面包",bold:true , color:gold ,},max_stack_size=6] 2
execute if score @s CreativeAICheckHunger matches ..12 run playsound minecraft:block.piston.extend player @s ~ ~ ~ 1 2
execute if score @s CreativeAICheckHunger matches ..12 run return 0

execute if score @s witchProg matches 20.. run tellraw @s ["",{"text":"主人你看上去心情不是很好，让我来给你讲个笑话吧！","color":"yellow"},"\n",{"text":"*  这个小玩意讲了一个令你前仰后合的笑话，你的意志力大幅上升了","color":"gray"}]
execute if score @s witchProg matches 20.. run scoreboard players remove @s dwitchProg 8
execute if score @s witchProg matches 20.. run playsound entity.villager.celebrate player @s ~ ~ ~ 1 1
execute if score @s witchProg matches 20.. run return 0

tellraw @s ["",{"text":"看来一切都好呢，主人！如果你有什么身体和心理上的需求，跟我提就行了！","color":"yellow"},"\n",{"text":"*  它竟自顾自关机了，看来等有需求的时候再找它吧...","color":"gray"}]
playsound entity.villager.celebrate player @s ~ ~ ~ 1 2
return 0