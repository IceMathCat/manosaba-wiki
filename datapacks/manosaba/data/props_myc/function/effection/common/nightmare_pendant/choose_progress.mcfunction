##自调用组件

execute as @a[scores={ready=1,dead=0,nightmareChoosing=2..,nightmareChoose=1..}] run function props_myc:effection/common/nightmare_pendant/cast_effect

#zdy
execute if entity @a[scores={ready=1,dead=0,nightmareChoosing=1..}] run schedule function props_myc:effection/common/nightmare_pendant/choose_progress 5t