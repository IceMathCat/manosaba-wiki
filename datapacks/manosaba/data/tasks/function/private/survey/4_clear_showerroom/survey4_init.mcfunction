##大型任务区域内随机选取15个激活
scoreboard players reset @e[type=armor_stand,tag=survey4] surveyenable
scoreboard players set @e[type=armor_stand,tag=survey4,limit=15,sort=random] surveyenable 1
