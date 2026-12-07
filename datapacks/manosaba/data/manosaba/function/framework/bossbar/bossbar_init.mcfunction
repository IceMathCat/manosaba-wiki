
##越狱进度
bossbar remove exit
bossbar add exit [{text:"●",color:white,bold:true},{text:" 越狱进度 ",color:"#3e52b0",bold:true},{text:"●",color:white,bold:true}]
bossbar set exit players @a
bossbar set minecraft:exit max 100
bossbar set minecraft:exit style notched_20
bossbar set minecraft:exit visible false

##调查阶段
bossbar remove survey
bossbar add survey [{text:"●",color:white,bold:true},{text:" 调查阶段 ",color:"#ff1f57",bold:true},{text:"●",color:white,bold:true}]
bossbar set survey players @a
bossbar set minecraft:survey max 260
bossbar set minecraft:survey style notched_20
bossbar set minecraft:survey visible false

##审判庭组件

#讨论环节
bossbar remove discuss
bossbar add discuss [{text:"●",color:white,bold:true},{text:" 讨论环节 ",color:"#FFD622",bold:true},{text:"●",color:white,bold:true}]
bossbar set discuss players @a
bossbar set minecraft:discuss max 90
bossbar set minecraft:discuss style notched_20
bossbar set minecraft:discuss visible false


#投票时间
bossbar remove vote
bossbar add vote [{text:"●",color:white,bold:true},{text:" 投票时间 ",color:gold,bold:true},{text:"●",color:white,bold:true}]
bossbar set vote players @a
bossbar set minecraft:vote max 30
bossbar set minecraft:vote style notched_12
bossbar set minecraft:vote visible false

#初次审问
bossbar remove judge
bossbar add judge [{text:"●",color:white,bold:true},{text:" 初次审问 ",color:"#CC4337",bold:true},{text:"●",color:white,bold:true}]
bossbar set judge players @a
bossbar set minecraft:judge max 90
bossbar set minecraft:judge style notched_20
bossbar set minecraft:judge visible false

#自由辩论
bossbar remove debate
bossbar add debate [{text:"●",color:white,bold:true},{text:" 自由辩论 ",color:"#2AF4A6",bold:true},{text:"●",color:white,bold:true}]
bossbar set debate players @a
bossbar set minecraft:debate max 900
bossbar set minecraft:debate style notched_20
bossbar set minecraft:debate visible false

#自由辩论-审问
bossbar remove judge2
bossbar add judge2 "default"
bossbar set judge2 players @a
bossbar set minecraft:judge2 max 60
bossbar set minecraft:judge2 style notched_12
bossbar set minecraft:judge2 visible false

#自由辩论-梳理
bossbar remove organize
bossbar add organize "default"
bossbar set organize players @a
bossbar set minecraft:organize max 60
bossbar set minecraft:organize style notched_12
bossbar set minecraft:organize visible false

#自由辩论-推论
bossbar remove infer
bossbar add infer "default"
bossbar set infer players @a
bossbar set minecraft:infer max 60
bossbar set minecraft:infer style notched_12
bossbar set minecraft:infer visible false

#自由辩论-反驳
bossbar remove refute
bossbar add refute "default"
bossbar set refute players @a
bossbar set minecraft:refute max 60
bossbar set minecraft:refute style notched_12
bossbar set minecraft:refute visible false

#自由辩论-驳论
bossbar remove derivate
bossbar add derivate "default"
bossbar set derivate players @a
bossbar set minecraft:derivate max 60
bossbar set minecraft:derivate style notched_12
bossbar set minecraft:derivate visible false

#处刑环节
bossbar remove execute
bossbar add execute [{text:"●",color:white,bold:true},{text:" 处刑环节 ",color:"#F2012E",bold:true},{text:"●",color:white,bold:true}]
bossbar set execute players @a
bossbar set minecraft:execute max 54
bossbar set minecraft:execute style notched_20
bossbar set minecraft:execute visible false

#处刑
bossbar remove executing
bossbar add executing [{text:"●",color:white,bold:true},{text:" 处刑 ",color:"#5F0012",bold:true},{text:"●",color:white,bold:true}]
bossbar set executing players @a
bossbar set minecraft:executing max 30
bossbar set minecraft:executing style notched_12
bossbar set minecraft:executing visible false

#任务模块bossbar
bossbar remove task1 
bossbar remove task2 
bossbar remove task3 
bossbar remove task4 
bossbar remove task5 
bossbar remove task6 
bossbar remove task7 
bossbar remove task8 
bossbar remove task9 
bossbar remove task10 
bossbar remove task11 
bossbar remove task12 
bossbar remove task13 
bossbar remove task14 
bossbar remove task15 
bossbar remove task16 
bossbar remove task17 
bossbar remove task18 
bossbar remove task19 
bossbar remove task20 
bossbar remove taskgroup 
bossbar add task1 "default"
bossbar add task2 "default"
bossbar add task3 "default"
bossbar add task4 "default"
bossbar add task5 "default"
bossbar add task6 "default"
bossbar add task7 "default"
bossbar add task8 "default"
bossbar add task9 "default"
bossbar add task10 "default"
bossbar add task11 "default"
bossbar add task12 "default"
bossbar add task13 "default"
bossbar add task14 "default"
bossbar add task15 "default"
bossbar add task16 "default"
bossbar add task17 "default"
bossbar add task18 "default"
bossbar add task19 "default"
bossbar add task20 "default"
bossbar add taskgroup "default"