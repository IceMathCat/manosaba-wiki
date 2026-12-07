##接收参数 $(num) -玩家序号

# #debug
# say data synchronize
# $say @n[name=$(num),type=mannequin] choosedd

##尸体数据存储

##hitcount
#sharp
$scoreboard players operation @n[name=$(num),type=mannequin] sharpC = @s sharpC
#blunt
$scoreboard players operation @n[name=$(num),type=mannequin] bluntC = @s bluntC

##stat
#bleed
$scoreboard players operation @n[name=$(num),type=mannequin] bleed_stat = @s bleed_stat
#burn
$scoreboard players operation @n[name=$(num),type=mannequin] burn_stat = @s burn_stat
#drown
$scoreboard players operation @n[name=$(num),type=mannequin] drown_stat = @s drown_stat
#explode
$scoreboard players operation @n[name=$(num),type=mannequin] explode_stat = @s explode_stat
#fall
$scoreboard players operation @n[name=$(num),type=mannequin] fall_stat = @s fall_stat
#freeze
$scoreboard players operation @n[name=$(num),type=mannequin] freeze_stat = @s freeze_stat
#inwall
$scoreboard players operation @n[name=$(num),type=mannequin] inwall_stat = @s inwall_stat
#player
$scoreboard players operation @n[name=$(num),type=mannequin] playerdmg_stat = @s playerdmg_stat
#projectile
$scoreboard players operation @n[name=$(num),type=mannequin] projectile_stat = @s projectile_stat
#shock
$scoreboard players operation @n[name=$(num),type=mannequin] shock_stat = @s shock_stat
#other
$scoreboard players operation @n[name=$(num),type=mannequin] other_stat = @s other_stat

##dmg
#bleed
$scoreboard players operation @n[name=$(num),type=mannequin] bleed_damage = @s bleed_damage
#burn
$scoreboard players operation @n[name=$(num),type=mannequin] burn_damage = @s burn_damage
#drown
$scoreboard players operation @n[name=$(num),type=mannequin] drown_damage = @s drown_damage
#explode
$scoreboard players operation @n[name=$(num),type=mannequin] explode_damage = @s explode_damage
#fall
$scoreboard players operation @n[name=$(num),type=mannequin] fall_damage = @s fall_damage
#freeze
$scoreboard players operation @n[name=$(num),type=mannequin] freeze_damage = @s freeze_damage
#inwall
$scoreboard players operation @n[name=$(num),type=mannequin] inwall_damage = @s inwall_damage
#player
$scoreboard players operation @n[name=$(num),type=mannequin] player_damage = @s player_damage
#projectile
$scoreboard players operation @n[name=$(num),type=mannequin] projectile_damage = @s projectile_damage
#shock
$scoreboard players operation @n[name=$(num),type=mannequin] shock_damage = @s shock_damage
#other
$scoreboard players operation @n[name=$(num),type=mannequin] other_damage = @s other_damage

##时间记录
#day
$scoreboard players operation @n[name=$(num),type=mannequin] day = manosaba:data day
#taskC
$scoreboard players operation @n[name=$(num),type=mannequin] taskC = manosaba:data taskC

##静态数据存储

##hitcount
#sharp
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] sharpC = @s sharpC
#blunt
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] bluntC = @s bluntC

##stat
#bleed
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] bleed_stat = @s bleed_stat
#burn
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] burn_stat = @s burn_stat
#drown
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] drown_stat = @s drown_stat
#explode
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] explode_stat = @s explode_stat
#fall
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] fall_stat = @s fall_stat
#freeze
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] freeze_stat = @s freeze_stat
#inwall
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] inwall_stat = @s inwall_stat
#player
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] playerdmg_stat = @s playerdmg_stat
#projectile
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] projectile_stat = @s projectile_stat
#shock
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] shock_stat = @s shock_stat
#other
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] other_stat = @s other_stat

##dmg
#bleed
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] bleed_damage = @s bleed_damage
#burn
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] burn_damage = @s burn_damage
#drown
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] drown_damage = @s drown_damage
#explode
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] explode_damage = @s explode_damage
#fall
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] fall_damage = @s fall_damage
#freeze
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] freeze_damage = @s freeze_damage
#inwall
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] inwall_damage = @s inwall_damage
#player
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] player_damage = @s player_damage
#projectile
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] projectile_damage = @s projectile_damage
#shock
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] shock_damage = @s shock_damage
#other
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] other_damage = @s other_damage

##时间记录
#day
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] day = manosaba:data day
#taskC
$scoreboard players operation @e[tag=playerdata,type=armor_stand,limit=1,name=$(num)] taskC = manosaba:data taskC