execute as @e[type=item,tag=activated_scroll] at @s run function props:effection/common/scroll/activated_scroll_effect

execute if score manosaba:data Gaming matches 1 run schedule function props:effection/common/scroll/scroll_particle 50t replace
