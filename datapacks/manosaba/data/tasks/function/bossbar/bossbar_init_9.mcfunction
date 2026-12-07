##传参 $task_name 任务名称 $color 任务颜色

#任务条初始化
bossbar remove task9
$bossbar add task9 [{text:"●",color:white,bold:true},{text:" 任务  ",color:"#ff983d",bold:true},{score:{name:"manosaba:data",objective:"taskC"},color:"#f54848"},{text:" - ",color:yellow,bold:true},{text:" $(task_name) ",color:"$(color)",bold:true},{text:" ●",color:white,bold:true}]
bossbar set task9 players @a[scores={num=9}]
bossbar set minecraft:task9 max 150
bossbar set minecraft:task9 style notched_12
bossbar set minecraft:task9 visible true
##传参 $task_name 任务名称 $color 任务颜色
