execute if score @s TalentSort matches 3 run effect clear @s[scores={dead=0}] nausea
execute if score @s TalentSort matches 3 run effect clear @s[scores={dead=0}] weakness
execute if score @s TalentSort matches 3 run effect clear @s[scores={dead=0}] slowness
execute unless score @s TalentSort matches 3 run effect give @s[scores={dead=0}] mining_fatigue infinite 1 true
execute unless score @s TalentSort matches 3 run tellraw @s [{"text":"呵，就凭你也敢染指？后悔去吧！",bold:true,color:"red"}]
execute unless score @s TalentSort matches 3 run item replace entity @s weapon.mainhand with air
execute as @s[scores={dead=0,TalentSort=3}] run function props_tiroaw:api/health_operation/data_get {"data":-4}
execute if score @s TalentSort matches 3 run effect give @s[scores={dead=0}] speed 10 2 true
execute if score @s TalentSort matches 3 run effect give @s[scores={dead=0}] night_vision 10 0 true
execute if score @s TalentSort matches 3 run effect give @s[scores={dead=0}] resistance 10 3 true
execute if items entity @s[scores={dead=0}] weapon.mainhand bow[custom_data={chivalrous:1b},damage=3] run function props_mtiao:break_give/chivalrous4