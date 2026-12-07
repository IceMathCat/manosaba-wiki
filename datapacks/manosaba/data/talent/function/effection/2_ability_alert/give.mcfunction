scoreboard players set @s TalentSort 2
function talent:effection/2_ability_alert/alert

tag @s add talent_alert
scoreboard players set @s alert_cd 15
scoreboard players set @s alert_test 0
# tellraw @s [{text:"「杀意感知」",color:"aqua","bold":true,hover_event:{action:"show_text","value":{text:"",color:"aqua"}}}]
# tellraw @s [{"text":"","color":"aqua"}]
