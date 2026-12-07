##全局随机事件

#触发任务轮次 -- bool
scoreboard objectives add t1Random dummy
scoreboard objectives add t2Random dummy
scoreboard objectives add t3Random dummy

#触发的任务内tick
scoreboard objectives add t1Rantick dummy
scoreboard objectives add t2Rantick dummy
scoreboard objectives add t3Rantick dummy

#触发的随机事件id
scoreboard objectives add t1RanID dummy
scoreboard objectives add t2RanID dummy
scoreboard objectives add t3RanID dummy

#该轮次内触发事件的tick
scoreboard objectives add Rantick dummy

#该轮次内触发事件的id
scoreboard objectives add RanID dummy

#该轮次内是否有事件触发 -- bool
scoreboard objectives add isRandom dummy

##个人随机事件
