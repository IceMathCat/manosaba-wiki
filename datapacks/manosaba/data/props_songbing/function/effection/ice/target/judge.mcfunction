function props_songbing:load
execute unless entity @s[tag=hielo] run tellraw @s {"text":"不想被冻死就离远些","color":"#56DBFF"}
execute unless entity @s[tag=hielo] run return 0

# 根据手上状态分流
execute if predicate props_songbing:is_mainhand run function props_songbing:effection/ice/target/fr_main
execute unless predicate props_songbing:is_mainhand run function props_songbing:effection/ice/target/gl_main