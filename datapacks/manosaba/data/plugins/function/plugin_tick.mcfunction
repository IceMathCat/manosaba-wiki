execute if score manosaba:data judging matches 1 if score manosaba:data surveyT matches 0 run \
return run execute if score manosaba:data Gaming matches 1 run schedule function plugins:plugin_tick 1t

#典狱长饰品（废案）
#execute as @a[scores={ready=1,dead=0}] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:warden"] \
#if predicate {\
#    condition:"entity_properties",entity:"this",\
#    predicate:{\
#        type_specific:{\
#            type:"player",\
#            input:{sneak:true}\
#        }\
#    }\
#} at @s run function plugins:effect/warden/warden_give_effect
#execute as @a[scores={ready=1,dead=0}] unless items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:warden"] \
#at @s run function plugins:effect/warden/warden_remove_effect
#execute as @a[scores={ready=1,dead=0}] \
#if predicate {\
#    condition:"entity_properties",entity:"this",\
#    predicate:{\
#        type_specific:{\
#            type:"player",\
#            input:{sneak:false}\
#        }\
#    }\
#} at @s run function plugins:effect/warden/warden_remove_effect


#艾玛-雪莉-汉娜 效果重置
scoreboard players set @a pluginEmaHannaSherii 2

#可可饰品
execute as @a[scores={ready=1,dead=0}] at @s run function plugins:effect/koko/koko_effect

##自调用
execute if score manosaba:data Gaming matches 1 run schedule function plugins:plugin_tick 1t
