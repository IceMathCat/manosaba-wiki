#接收参数 $(sort_test)

#重复性检验
$execute if entity @a[scores={ready=1,MagicSort=$(sort_test)}] run return fail

#if success -> set value
$scoreboard players set @s MagicSort $(sort_test)