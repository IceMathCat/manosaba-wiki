execute unless score @s TalentSort matches 3 run effect give @s[scores={dead=0}] slowness infinite 1 true
execute unless score @s TalentSort matches 3 run tellraw @s [{"text":"呵，就凭你也敢染指？后悔去吧！",bold:true,color:"red"}]
execute unless score @s TalentSort matches 3 run item replace entity @s weapon.mainhand with air
execute as @s[scores={dead=0,TalentSort=3}] run function props_tiroaw:api/health_operation/data_get {"data":-2}
execute if items entity @s[scores={dead=0}] weapon.mainhand bow[custom_data={chivalrous:1b},damage=1] run function props_mtiao:break_give/chivalrous2