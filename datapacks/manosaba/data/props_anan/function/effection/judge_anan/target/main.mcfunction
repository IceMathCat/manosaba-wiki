function props_anan:load
execute unless entity @s[tag=dny_anan_oures] run tellraw @s {"text":"此武器与你无缘","color":"red"}
execute unless entity @s[tag=dny_anan_oures] run return 0

# 根据潜行状态分流
execute if predicate props_anan:is_sneaking run function props_anan:effection/judge_anan/target/th_main
execute unless predicate props_anan:is_sneaking run function props_anan:effection/judge_anan/target/jd_main