execute if score manosaba:data judging matches 1 if score manosaba:data surveyT matches 0 run \
execute if score manosaba:data Gaming matches 1 run schedule function plugins:plugin_sec 1s

#艾玛饰品
execute as @a[scores={ready=1,dead=0}] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:ema"] \
at @s run function plugins:effect/ema/ema_check_arround

#奈叶香饰品
execute as @a[scores={ready=1,dead=0}] if items entity @s container.30 minecraft:popped_chorus_fruit[item_model="plugin:nanoka"] \
at @s run function plugins:effect/nanoka/nanoka_check_arround

#汉娜饰品
execute as @a[scores={ready=1,dead=0}] if items entity @s container.30 minecraft:popped_chorus_fruit[item_model="plugin:hanna"] \
at @s run function plugins:effect/hanna/hanna_give_effect
execute as @a[scores={ready=1,dead=0}] unless items entity @s container.30 minecraft:popped_chorus_fruit[item_model="plugin:hanna"] \
at @s run function plugins:effect/hanna/hanna_remove_effect

#雪莉饰品
execute as @a[scores={ready=1,dead=0}] if items entity @s container.27 minecraft:popped_chorus_fruit[item_model="plugin:sherii"] \
at @s run function plugins:effect/sherii/sherii_give_effect
execute as @a[scores={ready=1,dead=0}] unless items entity @s container.27 minecraft:popped_chorus_fruit[item_model="plugin:sherii"] \
at @s run function plugins:effect/sherii/sherii_remove_effect

#蕾雅饰品
execute as @a[scores={ready=1,dead=0}] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:reia"] \
at @s run function plugins:effect/reia/reia_check

#梅露露饰品
execute as @a[scores={ready=1,dead=0}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:meruru"] \
at @s run function plugins:effect/meruru/meruru_check

#米莉亚饰品
execute as @a[scores={ready=1,dead=0}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:miria"] \
at @s run function plugins:effect/miria/miria_check

#安安饰品
execute as @a[scores={ready=1,dead=0}] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:anan"] \
run scoreboard players remove @a pluginAnanTimer 1
scoreboard players remove @a[scores={ready=1,dead=0}] pluginAnanEffect 1
execute as @a[scores={ready=1,dead=0,HP=..10,pluginAnanTimer=..0}] \
if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:anan"] \
at @s run function plugins:effect/anan/anan_check
execute as @a[scores={ready=1,dead=0,pluginAnanEffect=1..}] run function plugins:effect/anan/anan_start
execute as @a[scores={ready=1,dead=0,pluginAnanEffect=..0}] run function plugins:effect/anan/anan_end

#诺亚饰品
execute as @a[scores={ready=1,dead=0}] if items entity @s container.30 minecraft:popped_chorus_fruit[item_model="plugin:noa"] \
at @s run function plugins:effect/noa/noa_check

#雪-艾玛
execute as @a[scores={ready=1,dead=0}] \
if items entity @s container.27 minecraft:popped_chorus_fruit[item_model="plugin:yuki"] \
if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:ema"] \
at @s run function plugins:effect/linkage/yuki_ema/yuki_ema_check

#希罗-艾玛
execute as @a[scores={ready=1,dead=0}] \
if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] \
if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:ema"] \
at @s run function plugins:effect/linkage/hiro_ema/hiro_ema_check

#希罗-雪-艾玛
execute as @a[scores={ready=1,dead=0}] \
if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] \
if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:ema"] \
if items entity @s container.27 minecraft:popped_chorus_fruit[item_model="plugin:yuki"] \
at @s run function plugins:effect/linkage/hiro_yuki_ema/hiro_yuki_ema_effect

#雪-梅露露-典狱长
execute as @a[scores={ready=1,dead=0}] \
if items entity @s container.27 minecraft:popped_chorus_fruit[item_model="plugin:yuki"] \
if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:meruru"] \
if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:warden"] \
at @s run function plugins:effect/linkage/yuki_meruru_warden/yuki_meruru_warden_effect

#诺亚-安安
execute as @a[scores={ready=1,dead=0}] \
if items entity @s container.30 minecraft:popped_chorus_fruit[item_model="plugin:noa"] \
if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:anan"] \
at @s run function plugins:effect/linkage/noa_anan/noa_anan_effect
execute as @a[scores={ready=1,dead=0}] \
unless items entity @s container.30 minecraft:popped_chorus_fruit[item_model="plugin:noa"] \
at @s run function plugins:effect/linkage/noa_anan/noa_anan_remove
execute as @a[scores={ready=1,dead=0}] \
unless items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:anan"] \
at @s run function plugins:effect/linkage/noa_anan/noa_anan_remove

#汉娜-雪莉
execute as @a[scores={ready=1,dead=0}] \
if items entity @s container.30 minecraft:popped_chorus_fruit[item_model="plugin:hanna"] \
if items entity @s container.27 minecraft:popped_chorus_fruit[item_model="plugin:sherii"] \
at @s run function plugins:effect/linkage/hanna_sherii/hanna_sherii_effect
execute as @a[scores={ready=1,dead=0}] \
unless items entity @s container.30 minecraft:popped_chorus_fruit[item_model="plugin:hanna"] \
at @s run function plugins:effect/linkage/hanna_sherii/hanna_sherii_remove
execute as @a[scores={ready=1,dead=0}] \
unless items entity @s container.27 minecraft:popped_chorus_fruit[item_model="plugin:sherii"] \
at @s run function plugins:effect/linkage/hanna_sherii/hanna_sherii_remove
execute as @a[scores={ready=1,dead=1}] run function plugins:effect/linkage/hanna_sherii/hanna_sherii_check

#玛格-梅露露
execute as @a[scores={ready=1,dead=0}] \
if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:meruru"] \
if items entity @s container.27 minecraft:popped_chorus_fruit[item_model="plugin:maago"] \
at @s run function plugins:effect/linkage/maago_meruru/maago_meruru_check

#米莉亚-安安
execute as @a[scores={ready=1,dead=0},x=501,y=16,z=467,dx=24,dy=10,dz=28] \
if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:miria"] \
if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:anan"] \
at @s run function plugins:effect/linkage/miria_anan/miria_anan_check

#艾玛-梅露露
execute as @a[scores={ready=1,dead=0}] \
if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:ema"] \
if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:meruru"] \
at @s run function plugins:effect/linkage/ema_meruru/ema_meruru_check

##自调用
execute if score manosaba:data Gaming matches 1 run schedule function plugins:plugin_sec 1s
