##自调用组件

# #debug
# say "select_cycle running..."

#select 所有edc状态为1的尸体
execute as @e[type=mannequin,tag=Corpse,scores={EditCorpse=1}] at @s run function manosaba:framework/corpse/relic/leave_range/leave_test with entity @s

#自调用
execute if entity @a[scores={ready=1,dead=0,EditCorpse=1..}] run schedule function manosaba:framework/corpse/relic/leave_range/select_cycle 5t