##传参 $task_name 任务名称 $color 任务颜色

#任务条初始化 
bossbar remove task11
$bossbar add task11 [{text:"●",color:white,bold:true},{text:" 任务  ",color:"#ff983d",bold:true},{score:{name:"manosaba:data",objective:"taskC"},color:"#f54848"},{text:" - ",color:yellow,bold:true},{text:" $(task_name) ",color:"$(color)",bold:true},{text:" ●",color:white,bold:true}]
bossbar set task11 players @a[scores={num=11}]
bossbar set minecraft:task11 max 150
bossbar set minecraft:task11 style notched_12
bossbar set minecraft:task11 visible true
