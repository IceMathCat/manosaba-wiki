#task count (data)  --为本日第几个任务
scoreboard objectives add taskC dummy

#task time (data)
scoreboard objectives add taskT dummy

#task type --任务种类 (player)
scoreboard objectives add taskType dummy

#task all players judge
scoreboard objectives add GTaskJ dummy

#task number --种类下序号 (player)
scoreboard objectives add taskNum dummy

#task sta. --data
scoreboard objectives add isTasking dummy

#private assign cycle num
scoreboard objectives add iTask dummy

#survey通用进度计分板
scoreboard objectives add surveyenable dummy
scoreboard objectives add surveyprogress dummy

#探索任务进度
scoreboard objectives add exploreAdvance dummy

#团体任务通用计分板
scoreboard objectives add surveyenable dummy
scoreboard objectives add groupprogress dummy
scoreboard objectives add groupsurvey dummy

#文本计分板
scoreboard objectives add taskWardenTimer dummy

#惩戒室计分板
scoreboard objectives add punishTimer dummy
scoreboard objectives add punishPos dummy

#bossbar运算计分板
scoreboard objectives add bossbar_storage dummy
scoreboard objectives add bossbar_compute dummy

#多阶段任务计分板
scoreboard objectives add stage_taskT dummy

#越狱进度奖励
scoreboard objectives add exit_factor dummy
scoreboard objectives add exit_compute dummy