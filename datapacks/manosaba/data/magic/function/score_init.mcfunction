
##魔法存储值
function magic:magic_properties

##玩家魔法组件
#魔法种类
scoreboard objectives add MagicSort dummy
#魔力值
scoreboard objectives add MP dummy
scoreboard objectives add MPsave dummy
#魔力值变化量
scoreboard objectives add dMP dummy
#通常魔法  >> 后缀d为小数点值 <<
scoreboard objectives add cd1 dummy
scoreboard objectives add cd1d dummy
scoreboard objectives add cd2 dummy
scoreboard objectives add cd2d dummy
scoreboard objectives add cd3 dummy
scoreboard objectives add cd3d dummy
#魔女阵营特殊魔法
scoreboard objectives add mcd1 dummy
scoreboard objectives add mcd1d dummy
scoreboard objectives add mcd2 dummy
scoreboard objectives add mcd2d dummy
#魔女化程度影响CD值
scoreboard objectives add strplus dummy
#是否解锁解放技
scoreboard objectives add magic3 dummy

#切换 联携术/解放术 状态 > 0/1
scoreboard objectives add magic23_gear dummy

#切换 通常/魔女 魔法状态 > 0/1
scoreboard objectives add magicCM_gear dummy