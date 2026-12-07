##组件头
#魔耗
scoreboard players remove @s MP 20
#cd
scoreboard players set @s cd1 10

##效果
execute if entity @s[predicate=magics:8_invisibility/magic8a_uninv] run function magics:effection/8_invisibility/magic8a_uninv
execute if entity @s[predicate=!magics:8_invisibility/magic8a_uninv] run effect give @s speed 1 3 true
execute if entity @s[scores={magic2=1,cd2=1..}] run scoreboard players remove @s cd2 1