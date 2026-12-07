##接收参数 task:data (num)

#temporary tag(-,All)
tag @a remove private_task_assign
#temporary tag(+)
$tag @a[scores={num=$(num),ready=1,dead=0,punishPos=0}] add private_task_assign

$execute unless entity @a[tag=private_task_assign] as @a[scores={num=$(num),ready=1,dead=0,punishPos=1..}] run function tasks:task_frame/task_flow/notask_record

execute unless entity @a[tag=private_task_assign] run return 0

#随机任务序号
execute store result score @a[tag=private_task_assign,scores={taskType=2}] taskNum run random value 1..5
execute store result score @a[tag=private_task_assign,scores={taskType=3}] taskNum run random value 1..15

##任务分配
#任务类型2：调查类
#1
execute as @a[tag=private_task_assign,scores={taskType=2,taskNum=1}] run function tasks:private/survey/1_find_book/survey1_start with storage task:data
#2
execute as @a[tag=private_task_assign,scores={taskType=2,taskNum=2}] run function tasks:private/survey/2_prison/survey2_start with storage task:data
#3
execute as @a[tag=private_task_assign,scores={taskType=2,taskNum=3}] run function tasks:private/survey/3_fix_cover/survey3_start with storage task:data
#4
execute as @a[tag=private_task_assign,scores={taskType=2,taskNum=4}] run function tasks:private/survey/4_clear_showerroom/survey4_start with storage task:data
#5
execute as @a[tag=private_task_assign,scores={taskType=2,taskNum=5}] run function tasks:private/survey/5_check_furnace/survey5_start with storage task:data

#任务类型3：探索类
#1
execute as @a[tag=private_task_assign,scores={taskType=3,taskNum=1}] run function tasks:private/explore/1_atrium/explore1_start with storage task:data
#2
execute as @a[tag=private_task_assign,scores={taskType=3,taskNum=2}] run function tasks:private/explore/2_lobby1f/explore2_start with storage task:data
#3
execute as @a[tag=private_task_assign,scores={taskType=3,taskNum=3}] run function tasks:private/explore/3_showerroom/explore3_start with storage task:data
#4
execute as @a[tag=private_task_assign,scores={taskType=3,taskNum=4}] run function tasks:private/explore/4_burnroom/explore4_start with storage task:data
#5
execute as @a[tag=private_task_assign,scores={taskType=3,taskNum=5}] run function tasks:private/explore/5_noahstudio/explore5_start with storage task:data
#6
execute as @a[tag=private_task_assign,scores={taskType=3,taskNum=6}] run function tasks:private/explore/6_library/explore6_start with storage task:data
#7
execute as @a[tag=private_task_assign,scores={taskType=3,taskNum=7}] run function tasks:private/explore/7_punishmentroom/explore7_start with storage task:data
#8
execute as @a[tag=private_task_assign,scores={taskType=3,taskNum=8}] run function tasks:private/explore/8_museum/explore8_start with storage task:data
#9
execute as @a[tag=private_task_assign,scores={taskType=3,taskNum=9}] run function tasks:private/explore/9_receptionroom/explore9_start with storage task:data
#10
execute as @a[tag=private_task_assign,scores={taskType=3,taskNum=10}] run function tasks:private/explore/10_playroom/explore10_start with storage task:data
#11
execute as @a[tag=private_task_assign,scores={taskType=3,taskNum=11}] run function tasks:private/explore/11_lobby2f/explore11_start with storage task:data
#12
execute as @a[tag=private_task_assign,scores={taskType=3,taskNum=12}] run function tasks:private/explore/12_liveroom1f/explore12_start with storage task:data
#13
execute as @a[tag=private_task_assign,scores={taskType=3,taskNum=13}] run function tasks:private/explore/13_liveroom2f/explore13_start with storage task:data
#14
execute as @a[tag=private_task_assign,scores={taskType=3,taskNum=14}] run function tasks:private/explore/14_infirmary/explore14_start with storage task:data
#15
execute as @a[tag=private_task_assign,scores={taskType=3,taskNum=15}] run function tasks:private/explore/15_guestroom/explore15_start with storage task:data

##组件尾
#temporary tag (-,All)
tag @a remove private_task_assign

