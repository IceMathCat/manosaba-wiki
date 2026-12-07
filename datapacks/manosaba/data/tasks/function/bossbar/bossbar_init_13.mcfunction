##传参 $task_name 任务名称 $color 任务颜色

#任务条初始化 
bossbar remove task13
$bossbar add task13 [{text:"●",color:white,bold:true},{text:" 任务  ",color:"#ff983d",bold:true},{score:{name:"manosaba:data",objective:"taskC"},color:"#f54848"},{text:" - ",color:yellow,bold:true},{text:" $(task_name) ",color:"$(color)",bold:true},{text:" ●",color:white,bold:true}]
bossbar set task13 players @a[scores={num=13}]
bossbar set minecraft:task13 max 150
bossbar set minecraft:task13 style notched_12
bossbar set minecraft:task13 visible true
