##大型任务区域内随机选取40个激活
scoreboard players reset @e[type=armor_stand,tag=group2] surveyenable
scoreboard players set @e[type=armor_stand,tag=group2,limit=40,sort=random] surveyenable 1
