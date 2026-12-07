# 只杀死非无敌的实体
execute if data entity @s {Invulnerable:0b} run kill @s[type=player]