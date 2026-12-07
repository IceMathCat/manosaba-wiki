##传参 $task_name 任务名称 $color 任务颜色

#任务条初始化 
bossbar remove task19
$bossbar add task19 [{text:"●",color:white,bold:true},{text:" 任务  ",color:"#ff983d",bold:true},{score:{name:"manosaba:data",objective:"taskC"},color:"#f54848"},{text:" - ",color:yellow,bold:true},{text:" $(task_name) ",color:"$(color)",bold:true},{text:" ●",color:white,bold:true}]
bossbar set task19 players @a[scores={num=19}]
bossbar set minecraft:task19 max 150
bossbar set minecraft:task19 style notched_12
bossbar set minecraft:task19 visible true
