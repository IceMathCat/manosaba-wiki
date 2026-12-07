#2t延迟给物品
tag @s add CreativeAIUsed
execute if items entity @s weapon.mainhand minecraft:gunpowder[custom_data={creative_ai:1b}] run schedule function props_skadi:regive/common/creative_ai/mainhand 1t
execute if items entity @s weapon.offhand minecraft:gunpowder[custom_data={creative_ai:1b}] run schedule function props_skadi:regive/common/creative_ai/offhand 1t




advancement revoke @s only props_skadi:creative_ai
playsound minecraft:block.note_block.bit player @a ~ ~ ~ 1 1.4
execute unless score @s CreativeAIUseC matches 1.. run tellraw @s [{"text":"初次见面，主人！我是由","color":"aqua"},{"text":"unknown","bold":true,"color":"black","obfuscated":true},{"text":"开发的人工智能模型，让我来当你的小帮手！","color":"aqua"}]
#获取数据
execute store result score @s CreativeAICheckHunger run data get entity @s foodLevel
execute store result score @s CreativeAICheckHealth run data get entity @s Health
#根据阵营结算结果
execute unless score @s CreativeAIUseC matches 2.. run function props_skadi:effection/common/creative_ai/creative_ai_regular

execute if score @s role matches 1 if score @s CreativeAIUseC matches 1..2 run function props_skadi:effection/common/creative_ai/creative_ai_regular
execute if score @s role matches 1 if score @s CreativeAIUseC matches 3 run function props_skadi:effection/common/creative_ai/creative_ai_warn
execute if score @s role matches 1 if score @s CreativeAIUseC matches 4.. run function props_skadi:effection/common/creative_ai/creative_ai_kill

execute unless score @s role matches 1 if score @s CreativeAIUseC matches 2..6 run function props_skadi:effection/common/creative_ai/creative_ai_evil
execute unless score @s role matches 1 if score @s CreativeAIUseC matches 7.. run function props_skadi:effection/common/creative_ai/creative_ai_destroy
#增加一次计数
scoreboard players add @s CreativeAIUseC 1