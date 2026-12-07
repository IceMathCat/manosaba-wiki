##传参 $task_name 任务名称 $color 任务颜色

#任务条初始化 
bossbar remove taskgroup
$bossbar add taskgroup [{text:"●",color:white,bold:true},{text:" 任务(集体)  ",color:"#ffd900",bold:true},{score:{name:"manosaba:data",objective:"taskC"},color:"#f54848"},{text:" - ",color:yellow,bold:true},{text:" $(task_name) ",color:"$(color)",bold:true},{text:" ●",color:white,bold:true}]
bossbar set taskgroup players @a
bossbar set minecraft:taskgroup max 150
bossbar set minecraft:taskgroup style notched_12
bossbar set minecraft:taskgroup visible true
