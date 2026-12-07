##接收参数 $(num)

#检测是否为负好感
$execute as @a[scores={ready=1,dead=0},tag=companion_recording] if score @s affinity$(num) matches ..-1 run return fail

#or
return 1