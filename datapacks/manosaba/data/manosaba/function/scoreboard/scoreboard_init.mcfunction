#rmv
function manosaba:scoreboard/scoreboard_rmv

##通用组件

#全局记录数
scoreboard objectives add logNum dummy

#发现案件数
scoreboard objectives add case dummy

##datakeeper组件

#是否需要权限开启游戏
scoreboard objectives add needAdmin dummy

#坐标积分榜
scoreboard objectives add posX dummy
scoreboard objectives add posY dummy
scoreboard objectives add posZ dummy

#观察者合法坐标记录
scoreboard objectives add specposX dummy
scoreboard objectives add specposY dummy
scoreboard objectives add specposZ dummy

#大厅音乐时间
scoreboard objectives add menuMT dummy

#游戏开始展示时间
scoreboard objectives add start_displayT dummy

#游戏进行判定
scoreboard objectives add Gaming dummy

#游戏时间戳
scoreboard objectives add gameSec dummy
scoreboard players set manosaba:data gameSec 0

#游戏日
scoreboard objectives add day dummy

#游戏日+1(显示用)
scoreboard objectives add day_display dummy

#是否处于可跳过的环节
scoreboard objectives add canSkip dummy

#夜晚时间
scoreboard objectives add nightT dummy

#地图组件
scoreboard objectives add map dummy

#魔女分配鉴定值
scoreboard objectives add majoFinalize dummy

#存活人数
scoreboard objectives add alive dummy

#死亡音乐时间
scoreboard objectives add deadMT dummy

#发现尸体展示时间
scoreboard objectives add discoverT dummy

#调查时间
scoreboard objectives add surveyT dummy

###审判庭###
#审判庭展示时间
scoreboard objectives add tribunalT dummy
#投票
    #投票时间
    scoreboard objectives add voteT dummy
    #最大得票数
    scoreboard objectives add voteM dummy
    #最大得票数(计算)
    scoreboard objectives add voteMcalc dummy
    #是否参与比较
    scoreboard objectives add isCompared dummy
    #票型总结循环数
    scoreboard objectives add anaNum dummy
#讨论环节
scoreboard objectives add discussT dummy
scoreboard objectives add dStitleT dummy
scoreboard objectives add dEtitleT dummy

#审问开始/结束标题
scoreboard objectives add jStitleT dummy
scoreboard objectives add jEtitleT dummy

#初次审判
scoreboard objectives add judgeT dummy
scoreboard objectives add judgeTSec dummy
scoreboard objectives add judging dummy

#自由辩论
scoreboard objectives add debateT dummy

#自由辩论发言状态
scoreboard objectives add canSpeech dummy

#调用发言时间初始化
function manosaba:framework/tribunal/debate/acts/score_init/debate_score_init

#最终投票状态-bool
scoreboard objectives add finalvote dummy

##处刑环节
#初始处刑台动画
scoreboard objectives add defaultT dummy
#处刑进行判定-bool
scoreboard objectives add isExecuting dummy
#处刑环节时间
scoreboard objectives add executeT dummy
#处刑时间
scoreboard objectives add executingT dummy
#处刑装置种类
scoreboard objectives add executeEquip dummy
#处刑种类调试状态-bool (不存在初始化)
scoreboard objectives add ex_debug dummy
#处刑种类调试 (不存在初始化)
scoreboard objectives add ex_eq dummy

#越狱进度组件
scoreboard objectives add exitProg dummy

##玩家组件
#返回大厅
scoreboard objectives add hub trigger
execute as @a run trigger hub set 0

#是否注册
scoreboard objectives add isRegis dummy
#教程时间
scoreboard objectives add tutorialT dummy
#是否为操作员
scoreboard objectives add isAdmin dummy
#游戏玩家是否在线
scoreboard objectives add isLeave dummy
#自选音量
scoreboard objectives add volume dummy
#玩家游玩判定
scoreboard objectives add Playing dummy

#玩家短期离线次数
scoreboard objectives add offlineC dummy

#玩家准备组件
scoreboard objectives add ready dummy
scoreboard players reset * ready
#玩家编号
scoreboard objectives add num dummy
#玩家体型
scoreboard objectives add player_scale dummy
#玩家天赋判定值
scoreboard objectives add talentProb dummy
#是否分配魔法道具
scoreboard objectives add isAssignSkill dummy

#预备魔女抱团判定
scoreboard objectives add isGrouping dummy

#小游戏组件积分
scoreboard objectives add minigameScore dummy

#被?杀害
scoreboard objectives add beKilledBy dummy

#玩家地图显示
scoreboard objectives add map_display dummy

#玩家身份
#魔女概率加权值
scoreboard objectives add majoProb dummy

#1:预备魔女 2:共犯 3:魔女 4:杀意魔女
scoreboard objectives add role dummy
#魔女刀解锁状态
scoreboard objectives add cereUnlock dummy

