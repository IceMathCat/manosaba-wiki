##获取攻击对象
data modify storage attack:data UUID set from entity @s UUID
function props_tiroaw:asks/common/attack_detect/search with storage attack:data

attribute @s attack_damage modifier add temp_add 1 add_value
execute if entity @s[nbt={OnGround:1b}] store result storage attack:data damage double 1 run attribute @s attack_damage get
execute unless entity @s[nbt={OnGround:1b}] store result storage attack:data damage double 1.5 run attribute @s attack_damage get
attribute @s attack_damage modifier remove temp_add

function props_tiroaw:effection/additional_damage/fire_damage with storage attack:data

advancement revoke @s only props_tiroaw:burning_candle
execute if items entity @s weapon.mainhand minecraft:blaze_rod[custom_data={additional_damage:5},damage=5] run function props_skadi:give/common/green/candle

