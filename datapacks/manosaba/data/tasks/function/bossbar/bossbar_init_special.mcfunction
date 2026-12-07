#任务条初始化 
bossbar remove task_special
$bossbar add task_special [{text:"●",color:white,bold:true},{text:" $(task_name) ",color:"$(color)",bold:true},{text:" ●",color:white,bold:true}]
bossbar set task_special players @a
$bossbar set minecraft:task_special max $(total)
bossbar set minecraft:task_special style notched_12
bossbar set minecraft:task_special visible true