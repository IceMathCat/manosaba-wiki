
execute as @a if predicate talent:alert_talent_looking_at run scoreboard players add @a[scores={TalentSort=2}] alert_test 1
execute as @a[scores={TalentSort=2}] unless score @s alert_cd matches 1.. if score @s alert_test matches 2.. run function talent:effection/2_ability_alert/alert_success
execute as @a[scores={TalentSort=2}] unless score @s alert_cd matches 1.. if score @s alert_test matches 2.. run function talent:effection/2_ability_alert/alert_reset
execute as @a[scores={TalentSort=2}] if score @s alert_cd matches 1.. run function talent:effection/2_ability_alert/alert_cd
schedule function talent:effection/2_ability_alert/alert 1s replace