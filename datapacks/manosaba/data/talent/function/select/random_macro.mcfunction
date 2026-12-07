#重复性检验
$execute if entity @a[scores={ready=1,TalentSort=$(talent_test)}] run return fail

#if success -> set value
$scoreboard players set @s TalentSort $(talent_test)
