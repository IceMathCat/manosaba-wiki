##传参 $task_name 任务名称 $color 任务颜色

#任务条初始化 
bossbar remove task15
$bossbar add task15 [{text:"●",color:white,bold:true},{text:" 任务  ",color:"#ff983d",bold:true},{score:{name:"manosaba:data",objective:"taskC"},color:"#f54848"},{text:" - ",color:yellow,bold:true},{text:" $(task_name) ",color:"$(color)",bold:true},{text:" ●",color:white,bold:true}]
bossbar set task15 players @a[scores={num=15}]
bossbar set minecraft:task15 max 150
bossbar set minecraft:task15 style notched_12
bossbar set minecraft:task15 visible true