#玩家投票（自主）
scoreboard objectives add vote trigger
#玩家改票
scoreboard objectives add changevote trigger
#玩家得票数
scoreboard objectives add votedC dummy
#得票最高状态
scoreboard objectives add voteMS dummy

#死亡组件
scoreboard objectives add dead dummy
scoreboard objectives add deadtest deathCount
scoreboard players reset * deadtest
scoreboard players add @a deadtest 0
#玩家受伤状态
scoreboard objectives add beHurtT dummy

#玩家不死组件(次数)
scoreboard objectives add undead dummy
#生命值组件
scoreboard objectives add HP health
#积分组件
scoreboard objectives add score dummy
#玩家actionbar位置占用状态
scoreboard objectives add actionbar_block dummy
#魔女化程度
scoreboard objectives add witchProg dummy
#压力值debuff概率
scoreboard objectives add stressProb dummy
#debuff类型
scoreboard objectives add stressDebuff dummy
#极端检定值
scoreboard objectives add ultraProb dummy
#杀意检定
scoreboard objectives add killerProb dummy
#魔女化程度变化量
scoreboard objectives add dwitchProg dummy
#魔女化程度系数
scoreboard objectives add dwitchProgMulti dummy
#是否正在编辑尸体背包
scoreboard objectives add EditCorpse dummy
#是否投票跳过环节
scoreboard objectives add skip_vote dummy
#是否查看当前跳过投票玩家状态表
scoreboard objectives add skipvote_list trigger
#是否上报尸体
scoreboard objectives add corpse_report trigger

#档案
scoreboard objectives add profile trigger

#庭审中
scoreboard objectives add judge_start dummy

#死亡时间
scoreboard objectives add dead_time dummy

##初次tip状态
function manosaba:cue/score_init

##affinity
function manosaba:framework/players/affinity/score/affinity_init

##极端压力检测
function manosaba:framework/players/witchprog/ultra_check/score/score_init

##weapon
function manosaba:weapon/score_init
function manosaba:weapon/weapon_reset

##迷你游戏
#init
function minigames:score_init
#reset
function minigames:minigame_reset
function #minigames:reset
#player_reset
execute as @a run function #minigames:player_reset

##玩家静态记录
#玩家记录值
execute as @e[type=armor_stand,tag=playerdata] run function manosaba:framework/players/data/playerdata_reset
#字符串记录
execute as @e[type=armor_stand,tag=playerdata] run data remove entity @s data
#身份
scoreboard players set @e[type=armor_stand,tag=playerdata] role 0

##其它实体组件

#审判庭展示实体
function manosaba:framework/tribunal/execution/anim/display_entity_clear

#尸体
scoreboard objectives add discovered dummy

##道具分数初始化调用
#init
function #manosaba:props_scoreboard_init
#reset
function #manosaba:props_reset

##大厅
function lobby:scoreboard/score_init
function lobby:lobby_reset


##天赋初始化
function talent:scoreboard/scoreboard_init
##魔法分数初始化调用
function magics:scoreboard/score_init
#魔法重置
function magics:magic_reset

##任务组件积分项初始化
#任务组件重置
function tasks:task_frame/task_reset

##物资点组件重置
function supplies:supply_frame/supply_reset

function tasks:scoreboard/scoreboard_init
#随机事件积分项初始化
function manosaba:random_event/score/scoreboard_init

##饰品分数初始化
function plugins:scoreboard_init
#饰品重置
function plugins:plugins_reset

##可破坏物分数初始化
function destructible:main/scoreboard_init
#可破坏物重置
function destructible:main/destructible_init

##残骸分数初始化
function wreckage:scoreboard_init

##位置组件积分榜初始化
function manosaba:location/score/scoreboard_init
##路径点重置
function manosaba:location/reset/navi_reset

##伤害组件初始化
function damage:scoreboard/scoreboard_init
##伤害组件值初始化
execute as @a run function damage:damage_reset

##线索组件
#初始化
function clues:score_init
#重置
function clues:clue_reset

#datakeeper初始化
function manosaba:framework/reset/data_reset
#玩家数据初始化
execute as @a run function manosaba:framework/reset/player_reset
#实体重置
function manosaba:framework/reset/entity_reset
#schedule清理
function manosaba:framework/reset/schedule_reset

##大厅道具存在性检验
function lobby:trigger_items/inv_test_progress

#teamload
function manosaba:teamload

#bossbar
function manosaba:framework/bossbar/bossbar_init

#教程离线检测
function lobby:tutorials/offline_exit_test

#scene
function manosaba:framework/tribunal/execution/anim/default/frames/default_1
kill @e[tag=ex_equip]
kill @e[tag=firstdayTask_guide,type=text_display]
kill @e[tag=firstDayGuide,type=text_display]