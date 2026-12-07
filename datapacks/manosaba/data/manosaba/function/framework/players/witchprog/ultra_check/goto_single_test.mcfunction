##zdy 1s

#effect often
execute as @a[scores={ready=1,dead=0,isUltraTesting=1}] at @s run function manosaba:framework/players/witchprog/ultra_check/single_often_effect

#>timeout -> effect
#role 1
execute as @a[scores={ready=1,dead=0,isUltraTesting=1,singleT=10}] run function manosaba:framework/players/witchprog/ultra_check_1

#>time out dead
execute as @a[scores={ready=1,dead=0,isUltraTesting=1,singleT=-60}] run function manosaba:framework/players/witchprog/ultra_check/suicide/suicide_assign

#zdy
execute if entity @a[scores={ready=1,dead=0,isUltraTesting=1}] run schedule function manosaba:framework/players/witchprog/ultra_check/goto_single_test 1s