##通用组件

#全局记录数
scoreboard objectives remove logNum

#发现案件数
scoreboard objectives remove case

##datakeeper组件

#坐标积分榜
scoreboard objectives remove posX
scoreboard objectives remove posY
scoreboard objectives remove posZ

#观察者合法坐标记录
scoreboard objectives remove specposX
scoreboard objectives remove specposY
scoreboard objectives remove specposZ

#大厅音乐时间
scoreboard objectives remove menuMT

#游戏开始展示时间
scoreboard objectives remove start_displayT

#游戏进行判定
scoreboard objectives remove Gaming

#游戏时间戳
scoreboard objectives remove gameSec
scoreboard players set manosaba:data gameSec 0

#游戏日
scoreboard objectives remove day

#游戏日+1(显示用)
scoreboard objectives remove day_display

#是否处于可跳过的环节
scoreboard objectives remove canSkip

#夜晚时间
scoreboard objectives remove nightT

#地图组件
scoreboard objectives remove map

#魔女分配鉴定值
scoreboard objectives remove majoFinalize

#存活人数
scoreboard objectives remove alive

#死亡音乐时间
scoreboard objectives remove deadMT

#发现尸体展示时间
scoreboard objectives remove discoverT

#调查时间
scoreboard objectives remove surveyT

###审判庭###
#审判庭展示时间
scoreboard objectives remove tribunalT
#投票
    #投票时间
    scoreboard objectives remove voteT
    #最大得票数
    scoreboard objectives remove voteM
    #最大得票数(计算)
    scoreboard objectives remove voteMcalc
    #是否参与比较
    scoreboard objectives remove isCompared
    #票型总结循环数
    scoreboard objectives remove anaNum
#讨论环节
scoreboard objectives remove discussT
scoreboard objectives remove dStitleT
scoreboard objectives remove dEtitleT

#审问开始/结束标题
scoreboard objectives remove jStitleT
scoreboard objectives remove jEtitleT

#初次审判
scoreboard objectives remove judgeT
scoreboard objectives remove judgeTSec
scoreboard objectives remove judging

#自由辩论
scoreboard objectives remove debateT

#自由辩论发言状态
scoreboard objectives remove canSpeech


#最终投票状态-bool
scoreboard objectives remove finalvote

##处刑环节
#初始处刑台动画
scoreboard objectives remove defaultT
#处刑进行判定-bool
scoreboard objectives remove isExecuting
#处刑环节时间
scoreboard objectives remove executeT
#处刑时间
scoreboard objectives remove executingT
#处刑装置种类
scoreboard objectives remove executeEquip
#处刑种类调试状态-bool (不存在初始化)
scoreboard objectives remove ex_debug
#处刑种类调试 (不存在初始化)
scoreboard objectives remove ex_eq

#越狱进度组件
scoreboard objectives remove exitProg

##玩家组件
#返回大厅
scoreboard objectives remove hub

#教程时间
scoreboard objectives remove tutorialT
#游戏玩家是否在线
scoreboard objectives remove isLeave
#玩家游玩判定
scoreboard objectives remove Playing

#玩家短期离线次数
scoreboard objectives remove offlineC

#玩家准备组件
scoreboard objectives remove ready
scoreboard players reset * ready
#玩家编号
scoreboard objectives remove num
#玩家体型
scoreboard objectives remove player_scale
#玩家天赋判定值
scoreboard objectives remove talentProb
#是否分配魔法道具
scoreboard objectives remove isAssignSkill

#预备魔女抱团判定
scoreboard objectives remove isGrouping

#被?杀害
scoreboard objectives remove beKilledBy

#玩家地图显示
scoreboard objectives remove map_display

#玩家身份
#魔女概率加权值
scoreboard objectives remove majoProb

#1:预备魔女 2:共犯 3:魔女 4:杀意魔女
scoreboard objectives remove role
#魔女刀解锁状态
scoreboard objectives remove cereUnlock

#玩家投票（自主）
scoreboard objectives remove vote
#玩家改票
scoreboard objectives remove changevote
#玩家得票数
scoreboard objectives remove votedC
#得票最高状态
scoreboard objectives remove voteMS

#死亡组件
scoreboard objectives remove dead
scoreboard objectives remove deadtest
scoreboard players reset * deadtest
scoreboard players add @a deadtest 0
#玩家受伤状态
scoreboard objectives remove beHurtT

#玩家不死组件(次数)
scoreboard objectives remove undead
#生命值组件
scoreboard objectives remove HP
#积分组件
scoreboard objectives remove score
#玩家actionbar位置占用状态
scoreboard objectives remove actionbar_block
#魔女化程度
scoreboard objectives remove witchProg
#压力值debuff概率
scoreboard objectives remove stressProb
#debuff类型
scoreboard objectives remove stressDebuff
#极端检定值
scoreboard objectives remove ultraProb
#杀意检定
scoreboard objectives remove killerProb
#魔女化程度变化量
scoreboard objectives remove dwitchProg
#魔女化程度系数
scoreboard objectives remove dwitchProgMulti
#是否正在编辑尸体背包
scoreboard objectives remove EditCorpse
#是否投票跳过环节
scoreboard objectives remove skip_vote
#是否查看当前跳过投票玩家状态表
scoreboard objectives remove skipvote_list
#是否上报尸体
scoreboard objectives remove corpse_report

#档案
scoreboard objectives remove profile

#庭审中
scoreboard objectives remove judge_start

#死亡时间
scoreboard objectives remove dead_time

#尸体
scoreboard objectives remove discovered
