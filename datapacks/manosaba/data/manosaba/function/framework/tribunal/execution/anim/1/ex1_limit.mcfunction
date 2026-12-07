##special
#断头台限位
execute as @a[scores={ready=1,dead=0},tag=isExecuting] unless entity @s[y_rotation=55..135,x_rotation=-45..20] run tp @s -112.9 34 469.5 facing -114.5 34 469.5

##自调用
execute if score manosaba:data executeT matches 12.. if data storage manosaba:ex_equip {equip:1} run schedule function manosaba:framework/tribunal/execution/anim/1/ex1_limit 1t