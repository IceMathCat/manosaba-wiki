##传参 $task_name 任务名称 $color 任务颜色
 
#任务条初始化
bossbar remove task7
$bossbar add task7 [{text:"●",color:white,bold:true},{text:" 任务  ",color:"#ff983d",bold:true},{score:{name:"manosaba:data",objective:"taskC"},color:"#f54848"},{text:" - ",color:yellow,bold:true},{text:" $(task_name) ",color:"$(color)",bold:true},{text:" ●",color:white,bold:true}]
bossbar set task7 players @a[scores={num=7}]
bossbar set minecraft:task7 max 150
bossbar set minecraft:task7 style notched_12
bossbar set minecraft:task7 visible true
##传参 $task_name 任务名称 $color 任务颜色
