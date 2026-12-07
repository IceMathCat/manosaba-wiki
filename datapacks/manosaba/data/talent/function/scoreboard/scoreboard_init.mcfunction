##desc storage refresh
function talent:api/descript/talent_desc_storage

#0_talent_give
scoreboard objectives add TalentSort dummy
#2_alert
scoreboard objectives add alert_cd dummy
scoreboard objectives add alert_test dummy
#5_gourmet
scoreboard objectives add gourmet_good dummy
scoreboard objectives add gourmet_bad dummy
scoreboard objectives add gourmet_speed dummy
scoreboard objectives add gourmet_attack dummy
scoreboard objectives add gourmet_range dummy
scoreboard objectives add gourmet_health dummy
scoreboard objectives add gourmet_decrease dummy
#6_confirm
scoreboard objectives add translate_confirm trigger
#7_vacumm
scoreboard objectives add vacumm_cd dummy
scoreboard objectives add vacumm_active dummy
scoreboard objectives add consume_MP dummy
#8_unobtrusive
scoreboard objectives add unobtrusive_judge dummy
scoreboard objectives add unobtrusive_timer dummy
#10_painter
scoreboard objectives add painter_talent dummy
#12_collector
scoreboard objectives add accessories_num dummy
scoreboard objectives add accessories_numOld dummy
#13_soul_bond
scoreboard objectives add num dummy
scoreboard objectives add pluginRole dummy
scoreboard objectives add bond_target dummy
scoreboard objectives add task_count dummy
scoreboard objectives add reward_given dummy
scoreboard objectives add bind_trigger trigger
scoreboard players enable @a bind_trigger
scoreboard objectives add tmp dummy
scoreboard objectives add deathCount deathCount
scoreboard objectives add last_death dummy
scoreboard objectives add death_triggered dummy
#14_sturdy
scoreboard objectives add Health health
#17_unseen
scoreboard objectives add unseen_judge dummy
scoreboard objectives add unseen_timer dummy
scoreboard objectives add unseen_random dummy
scoreboard objectives add unseen_invisible dummy
#18_speed
scoreboard objectives add running dummy
scoreboard objectives add resting dummy
#19_tracker
scoreboard objectives add tracker_cd dummy
#20_chorus
scoreboard objectives add chorus_burden dummy
scoreboard objectives add chorus_roll dummy
#22_narcolepsy
scoreboard objectives add scatter dummy
scoreboard objectives add hallucination dummy
