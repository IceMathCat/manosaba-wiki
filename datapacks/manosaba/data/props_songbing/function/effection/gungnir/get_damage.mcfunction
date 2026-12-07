execute if items entity @s weapon.mainhand minecraft:feather[custom_name={"text":"冈格尼尔(家用版)","color":"dark_purple","bold":true,"italic":false}] run return run \
execute store result score @s gun_damage run data get entity @s SelectedItem.components."minecraft:damage"

return fail
tag @s remove gungnirthrow