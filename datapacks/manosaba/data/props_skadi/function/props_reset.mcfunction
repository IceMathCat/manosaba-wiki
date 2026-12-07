#删除
scoreboard objectives remove CreativeAIUseC
scoreboard objectives remove PainkillerAddictionBoolean
scoreboard objectives remove PainkillerAddictionTimer
scoreboard objectives remove incorporeityStatus
scoreboard objectives remove matchMarkerAge
scoreboard objectives remove dynamicAuxiliaryDeviceEffect
scoreboard objectives remove mirrorShardStatus

#重置
scoreboard objectives add CreativeAIUseC dummy
scoreboard objectives add PainkillerAddictionBoolean dummy
scoreboard objectives add PainkillerAddictionTimer dummy
scoreboard objectives add incorporeityStatus dummy
scoreboard objectives add matchMarkerAge dummy
scoreboard objectives add dynamicAuxiliaryDeviceEffect dummy
scoreboard objectives add rapierBackStepCD dummy
scoreboard objectives add rapierBackStepTimer dummy
scoreboard objectives add rapierLungeCD dummy
scoreboard objectives add rapierLungeSuccessBoolean dummy
scoreboard objectives add rapierBlockTimer dummy
scoreboard objectives add mirrorShardStatus dummy
scoreboard objectives add nnkRifleDamage dummy
scoreboard objectives add nnkRifleDispersion dummy
scoreboard objectives add nnkRifleBulletAge dummy
scoreboard objectives add nnkRifleMagazine dummy
scoreboard objectives add nnkRifleHeadshotCheck dummy
# say 1

#constant
scoreboard players set $4 nnkRifleDamage 4
scoreboard players set $10 nnkRifleDamage 10

scoreboard players set $-1 nnkRifleDispersion -1
scoreboard players set $2 nnkRifleDispersion 2
scoreboard players set $5 nnkRifleDispersion 5
scoreboard players set $200 nnkRifleDispersion 200
scoreboard players set $20000 nnkRifleDispersion 20000

#tags

#advancement
advancement revoke @a only props_skadi:mirror_shard_status