# 函数索引

本页列出主数据包 `manosaba` 的全部函数，按命名空间和目录分组。四个音乐包的函数不在此列。

| 命名空间 | 函数数 |
|---|---|
| manosaba | 748 |
| magics | 402 |
| props_tiroaw | 201 |
| minigames | 183 |
| tasks | 170 |
| props | 157 |
| props_skadi | 139 |
| talent | 138 |
| props_myc | 110 |
| damage | 97 |
| props_mtiao | 89 |
| plugins | 87 |
| props_songbing | 84 |
| api | 50 |
| props_anan | 44 |
| supplies | 42 |
| general_props | 40 |
| lobby | 38 |
| magic | 36 |
| destructible | 31 |
| props_rain | 31 |
| clues | 27 |
| appearance | 26 |
| wreckage | 22 |
| enchantment_skadi | 2 |
| 合计 | 2994 |

## manosaba

### manosaba:（3）

always_run_5t、player_regis、teamload

### manosaba:cue（4）

condition_test、cooldown_decrement、reset、score_init

### manosaba:cue/tips（10）

bloodstain、clue_item、corpse、firstdayguide、firstdaytask、food、magnify_text、regen_debuff、tribunal_tip、weapon

### manosaba:debug（15）

all_ready、book_reset、cam_place、exsta、minigame_reload、playing_status、reload、see_player、see_role、shenmi_summon、show_item、task_msg_sent、vote_skip、warden_clear、warden_summon

### manosaba:framework（3）

load_report、menumusic、reset_report

### manosaba:framework/bossbar（1）

bossbar_init

### manosaba:framework/corpse（8）

corpse_check、corpse_check_macro、corpse_discovered、corpse_discovered_again、corpse_discovered_overdate、corpse_display、survey_progress、survey_start

### manosaba:framework/corpse/relic（6）

cast_relic_macro、corpse_edit_status、delayfunc_main、recast_relic_macro、relic_abs、relic_main

### manosaba:framework/corpse/relic/leave_range（3）

leave_clear、leave_test、select_cycle

### manosaba:framework/dead（7）

corpse_numget、corpse_rename、data_synchronize、dead_condition、dead_effect、synchronize_choose、synchronize_delay

### manosaba:framework/dead/dead_broadcast（5）

change_uuidtscore、dead_broadcast、dead_message、dead_reason、dead_statuscast

### manosaba:framework/dead/dead_broadcast/name_get（4）

dead_name、dead_name_append、murder_name、murder_name_append

### manosaba:framework/players/affinity（1）

affinity_main

### manosaba:framework/players/affinity/main/plus/companion（6）

companion_record、companion_t_affinity、companion_test、record_cast、record_num、unlike_test

### manosaba:framework/players/affinity/main/plus/companion/methods（1）

trans_affinity

### manosaba:framework/players/affinity/score（2）

affinity_init、affinity_reset

### manosaba:framework/players/affinity/witchprog_regen（1）

witchprog_regen

### manosaba:framework/players/affinity/witchprog_regen/group（2）

calc_nearby、grouping_check

### manosaba:framework/players/always_title（11）

always_title_loop、assign、assign1、assign2、assign3、assign4、assign5、assign6、wcp_operate、wcpminus_title、wcpplus_title

### manosaba:framework/players/always_title/1（5）

actionbar1_1、actionbar1_2、actionbar1_3、actionbar1_4、actionbar1_5

### manosaba:framework/players/always_title/2（5）

actionbar2_1、actionbar2_2、actionbar2_3、actionbar2_4、actionbar2_5

### manosaba:framework/players/always_title/3（5）

actionbar3_1、actionbar3_2、actionbar3_3、actionbar3_4、actionbar3_5

### manosaba:framework/players/always_title/4（5）

actionbar4_1、actionbar4_2、actionbar4_3、actionbar4_4、actionbar4_5

### manosaba:framework/players/always_title/5（5）

actionbar5_1、actionbar5_2、actionbar5_3、actionbar5_4、actionbar5_5

### manosaba:framework/players/always_title/6（5）

actionbar6_1、actionbar6_2、actionbar6_3、actionbar6_4、actionbar6_5

### manosaba:framework/players/cd1（1）

minus

### manosaba:framework/players/cd2（1）

minus

### manosaba:framework/players/data（1）

playerdata_reset

### manosaba:framework/players/inventory（7）

break_test、inv_ask、inv_lobby、inv_main、inv_noplaying、inv_refresh、main_drops

### manosaba:framework/players/inventory/inv_clue（1）

inv_clue_macro

### manosaba:framework/players/inventory/inv_hotbar（21）

cast_inv、inv1、inv10、inv11、inv12、inv13、inv14、inv15、inv16、inv17、inv18、inv19、inv2、inv20、inv3、inv4、inv5、inv6、inv7、inv8、inv9

### manosaba:framework/players/inventory/inv_plugin（1）

inv_plugin_macro

### manosaba:framework/players/inventory/slot_limit（3）

item_kill、item_test、replace_hotbar

### manosaba:framework/players/inventory/slot_limit/item_drop（32）

item_drop10、item_drop11、item_drop12、item_drop13、item_drop14、item_drop15、item_drop16、item_drop17、item_drop18、item_drop19、item_drop20、item_drop21、item_drop22、item_drop23、item_drop24、item_drop25、item_drop26、item_drop27、item_drop28、item_drop29、item_drop30、item_drop31、item_drop32、item_drop33、item_drop34、item_drop35、item_drop4、item_drop5、item_drop6、item_drop7、item_drop8、item_drop9

### manosaba:framework/players/magic（6）

magic_a_give_macro、magic_a_regive、magic_b_give_macro、magic_b_regive、magic_props_give、magic_props_give_macro

### manosaba:framework/players/map（4）

map1f、map2f、map_display、mapb1f

### manosaba:framework/players/mp（1）

regeneration

### manosaba:framework/players/role（1）

assign_complete

### manosaba:framework/players/role/accomplice（1）

accomplice_assign

### manosaba:framework/players/role/majo（5）

majo_assign、majo_assign_elder、majo_check、majo_fallback、majo_retry

### manosaba:framework/players/role/role_assign（4）

majo_operation、role_assign、role_msg1、role_msg2

### manosaba:framework/players/role/role_assign/killermajo（2）

killer_msg1、killer_msg2

### manosaba:framework/players/talent（1）

talent_test

### manosaba:framework/players/witchprog（3）

ultra_check_1、ultra_check_4、witchprog_check

### manosaba:framework/players/witchprog/debuff/role1（3）

mild_debuff、moderate_debuff、severe_debuff

### manosaba:framework/players/witchprog/debuff/role2（3）

mild_debuff、moderate_debuff、severe_debuff

### manosaba:framework/players/witchprog/debuff/role4（3）

mild_debuff、moderate_debuff、severe_debuff

### manosaba:framework/players/witchprog/ultra_check（3）

goto_single_start、goto_single_test、single_often_effect

### manosaba:framework/players/witchprog/ultra_check/score（2）

player_score_reset、score_init

### manosaba:framework/players/witchprog/ultra_check/stress_regen（1）

stress_regen_success

### manosaba:framework/players/witchprog/ultra_check/suicide（1）

suicide_assign

### manosaba:framework/players/witchprog/ultra_check/suicide/method/hang（4）

hang_check、hang_check_progress、hang_check_success、hang_effect

### manosaba:framework/players/witchprog/ultra_check/trans_killer（3）

trans_killer、trans_killer_data、trans_log

### manosaba:framework/reset（11）

data_reset、entity_reset、player_clear_delay、player_pos、player_reset、player_reset_playing、player_scale_cast、player_start、ready_prop_delay、reset、schedule_reset

### manosaba:framework/survey（1）

magnify_used

### manosaba:framework/survey/magnify_ray（3）

check、ray_cast_test、survey

### manosaba:framework/tribunal（9）

nametag_invisible、nametag_visible、tribunal_end、tribunal_nomove、tribunal_shutdown、tribunal_start、tribunal_tele、tribunal_title、tribunal_warden_said

### manosaba:framework/tribunal/debate（4）

debate_overtime、debate_progress、debate_start、debate_warden_said

### manosaba:framework/tribunal/debate/acts（1）

overtime_warden_said

### manosaba:framework/tribunal/debate/acts/interrupt（1）

interrupt_msg

### manosaba:framework/tribunal/debate/acts/interrupt/derivate（2）

derivate_progress、derivate_start

### manosaba:framework/tribunal/debate/acts/interrupt/refute（2）

refute_progress、refute_start

### manosaba:framework/tribunal/debate/acts/interrupt/title（2）

refute_title_end、refute_title_start

### manosaba:framework/tribunal/debate/acts/interrupt/trigger（3）

interrupt_1、interrupt_2、interrupt_trigger

### manosaba:framework/tribunal/debate/acts/score_init（1）

debate_score_init

### manosaba:framework/tribunal/debate/acts/speech（1）

speech_msg

### manosaba:framework/tribunal/debate/acts/speech/infer（2）

infer_progress、infer_start

### manosaba:framework/tribunal/debate/acts/speech/judge（2）

judge_progress、judge_start

### manosaba:framework/tribunal/debate/acts/speech/organize（2）

organize_progress、organize_start

### manosaba:framework/tribunal/debate/acts/speech/trigger（4）

speech_1、speech_2、speech_3、speech_trigger

### manosaba:framework/tribunal/discuss（4）

discuss_progress、discuss_start、discuss_title_end、discuss_title_start

### manosaba:framework/tribunal/execution（6）

exection_warden_said、execution_assign、execution_end_warden_said、execution_progress、execution_start、execution_start_again

### manosaba:framework/tribunal/execution/anim（1）

display_entity_clear

### manosaba:framework/tribunal/execution/anim/1（3）

ex1_limit、ex1_progress、ex1_start

### manosaba:framework/tribunal/execution/anim/1/frames（2）

ex1_acted、ex1_replace

### manosaba:framework/tribunal/execution/anim/10（2）

ex10_progress、ex10_start

### manosaba:framework/tribunal/execution/anim/10/frames（3）

ex10_corpse、ex10_replace、ex10_spike_appear

### manosaba:framework/tribunal/execution/anim/2（3）

ex2_player_hurt、ex2_progress、ex2_start

### manosaba:framework/tribunal/execution/anim/2/frames（3）

ex2_burning_phase1、ex2_burning_phase2、ex2_replace

### manosaba:framework/tribunal/execution/anim/3（3）

ex3_player_hurt、ex3_progress、ex3_start

### manosaba:framework/tribunal/execution/anim/3/frames（3）

ex3_activate_phase1、ex3_activate_phase2、ex3_replace

### manosaba:framework/tribunal/execution/anim/4（3）

ex4_player_hurt、ex4_progress、ex4_start

### manosaba:framework/tribunal/execution/anim/4/frames（2）

ex4_chlorinated、ex4_replace

### manosaba:framework/tribunal/execution/anim/5（3）

ex5_player_inject、ex5_progress、ex5_start

### manosaba:framework/tribunal/execution/anim/5/frames（2）

ex5_overload_phase1、ex5_replace

### manosaba:framework/tribunal/execution/anim/6（2）

ex6_progress、ex6_start

### manosaba:framework/tribunal/execution/anim/6/frames（2）

ex6_corpse、ex6_replace

### manosaba:framework/tribunal/execution/anim/7（3）

ex7_progress、ex7_rotate、ex7_start

### manosaba:framework/tribunal/execution/anim/7/frames（2）

ex7_corpse、ex7_replace

### manosaba:framework/tribunal/execution/anim/8（3）

ex8_launch_projectile、ex8_progress、ex8_start

### manosaba:framework/tribunal/execution/anim/8/frames（2）

ex8_corpse、ex8_replace

### manosaba:framework/tribunal/execution/anim/9（7）

ex9_heart_particle、ex9_progress、ex9_skip、ex9_start、ex9_summon_corpse、ex9_use_dagger、ex9_use_dagger_10t

### manosaba:framework/tribunal/execution/anim/9/frames（4）

ex9_replace、ex9_suicide_phase1、ex9_suicide_phase2、ex9_suicide_phase3

### manosaba:framework/tribunal/execution/anim/default（2）

default_ascend、default_descend

### manosaba:framework/tribunal/execution/anim/default/frames（12）

default_1、default_10、default_11、default_2、default_3、default_4、default_5、default_6、default_7、default_8、default_9、default_frame

### manosaba:framework/tribunal/execution/equipments（1）

equipment_random

### manosaba:framework/tribunal/first_judge（4）

judge_progress、judge_start、judge_title_end、judge_title_start

### manosaba:framework/tribunal/logs（3）

tribunal_log、tribunal_log_append、tribunal_nameget

### manosaba:framework/tribunal/vote（9）

schedule_msg、vote_action_msg、vote_compare、vote_feedback、vote_progress、vote_result、vote_result_macro、vote_start、vote_statistic

### manosaba:framework/tribunal/vote/vote_analysis（2）

analysis_cycle、macro

### manosaba:framework/tribunal/vote/vote_punish（1）

vote_punish

### manosaba:framework/tribunal/vote/vote_repos（25）

repo1、repo10、repo11、repo12、repo13、repo14、repo15、repo16、repo17、repo18、repo19、repo2、repo20、repo3、repo4、repo5、repo6、repo7、repo8、repo9、repo_11t15、repo_16t20、repo_1t5、repo_6t10、repo_distribution

### manosaba:game（10）

game_progress、game_progress_1s、game_progress_30s、game_progress_3t、game_progress_5s、game_progress_5t、game_scene_reset、game_start、game_start_display、prison_location_msg

### manosaba:game/always（1）

no_gaming

### manosaba:game/daily（3）

injury_recovery、night、night_progress

### manosaba:game/exitprog（2）

exitprog_display、exitprog_display_start

### manosaba:game/game_end（7）

game_end_1、game_end_2、game_end_3、game_end_4、game_end_detect、game_end_detect_force、game_reset

### manosaba:game/logs（5）

log_check、log_record、log_record_macro、log_report、msg_send

### manosaba:game/logs/role_log/head_cast（3）

cast_head、cast_head_macro、head_macro

### manosaba:game/logs/role_log/name_record（3）

name_macro、num_get、store

### manosaba:game/logs/role_log/report（4）

append、macro、report、start

### manosaba:game/logs/test（2）

cin、cout

### manosaba:game/offline_reset（1）

offline_test

### manosaba:game/offline_reset/calc（2）

calc_offlinegap、gamesec_same

### manosaba:game/offline_reset/reset（2）

long_gap、short_gap

### manosaba:game/operation（1）

num_assign

### manosaba:game/operation/magic（3）

magic_assign、sort_random、sort_random_macro

### manosaba:game/start_display（5）

matches1、matches18、matches19、matches7、matches9

### manosaba:game/teleport（4）

prison_tele_macro、prison_tele_self、prison_tele_self_macro、prison_tele_start

### manosaba:game/tickingarea（4）

all_forceload、all_unload、prison_forceload、prison_unload

### manosaba:interaction（1）

interaction_reset

### manosaba:interaction/chair（6）

chair_place、chair_summon、interaction、kill_all_chair、kill_near_chair、ride

### manosaba:interaction/corpse（7）

bleed、carry_detect、carry_effect、carry_effect_tp、interaction、putdown、traget_get

### manosaba:interaction/door（1）

door_reset

### manosaba:interaction/door/bathroom（3）

close、interaction、open

### manosaba:interaction/door/noah_studio（3）

close、interaction、open

### manosaba:interaction/food（4）

food_summon、interaction、kill_all_food、stew_effect

### manosaba:interaction/settings/settings_frame（1）

init

### manosaba:interaction/settings/type（1）

reset_game

### manosaba:interaction/settings/type/accomplice_number（5）

add、lock、remove、text_update、unlock

### manosaba:interaction/settings/type/exitprog（5）

add、lock、remove、text_update、unlock

### manosaba:interactive_props（1）

debate_regive

### manosaba:interactive_props/effection（8）

map_change、skip_act、skip_cancel、skip_check、skip_condition、skip_condition_calc、skip_reset、skip_vote

### manosaba:interactive_props/effection/profile（3）

check、tellraw、using

### manosaba:interactive_props/give（4）

interrupt、magnify、profile、speech

### manosaba:interactive_props/itemlock/nodrop（1）

item_nodrop

### manosaba:interactive_props/regive（5）

interrupt、map、skip、speech、unskip

### manosaba:location/location_titles/anim（1）

title_assign

### manosaba:location/location_titles/anim/1f（11）

atrium、canteen、clutter、guestroom、infirmary、kitchen、livroom1f、lobby1f、receptionr、showerrooom、toilet

### manosaba:location/location_titles/anim/2f（6）

library、livroom2f、lobby2f、museum、noahstudio、playroom

### manosaba:location/location_titles/anim/b1f（3）

burnroom、prison、punishmentroom

### manosaba:location/location_titles/area_test（2）

area_test_ask、area_test_main

### manosaba:location/navigation/fswitch（1）

display_assign

### manosaba:location/navigation/fswitch/line1（6）

end_down、end_up、guide_down、guide_up、start_down、start_up

### manosaba:location/reset（1）

navi_reset

### manosaba:location/score（1）

scoreboard_init

### manosaba:random_event/score（1）

scoreboard_init

### manosaba:scoreboard（3）

datakeeper_spawn、scoreboard_init、scoreboard_rmv

### manosaba:scoreboard/decrements（19）

debate、derivate、detitle、discover、discuss、dstitle、execute、executing、infer、jetitle、jstitle、judge、judge2、organize、refute、retitle、rstitle、tribunal、vote

### manosaba:spectator（4）

limit_progress、spectator_hub、spectator_limit、spectator_limit_macro

### manosaba:weapon（4）

data_reset、player_reset、score_init、weapon_reset

### manosaba:weapon/api（4）

cost_operation、weapon_get、weapon_log、weapon_summon

### manosaba:weapon/api/drop（2）

drop_effect、drop_test

### manosaba:weapon/api/fail_repos（7）

cost、full、multi、role1、role2、role3、someone_nearby

### manosaba:weapon/main/assign（1）

assign_main

### manosaba:weapon/main/summon（1）

weapon_all

### manosaba:weapon/main/summon/baton（9）

baton1、baton2、baton3、baton4、baton5、baton6、baton7、baton_all、baton_random

### manosaba:weapon/main/summon/brick（16）

brick1、brick10、brick11、brick12、brick13、brick14、brick2、brick3、brick4、brick5、brick6、brick7、brick8、brick9、brick_all、brick_random

### manosaba:weapon/main/summon/burnstick（12）

burnstick1、burnstick10、burnstick2、burnstick3、burnstick4、burnstick5、burnstick6、burnstick7、burnstick8、burnstick9、burnstick_all、burnstick_random

### manosaba:weapon/main/summon/candlestand（2）

candlestand、candlestand_all

### manosaba:weapon/main/summon/chisel（12）

chisel1、chisel10、chisel2、chisel3、chisel4、chisel5、chisel6、chisel7、chisel8、chisel9、chisel_all、chisel_random

### manosaba:weapon/main/summon/crossbow（2）

crossbow1、crossbow_all

### manosaba:weapon/main/summon/cue（10）

cue1、cue2、cue3、cue4、cue5、cue6、cue7、cue8、cue_all、cue_random

### manosaba:weapon/main/summon/dagger（9）

dagger1、dagger2、dagger3、dagger4、dagger5、dagger6、dagger7、dagger_all、dagger_random

### manosaba:weapon/main/summon/fireaxe（13）

fireaxe1、fireaxe10、fireaxe11、fireaxe2、fireaxe3、fireaxe4、fireaxe5、fireaxe6、fireaxe7、fireaxe8、fireaxe9、fireaxe_all、fireaxe_random

### manosaba:weapon/main/summon/rapier（3）

rapier1、rapier_all、rapier_random

### manosaba:weapon/main/summon/revolver（9）

revolver1、revolver2、revolver3、revolver4、revolver5、revolver6、revolver7、revolver_all、revolver_random

### manosaba:weapon/main/summon/shortspear（11）

shortspear1、shortspear2、shortspear3、shortspear4、shortspear5、shortspear6、shortspear7、shortspear8、shortspear9、shortspear_all、shortspear_random

### manosaba:weapon/main/summon/stone（7）

stone1、stone2、stone3、stone4、stone5、stone_all、stone_random

### manosaba:weapon/main/summon/trainsword（11）

trainsword1、trainsword2、trainsword3、trainsword4、trainsword5、trainsword6、trainsword7、trainsword8、trainsword9、trainsword_all、trainsword_random

### manosaba:weapon/main/use_limit（3）

attack_test、drop_item_summon、weapon_drop

## magics

### magics:（4）

magic_init_cd、magic_reset、magic_start、magic_tick

### magics:dead_test（1）

magic_dead_test

### magics:dead_test/dead_effection（1）

undead

### magics:effection/10_firework（6）

magic10a、magic10a_tick、magic10a_update、magic10b、magic10b_tick、magic10b_update

### magics:effection/11_ash（9）

magic11a、magic11a_back、magic11a_teleport、magic11a_tick、magic11a_update、magic11b、magic11b_dismount、magic11b_tick、magic11b_update

### magics:effection/12_charge（6）

magic12a、magic12a_back、magic12a_back_at、magic12a_tick、magic12a_update、magic12b

### magics:effection/13_power（6）

magic13a、magic13a_check、magic13a_end、magic13a_hit、magic13a_tick、magic13b

### magics:effection/14_gravity_control（2）

magic14a、magic14b

### magics:effection/14_gravity_control/magic14a_check（2）

duration_get、effect_apply

### magics:effection/14_gravity_control/magic14a_self（4）

duration_get、levitation_apply、shift_detect、slow_falling_apply

### magics:effection/14_gravity_control/magic14b_effect（3）

damage、detect、particle

### magics:effection/15_curse（5）

magic15a、magic15a_mark、magic15b、magic15b_cast_at、magic15b_cast_step

### magics:effection/16_fly（9）

magic16a、magic16a_disable、magic16a_enable、magic16a_toggle、magic16b、magic16b_cast_at、magic16b_cast_step、magic16b_end、magic16b_end_check

### magics:effection/17_vampire（5）

magic17a、magic17b、magic17b_20_ticks、magic17b_again、magic17b_update

### magics:effection/18_spark（17）

magic18a、magic18a_dismount、magic18a_tick、magic18a_update、magic18b、magic18b_cast_at、magic18b_cast_step、magic18b_circle_particle、magic18b_clues、magic18b_direction_circle、magic18b_direction_circle_draw、magic18b_direction_circle_tick、magic18b_direction_line、magic18b_direction_line_step、magic18b_fire、magic18b_rotate、magic18b_rotate_tick

### magics:effection/19_lantern（6）

magic19a、magic19b、magic19b_eat、magic19b_eat_before、magic19b_rotate、magic19b_rotate_tick

### magics:effection/1_ice（3）

magic1a、magic1b、magic1b_over

### magics:effection/20_ghost（6）

magic20a、magic20a_fire、magic20a_toggle、magic20b、magic20b_cast_at、magic20b_cast_step

### magics:effection/21_eye（4）

magic21a、magic21a_mark、magic21b、magic21b_curse

### magics:effection/22_red（12）

magic22a、magic22a_cast_step、magic22a_end、magic22a_raycast、magic22a_spawn、magic22a_tick、magic22a_update、magic22b、magic22b_cast_at、magic22b_cast_step、magic22b_enable、magic22b_raycast

### magics:effection/23_reach（8）

magic23a、magic23a_check、magic23a_end、magic23a_tick、magic23b、magic23b_check、magic23b_end、magic23b_tick

### magics:effection/24_portal（11）

magic24_check、magic24_particle、magic24_teleport、magic24_tick、magic24a、magic24b、magic24b_create_point、magic24b_point_check、magic24b_raycast、magic24b_raycast_loop、magic24b_teleport_check

### magics:effection/2_doctor（7）

magic2a_clear、magic2a_r1、magic2a_r2、magic2a_tick、magic2b、magic2b_over、magic2b_tick

### magics:effection/3_hallucinate（2）

magic3a、magic3b

### magics:effection/3_hallucinate/magic3a_check（2）

random、supply

### magics:effection/3_hallucinate/magic3b_check（2）

log_report、random

### magics:effection/3_hallucinate/magic3b_check/last_log（2）

log_check、log_get

### magics:effection/3_hallucinate/magic3b_check/new_log（2）

log_check、log_get

### magics:effection/4_cat（8）

magic4a、magic4a_damge_1、magic4a_damge_2、magic4a_speed、magic4b、magic4b_end、magic4b_summon、magic4b_tick

### magics:effection/5_reflect（4）

magic5a、magic5a_in_mirror_tick、magic5a_teleport_back、magic5a_tick

### magics:effection/6_listen（7）

magic6a、magic6a_80tick、magic6a_80tick_update、magic6a_listening、magic6a_times_6_at、magic6b、magic6b_at

### magics:effection/7_fire_control（1）

magic7a

### magics:effection/7_fire_control/effect（4）

activatied、damage_apply、damage_get、tick

### magics:effection/8_invisibility（6）

magic8a、magic8a_uninv、magic8a_uninv_end、magic8b、magic8b_end、magic8b_summon

### magics:effection/9_turn（6）

magic9a、magic9a_cast_at、magic9a_cast_step、magic9b、magic9b_cast_at、magic9b_cast_step

### magics:magic_give/1（3）

magic1_unlock_give、magic1a_give、magic1b_give

### magics:magic_give/10（3）

magic10_unlock_give、magic10a_give、magic10b_give

### magics:magic_give/11（3）

magic11_unlock_give、magic11a_give、magic11b_give

### magics:magic_give/12（3）

magic12_unlock_give、magic12a_give、magic12b_give

### magics:magic_give/13（3）

magic13_unlock_give、magic13a_give、magic13b_give

### magics:magic_give/14（3）

magic14_unlock_give、magic14a_give、magic14b_give

### magics:magic_give/15（3）

magic15_unlock_give、magic15a_give、magic15b_give

### magics:magic_give/16（3）

magic16_unlock_give、magic16a_give、magic16b_give

### magics:magic_give/17（3）

magic17_unlock_give、magic17a_give、magic17b_give

### magics:magic_give/18（3）

magic18_unlock_give、magic18a_give、magic18b_give

### magics:magic_give/19（3）

magic19_unlock_give、magic19a_give、magic19b_give

### magics:magic_give/2（3）

magic2_unlock_give、magic2a_give、magic2b_give

### magics:magic_give/20（3）

magic20_unlock_give、magic20a_give、magic20b_give

### magics:magic_give/21（3）

magic21_unlock_give、magic21a_give、magic21b_give

### magics:magic_give/22（3）

magic22_unlock_give、magic22a_give、magic22b_give

### magics:magic_give/23（3）

magic23_unlock_give、magic23a_give、magic23b_give

### magics:magic_give/24（3）

magic24_unlock_give、magic24a_give、magic24b_give

### magics:magic_give/3（3）

magic3_unlock_give、magic3a_give、magic3b_give

### magics:magic_give/4（3）

magic4_unlock_give、magic4a_give、magic4b_give

### magics:magic_give/5（3）

magic5_unlock_give、magic5a_give、magic5b_give

### magics:magic_give/6（3）

magic6_unlock_give、magic6a_give、magic6b_give

### magics:magic_give/7（3）

magic7_unlock_give、magic7a_give、magic7b_give

### magics:magic_give/8（3）

magic8_unlock_give、magic8a_give、magic8b_give

### magics:magic_give/9（3）

magic9_unlock_give、magic9a_give、magic9b_give

### magics:magic_regive/10_firework（3）

magic10_unlock_regive、magic10a_regive、magic10b_regive

### magics:magic_regive/11_ash（3）

magic11_unlock_regive、magic11a_regive、magic11b_regive

### magics:magic_regive/12_charge（3）

magic12_unlock_regive、magic12a_regive、magic12b_regive

### magics:magic_regive/13_power（3）

magic13_unlock_regive、magic13a_regive、magic13b_regive

### magics:magic_regive/14_gravity_control（3）

magic14_unlock_regive、magic14a_regive、magic14b_regive

### magics:magic_regive/15_curse（3）

magic15_unlock_regive、magic15a_regive、magic15b_regive

### magics:magic_regive/16_fly（3）

magic16_unlock_regive、magic16a_regive、magic16b_regive

### magics:magic_regive/17_vampire（3）

magic17_unlock_regive、magic17a_regive、magic17b_regive

### magics:magic_regive/18_spark（3）

magic18_unlock_regive、magic18a_regive、magic18b_regive

### magics:magic_regive/19_lantern（3）

magic19_unlock_regive、magic19a_regive、magic19b_regive

### magics:magic_regive/1_ice（3）

magic1_unlock_regive、magic1a_regive、magic1b_regive

### magics:magic_regive/20_ghost（3）

magic20_unlock_regive、magic20a_regive、magic20b_regive

### magics:magic_regive/21_eye（3）

magic21_unlock_regive、magic21a_regive、magic21b_regive

### magics:magic_regive/22_red（3）

magic22_unlock_regive、magic22a_regive、magic22b_regive

### magics:magic_regive/23_reach（3）

magic23_unlock_regive、magic23a_regive、magic23b_regive

### magics:magic_regive/24_portal（3）

magic24_unlock_regive、magic24a_regive、magic24b_regive

### magics:magic_regive/2_doctor（3）

magic2_unlock_regive、magic2a_regive、magic2b_regive

### magics:magic_regive/3_hallucinate（3）

magic3_unlock_regive、magic3a_regive、magic3b_regive

### magics:magic_regive/4_cat（3）

magic4_unlock_regive、magic4a_regive、magic4b_regive

### magics:magic_regive/5_reflect（3）

magic5_unlock_regive、magic5a_regive、magic5b_regive

### magics:magic_regive/6_listen（3）

magic6_unlock_regive、magic6a_regive、magic6b_regive

### magics:magic_regive/7_fire_control（3）

magic7_unlock_regive、magic7a_regive、magic7b_regive

### magics:magic_regive/8_invisibility（4）

magic8_unlock_regive、magic8a_regive、magic8b_regive、magic8c_regive

### magics:magic_regive/9_turn（3）

magic9_unlock_regive、magic9a_regive、magic9b_regive

### magics:scoreboard（1）

score_init

### magics:use/10_firework（3）

magic10b_unlock、magic_10a_ask、magic_10b_ask

### magics:use/11_ash（3）

magic11b_unlock、magic_11a_ask、magic_11b_ask

### magics:use/12_charge（3）

magic12_unlock、magic_12a_ask、magic_12b_ask

### magics:use/13_power（3）

magic13_unlock、magic_13a_ask、magic_13b_ask

### magics:use/14_gravity_control（3）

magic14_unlock、magic_14a_ask、magic_14b_ask

### magics:use/15_curse（3）

magic15b_unlock、magic_15a_ask、magic_15b_ask

### magics:use/16_fly（3）

magic16b_unlock、magic_16a_ask、magic_16b_ask

### magics:use/17_vampire（3）

magic17_unlock、magic_17a_ask、magic_17b_ask

### magics:use/18_spark（3）

magic18_unlock、magic_18a_ask、magic_18b_ask

### magics:use/19_lantern（3）

magic19_unlock、magic_19a_ask、magic_19b_ask

### magics:use/1_ice（3）

magic1b_unlock、magic_1a_ask、magic_1b_ask

### magics:use/20_ghost（3）

magic20_unlock、magic_20a_ask、magic_20b_ask

### magics:use/21_eye（3）

magic21_unlock、magic_21a_ask、magic_21b_ask

### magics:use/22_red（3）

magic22_unlock、magic_22a_ask、magic_22b_ask

### magics:use/23_reach（3）

magic23_unlock、magic_23a_ask、magic_23b_ask

### magics:use/24_portal（3）

magic24_unlock、magic_24a_ask、magic_24b_ask

### magics:use/2_doctor（3）

magic2b_unlock、magic_2a_ask、magic_2b_ask

### magics:use/3_hallucinate（3）

magic3b_unlock、magic_3a_ask、magic_3b_ask

### magics:use/4_cat（3）

magic4b_unlock、magic_4a_ask、magic_4b_ask

### magics:use/5_reflect（3）

magic5b_unlock、magic_5a_ask、magic_5b_ask

### magics:use/6_listen（3）

magic6_unlock、magic_6a_ask、magic_6b_ask

### magics:use/7_fire_control（3）

magic7b_unlock、magic_7a、magic_7b

### magics:use/8_invisibility（4）

magic8b_unlock、magic_8a、magic_8b、magic_8c

### magics:use/9_turn（3）

magic9b_unlock、magic_9a_ask、magic_9b_ask

## props_tiroaw

### props_tiroaw:（3）

break_test、props_tick、reset

### props_tiroaw:api/drop_item（2）

mainhand、offhand

### props_tiroaw:api/health_operation（3）

data_get、health_operation、karoshi

### props_tiroaw:api/item_operation（3）

hotbar_clear、return_item、switch_item

### props_tiroaw:api/reborn（2）

num_assgin、reborn

### props_tiroaw:api/switch_hands（1）

run

### props_tiroaw:asks/common（1）

immolate

### props_tiroaw:asks/common/attack_detect（3）

backstab、data_get、search

### props_tiroaw:asks/common/be_attack_detect（3）

data_get、front_attack、search

### props_tiroaw:asks/common/blood_sacrifice（1）

detect

### props_tiroaw:asks/common/defensive_matrix（1）

using

### props_tiroaw:asks/common/energy_crystal（1）

using

### props_tiroaw:asks/common/luminol（3）

broken_detect、mark、using

### props_tiroaw:asks/common/repair_agent（1）

hand_check

### props_tiroaw:asks/common/umbrella_protection（2）

death、doll

### props_tiroaw:asks/unique（1）

rebrith

### props_tiroaw:asks/unique/electric_baton（2）

off、on

### props_tiroaw:asks/unique/prison_warden（2）

detect、using_eye

### props_tiroaw:asks/unique/resonance_laser（4）

bound_detect、land_detect、search、using

### props_tiroaw:dead_test（1）

prop_dead_test

### props_tiroaw:dead_test/undead（5）

back、back_detect、damge、mark、num_get

### props_tiroaw:effection/activatied_katana（1）

activatied_katana

### props_tiroaw:effection/additional_damage（6）

burn_stick、burning_candle、electric_baton、electric_damage、fire_damage、simple_short_spear

### props_tiroaw:effection/cane（2）

cane、message_set

### props_tiroaw:effection/dandelion（5）

blowing、cherry_rain、immolate、rebrith、rebrith_done

### props_tiroaw:effection/defensive_matrix（6）

activatied、clear_test、mainhand、mateix_kill、matrix_clear、offhand

### props_tiroaw:effection/deny（1）

wooden_prison_warden

### props_tiroaw:effection/energy_crystal（2）

mainhand、offhand

### props_tiroaw:effection/general_effection（2）

dust_effect、fire_effect

### props_tiroaw:effection/luminol（2）

effect、remove_detect

### props_tiroaw:effection/medical_props（3）

bandage、medical_kit、tourniquet

### props_tiroaw:effection/prison_warden（7）

close_monitor、place、player_modify、player_remodify、remove_monitor、using_eye、using_monitor

### props_tiroaw:effection/repair_agent（2）

mainhand、offhand

### props_tiroaw:effection/resonance_laser（4）

damage、mainhand、offhand、summon

### props_tiroaw:effection/resonance_laser/bound（4）

result_check、x、y、z

### props_tiroaw:effection/resonance_laser/rotate（2）

data_get、rotate

### props_tiroaw:effection/standing（3）

mannequin、protect、standing

### props_tiroaw:effection/stone（3）

attack、hold_check、stone

### props_tiroaw:effection/test（3）

data_get、msg、test

### props_tiroaw:effection/tp_anchor（3）

binding、tp、tp_finish

### props_tiroaw:effection/umbrella（3）

cry、loss_effect、normal_umbrella

### props_tiroaw:give/common/blue（7）

burn_stick、cue、grilled_orange、luminol、medical_kit、orange、simple_short_spear

### props_tiroaw:give/common/green（6）

antidote、bandage、energy_crystal、ink、sewing_kit、stone

### props_tiroaw:give/common/orange（2）

dagger、life_crtstal

### props_tiroaw:give/common/orange/standing（2）

scarecrow、standing

### props_tiroaw:give/common/purple（2）

repair_agent、tourniquet

### props_tiroaw:give/common/purple/umbrella（3）

broken_umbrella_1、broken_umbrella_2、umbrella

### props_tiroaw:give/common/red（2）

activatied_katana、defensive_matrix

### props_tiroaw:give/common/white（3）

dust、placeholder、screwdriver

### props_tiroaw:give/common/white/keys（4）

infirmay、nova_studio、stair_storage_room、storag_room

### props_tiroaw:give/common/white/keys/burn_room（2）

1、2

### props_tiroaw:give/common/white/keys/play_room（2）

1、2

### props_tiroaw:give/common/white/twitch（3）

twitch_0、twitch_1、twitch_2

### props_tiroaw:give/unique/cane（1）

cane

### props_tiroaw:give/unique/dandelion（8）

bare_dandelion、cursed_umbrella、dandelion_seed、dandelion_water、decorated_umbrella、full_dandelion、immolate_dagger、sparse_dandelion

### props_tiroaw:give/unique/electric_baton（2）

electric_baton_off、electric_baton_on

### props_tiroaw:give/unique/prison_warden（4）

activatied_prison_warden、eye_of_peison_warden、prison_warden、wooden_prison_warden

### props_tiroaw:give/unique/resonance_laser（2）

resonance_laser_empty、resonance_laser_full

### props_tiroaw:give/unique/tp_cnchor（3）

binded_tp_anchor、empty_tp_anchor、tp_anchor

### props_tiroaw:regive/common/activatied_katana（2）

main_katana、off_katana

### props_tiroaw:regive/common/defensive_matrix（2）

mainhand、offhand

### props_tiroaw:regive/common/twitch（3）

twitch_0、twitch_1、twitch_2

### props_tiroaw:regive/unique/electric_baton/off（5）

detect、main_delay、mainhand_off、off_delay、offhand_off

### props_tiroaw:regive/unique/electric_baton/on（5）

detect、main_delay、mainhand_on、off_delay、offhand_on

### props_tiroaw:regive/unique/prison_warden（3）

eye_of_peison_warden、main_wooden、off_wooden

### props_tiroaw:regive/unique/resonance_laser（5）

detect、mainhand、mainhand_delay、offhand、offhand_delay

### props_tiroaw:regive/unique/tp_anchor（2）

finish、num_assign

### props_tiroaw:repeal/resonance_laser（6）

anim、anim_tp、attack、mainhand、mark、summon

### props_tiroaw:scoreboard（1）

scoreboard_init

## minigames

### minigames:（4）

minigame_reset、minigame_start、minigame_start_macro、score_init

### minigames:api（2）

start_msg、start_msg_test

### minigames:lobby_inv/trigger_items/effection（4）

mini_minus_progress、mini_minus_start、miniready、miniunready

### minigames:lobby_inv/trigger_items/effection/would_you_rather（3）

vote_entity_modify、vote_result、vote_select

### minigames:lobby_inv/trigger_items/item（2）

miniready、miniunready

### minigames:mini1（1）

game_start

### minigames:mini1/init（5）

attributes_add、attributes_remove、player_reset、reset、score_init

### minigames:mini1/interaction_props（3）

accumulate_give、attack_give、defend_give

### minigames:mini1/interaction_props/effection（3）

accumulate、attack、defend

### minigames:mini1/interaction_props/effection/attack_degree（4）

attack1、attack2、attack3、attack4

### minigames:mini1/main（6）

bgm_start、deadtest、rhythm1、rhythm7、rhythm_progress、rhythm_title

### minigames:mini1/main/attributes（2）

freeze、unfreeze

### minigames:mini1/main/game_end（3）

g1_end1、g1_end2、g1game_end

### minigames:mini2（1）

game_start

### minigames:mini2/init（3）

attributes_add、reset、score_init

### minigames:mini2/interaction_props（4）

m1_bowvel_arrow、m1_bowvel_launch、m2_mega_wind_charge_use、m2_meteorite_use

### minigames:mini2/main（3）

bgm_start、eliminate、game_process

### minigames:mini2/main/game_end（3）

g2_end1、g2_end2、g2game_end

### minigames:mini2/main/mode_select（12）

game1、game1_100t、game2、game2_block_disappear、game2_block_disappear_marker、game2_loot_spawn、game2_loot_spawn_macro、game3、game3_bedrock_shovel、game3_creeper_egg_give、game3_creeper_explosion、selection

### minigames:mini3（1）

game_start

### minigames:mini3/init（4）

attributes_add、attributes_remove、reset、score_init

### minigames:mini3/interaction_props（3）

arrow_effect、creeper_explosion、effect

### minigames:mini3/interaction_props/arrow_color_macro（12）

11009018、15970518、16351261、16383998、16767396、1908001、396110、44288、4673362、4983611、8606770、9897479

### minigames:mini3/main（5）

bgm_start、deadtest、game_process、glowing、loot

### minigames:mini3/main/game_end（3）

g3_end1、g3_end2、g3game_end

### minigames:mini4（1）

game_start

### minigames:mini4/init（3）

attributes_add、reset、score_init

### minigames:mini4/interaction_props（8）

banana_peel_activate、banana_peel_use、flashbang_use、gunbarrel_use、landmine_activate、landmine_use、main、welding_gun_use

### minigames:mini4/main（6）

bgm_start、eliminate、game_process、loot_spawn、loot_spawn_macro、player_spread

### minigames:mini4/main/boat（18）

calc_speed、collision_apply、collision_check、collision_compare、collision_receive、destroy、display、display_full、display_pad、display_zero、effects、engine_sound、finalize_speed、first_tick、main、out_control_tick、show_out_control、update

### minigames:mini4/main/boat/gun（9）

assign_player_id、bullet_dispose、bullet_hit_boat、bullet_tick、fire、fire_from_advancement、gun_heat、hit_feedback、rider_tick

### minigames:mini4/main/boat/sqrt（2）

init、iter

### minigames:mini4/main/game_end（3）

g4_end1、g4_end2、g4game_end

### minigames:mini5（1）

game_start

### minigames:mini5/init（3）

attributes_add、reset、score_init

### minigames:mini5/main（6）

bgm_start、capture、eliminate、game_process、item_give、player_spread

### minigames:mini5/main/game_end（3）

g5_end1、g5_end2、g5game_end

### minigames:mini6（1）

game_start

### minigames:mini6/init（3）

attributes_add、reset、score_init

### minigames:mini6/interaction_props（1）

props_tick

### minigames:mini6/interaction_props/crossbow（9）

ak47_use、aug_use、m1014_use、m14_use、m4a1s_use、mk47_use、mp9_use、uzi_use、vector_use

### minigames:mini6/interaction_props/magazine（5）

45_use、9x19_use、ak_use、ar_use、m62_use

### minigames:mini6/main（2）

eliminate、game_process

### minigames:mini6/main/game_end（3）

g5_end1、g5_end2、g5game_end

## tasks

### tasks:（1）

task_init

### tasks:back_prison（3）

back_detect、back_end、back_start

### tasks:back_prison/door_operation（4）

close、close_door、open、open_door

### tasks:back_prison/punish（3）

punish、rearrest、release_person

### tasks:bossbar（27）

bossbar_color_green、bossbar_color_red、bossbar_color_yellow、bossbar_init_1、bossbar_init_10、bossbar_init_11、bossbar_init_12、bossbar_init_13、bossbar_init_14、bossbar_init_15、bossbar_init_16、bossbar_init_17、bossbar_init_18、bossbar_init_19、bossbar_init_2、bossbar_init_20、bossbar_init_3、bossbar_init_4、bossbar_init_5、bossbar_init_6、bossbar_init_7、bossbar_init_8、bossbar_init_9、bossbar_init_group、bossbar_init_special、task_bossbar_reset、task_time_cast

### tasks:frist_day_task（5）

blockade、frist_task_finish、frist_task_start、gather、gather_detect

### tasks:frist_day_task/arrest（3）

arrest、arrest_animition、arrest_finish

### tasks:frist_day_task/warden_says（4）

part1、part2-1、part2-2、part3

### tasks:group（1）

grouptask_finish

### tasks:group/1_collect_drug（5）

group1_check、group1_detect、group1_init、group1_start、group1_success

### tasks:group/1_collect_drug/group1_effect（2）

group1_full、group1_submit

### tasks:group/2_sweep_floor（5）

group2_check、group2_detect、group2_init、group2_start、group2_success

### tasks:group/3_transport_food（4）

check、detect、start、success

### tasks:group/3_transport_food/effect（2）

full、submit

### tasks:group/grouptask_assign（1）

grouptask_assign

### tasks:private/explore（2）

exploretask_finish、exploretask_success

### tasks:private/explore/10_playroom（2）

explore10_detect、explore10_start

### tasks:private/explore/11_lobby2f（2）

explore11_detect、explore11_start

### tasks:private/explore/12_liveroom1f（2）

explore12_detect、explore12_start

### tasks:private/explore/13_liveroom2f（2）

explore13_detect、explore13_start

### tasks:private/explore/14_infirmary（2）

explore14_detect、explore14_start

### tasks:private/explore/15_guestroom（2）

explore15_detect、explore15_start

### tasks:private/explore/1_atrium（2）

explore1_detect、explore1_start

### tasks:private/explore/2_lobby1f（2）

explore2_detect、explore2_start

### tasks:private/explore/3_showerroom（2）

explore3_detect、explore3_start

### tasks:private/explore/4_burnroom（2）

explore4_detect、explore4_start

### tasks:private/explore/5_noahstudio（2）

explore5_detect、explore5_start

### tasks:private/explore/6_library（2）

explore6_detect、explore6_start

### tasks:private/explore/7_punishmentroom（2）

explore7_detect、explore7_start

### tasks:private/explore/8_museum（2）

explore8_detect、explore8_start

### tasks:private/explore/9_receptionroom（2）

explore9_detect、explore9_start

### tasks:private/privatetask_assign（2）

privatetask_assign、privatetask_macro

### tasks:private/survey（1）

surveytask_finish

### tasks:private/survey/1_find_book（5）

survey1_check、survey1_detect、survey1_init、survey1_start、survey1_success

### tasks:private/survey/2_prison（5）

survey2_check、survey2_detect、survey2_init、survey2_start、survey2_success

### tasks:private/survey/3_fix_cover（5）

survey3_check、survey3_detect、survey3_init、survey3_start、survey3_success

### tasks:private/survey/4_clear_showerroom（5）

survey4_check、survey4_detect、survey4_init、survey4_start、survey4_success

### tasks:private/survey/5_check_furnace（5）

survey5_check、survey5_detect、survey5_init、survey5_start、survey5_success

### tasks:private/wanna_do（1）

wanadotask_finish

### tasks:scoreboard（1）

scoreboard_init

### tasks:task_frame（7）

daily_task_start、task_assign、task_end、task_minus、task_msg、task_reset、task_start

### tasks:task_frame/bossbar（2）

bossbar_cast、bossbar_set

### tasks:task_frame/exitprog（2）

add、set

### tasks:task_frame/fail_punish（1）

punish_assign

### tasks:task_frame/fail_punish/clear（2）

clear、slot_get

### tasks:task_frame/reward_give（4）

1、2、3、random

### tasks:task_frame/task_flow（9）

check、check_macro、day_record、day_record_macro、finish_record、notask_record、record、reseult_record、unfinish_record

### tasks:task_frame/test_function（3）

task_finish、task_skip、test_task_start

### tasks:task_frame/tips（5）

accomplice_tips、general_tips、killer_majo_tips、majo_tips、reserve_majo_tips

### tasks:task_frame/tips/general_tips（3）

item、map、other

## props

### props:（5）

break_test、check_hand、props_reset、props_sec、props_tick

### props:asks/common（23）

activated_scroll、broom、check_move、conch、crystalball、damage_potion、deathbook、doll、enable_move、lantern_off、lantern_on、last_rope、main_broom、mirror、off_broom、pendant、rope、rope_sound、scroll、sculpture、sparklingwater、tarot、treatment_potion

### props:asks/unique（3）

13、crossbow_shot、simple_spear

### props:break_give（1）

foil_break

### props:dead_test（3）

prop_dead_test、undead_begin、undead_effect

### props:dead_test/compass（2）

check_compass、compass

### props:dead_test/doll（3）

check_doll、doll、doll_main

### props:dead_test/tarot（1）

tarot

### props:effection/common/landmine（2）

landmine_boom、summon_landmine

### props:effection/common/notebook（5）

book_particle、booksaving、delete_book、give_motion、save_book

### props:effection/common/notebook/written_book（4）

book_giver、give_written_book、modify_book、random_book

### props:effection/common/scroll（17）

activated_scroll_effect、break_scroll、check_color、check_note_color、game_color_check、game_player_check、give_activated_scroll、give_motion、round_init、round_start、round_win、scroll_escape、scroll_particle、scroll_use_check、show_notecolor、summon_portal、transport_scroll

### props:effection/common/tarot（2）

get_damage、tarot

### props:effection/common/tarot/tarot_effection（9）

tarot1、tarot2、tarot3、tarot4、tarot5、tarot6、tarot7、tarot8、tarot_effect

### props:give/common/broom（1）

broom

### props:give/common/brush（1）

brush

### props:give/common/compass（1）

compass

### props:give/common/conch（1）

conch

### props:give/common/crystalball（1）

crystalball

### props:give/common/deathbook（1）

deathbook

### props:give/common/doll（1）

doll

### props:give/common/katana（1）

katana

### props:give/common/landmine（1）

landmine

### props:give/common/lantern（2）

lantern_off、lantern_on

### props:give/common/mirror（1）

mirror

### props:give/common/notebook（1）

book

### props:give/common/pendant（1）

pendant

### props:give/common/potion（8）

blindness_potion、damage_potion、health_boost_potion、invisibility_potion、nausea_potion、poison_potion、saturation_potion、treatment_potion

### props:give/common/rope（1）

rope

### props:give/common/scroll（2）

activated_scroll、scroll

### props:give/common/sculpture（1）

sculpture

### props:give/common/soap（1）

soap

### props:give/common/sparklingwater（1）

sparklingwater

### props:give/common/stick（1）

stick

### props:give/common/tarot（1）

tarot

### props:give/unique/13（1）

13

### props:give/unique/crossbow（3）

arrow、arrow_13、crossbow

### props:give/unique/simple_spear（5）

broken_simple_spear、foil、hairband、scabbard、simple_spear

### props:regive/common/broom（5）

broom、broom_fall_apart、give_broom、main_broom、off_broom

### props:regive/common/crystalball（2）

crystalball、regive_crystalball

### props:regive/common/deathbook（3）

book_kill、clear_deathbook、deathbook

### props:regive/common/doll（4）

clear_doll、doll、get_name、give_doll

### props:regive/common/katana（1）

katana

### props:regive/common/lantern（3）

damage_mainhand、damage_offhand、lantern_damage

### props:regive/common/lantern/off（4）

give_mainhand、give_offhand、lantern_mainhand、lantern_offhand

### props:regive/common/lantern/on（4）

give_mainhand、give_offhand、lantern_mainhand、lantern_offhand

### props:regive/common/rope（4）

give_main_rope、give_off_rope、main_rope、off_rope

### props:regive/common/sculpture（4）

give_sculpture、regive_sculpture、sculpture、sculpture_break

### props:regive/common/tarot（3）

give_tarot、regive_tarot、tarot

### props:scoreboard（1）

scoreboard_init

## props_skadi

### props_skadi:（3）

break_test、props_reset、props_tick

### props_skadi:break_give（1）

destructive_ai_break

### props_skadi:effection/common/candle（1）

candle_used

### props_skadi:effection/common/creative_ai（6）

creative_ai_destroy、creative_ai_evil、creative_ai_kill、creative_ai_regular、creative_ai_used、creative_ai_warn

### props_skadi:effection/common/dynamic_auxiliary_device（2）

dynamic_auxiliary_device_tick、dynamic_auxiliary_device_used

### props_skadi:effection/common/empty_matchbox（1）

empty_matchbox_used

### props_skadi:effection/common/ethanol（3）

ethanol_cloud_replace、ethanol_cloud_tick、ethanol_used

### props_skadi:effection/common/infinite_book（6）

infinite_book_regular、infinite_book_special、infinite_book_special_20t、infinite_book_special_tick、infinite_book_used、infinite_book_used_2t

### props_skadi:effection/common/infinite_book/overwhelm（51）

1、10、11、12、13、14、15、16、17、18、19、2、20、21、22、23、24、25、26、27、28、29、3、30、31、32、33、34、35、36、37、38、39、4、40、41、42、43、44、45、46、47、48、49、5、50、6、7、8、9、formula_macro

### props_skadi:effection/common/match（2）

match_marker_tick、match_used

### props_skadi:effection/common/matchbox（1）

matchbox_used

### props_skadi:effection/common/mirror_shard（3）

mirror_shard_additional_sharp、mirror_shard_damage_check、mirror_shard_used

### props_skadi:effection/common/painkiller（2）

painkiller_addiction_tick、painkiller_used

### props_skadi:effection/common/rapier（7）

rapier_block_success、rapier_block_tick、rapier_hold_charge、rapier_hold_shift、rapier_hold_tick、rapier_lunge_hit、rapier_used

### props_skadi:effection/common/simple_explosive（2）

simple_explosive_tick、simple_explosive_used

### props_skadi:effection/common/simple_molotov（2）

simple_molotov_cloud_replace、simple_molotov_used

### props_skadi:effection/unique/incorporeity（3）

incorporeity_damage、incorporeity_tick、incorporeity_used

### props_skadi:effection/unique/nnk_rifle（10）

nnk_fire、nnk_rifie_fire_macro、nnk_rifle_bullet_damage、nnk_rifle_bullet_damage_macro、nnk_rifle_bullet_flying、nnk_rifle_bullet_recursion、nnk_rifle_headshot、nnk_rifle_hitbox_check、nnk_rifle_hold_tick、nnk_rifle_used

### props_skadi:give/common/blue（8）

copper_dagger、empty_matchbox、match、matchbox、painkiller、prussian_blue、red_phosphorus、simple_molotov

### props_skadi:give/common/gold（2）

dynamic_auxiliary_device、holy_mantle

### props_skadi:give/common/green（3）

burning_candle、candle、ethanol

### props_skadi:give/common/purple（6）

creative_ai、crude_potassium_cyanide、infinite_book、mirror_shard、simple_explosive、sus_prussian_blue

### props_skadi:give/common/red（1）

rapier

### props_skadi:give/unique/incorporeity（1）

incorporeity

### props_skadi:give/unique/nnk_rifle（1）

nnk_rifle

### props_skadi:regive/common/creative_ai（2）

mainhand、offhand

### props_skadi:regive/common/destructive_ai（2）

mainhand、offhand

### props_skadi:regive/common/dynamic_auxiliary_device（2）

mainhand、offhand

### props_skadi:regive/common/rapier（2）

mainhand、offhand

### props_skadi:regive/unique/nnk_rifle（2）

mainhand、offhand

### props_skadi:scoreboard（1）

scoreboard_init

## talent

### talent:（3）

break_test、reset、start

### talent:api/descript（3）

talent_desc1、talent_desc2、talent_desc_storage

### talent:api/descript/send（4）

talent_msg1、talent_msg1_macro、talent_msg2、talent_msg2_macro

### talent:effection/10_addition_painter（1）

give

### talent:effection/11_addition_draw（1）

give

### talent:effection/12_ability_collector（8）

accessories、accessories0、accessories1、accessories2、accessories3、accessories4、collector、give

### talent:effection/13_ability_soul_bond（10）

bind_logic、death_check、do_bind、give、on_death、on_death_check、on_task、reward_helper、show_list、tick

### talent:effection/14_ability_sturdy（2）

check、give

### talent:effection/15_ability_reverse（2）

give、reverse

### talent:effection/16_advanced_mathematics（1）

give

### talent:effection/17_ability_unseen（11）

break、buff、give、particle、particle1、particle2、particle3、random、reset、timer、unseen

### talent:effection/18_ability_speed（2）

check、give

### talent:effection/19_addition_tracker（1）

give

### talent:effection/1_addition_parry（1）

give

### talent:effection/20_ability_chorus（9）

ally_buff、ally_chaos、ally_mixed、chorus_consume、death、give、reduce_burden、reset、self_penalty

### talent:effection/21_ability_careful（5）

corpse_track、give、track_cd、track_reset、track_success

### talent:effection/22_addition_foil（1）

give

### talent:effection/23_ability_narcolepsy（3）

give、hallucination、scatter

### talent:effection/2_ability_alert（5）

alert、alert_cd、alert_reset、alert_success、give

### talent:effection/3_addition_chivalrous（9）

arrow1、arrow2、arrow3、arrow4、arrow5、bow、effect、give、kill

### talent:effection/4_addition_vampire（1）

give

### talent:effection/5_ability_gourmet（12）

bad_decrease、bad_health、bad_nausea、bad_poison、bad_random、give、good_attack、good_random、good_range、good_speed、random_neg、random_pos

### talent:effection/6_ability_insensitive（2）

dwitchprog_set、give

### talent:effection/7_ability_vacumm（5）

cooldown、effect、give、playsound、test

### talent:effection/8_ability_unobtrusive（5）

buff、give、timer、timer_reset、unobtrusive

### talent:effection/9_ability_pharmacy（2）

check、give

### talent:icon（1）

type_get

### talent:icon/type（23）

1、10、11、12、13、14、15、16、17、18、19、2、20、21、22、23、3、4、5、6、7、8、9

### talent:scoreboard（1）

scoreboard_init

### talent:select（3）

random_macro、talent_assign、talent_random

### talent:talent_give（1）

give

## props_myc

### props_myc:（3）

break_test、props_reset、props_tick

### props_myc:asks/common（2）

357magnum、detector

### props_myc:asks/unique（2）

ceremonial、realgun

### props_myc:break_give（8）

branch_break、candlestand_break、carbonized_brick_break、chisel_break、fireaxe_break、flowerpot_break、syringe_use、train_sword_break

### props_myc:effection/common/357magnum（2）

mainhand、offhand

### props_myc:effection/common/detector（7）

damage_effect_main、damage_effect_off、detector_check、name_get、report、report_empty、ringing

### props_myc:effection/common/electric_grenade（9）

grenade_act、grenade_boom、grenade_boom_cycle、grenade_minus、grenade_minus_warm、grenade_ready_boom、grenade_sound_minus、grenade_warm、grenade_warm_sound_minus

### props_myc:effection/common/eye_crystal（1）

eye_crystal

### props_myc:effection/common/nightmare_pendant（7）

cast_effect、cast_effect_macro、choose_msg、choose_progress、morning_effect、night_effect、used_ask

### props_myc:effection/common/nightmare_pendant/fail_repos（1）

in_status

### props_myc:effection/common/syringe_lkn1r（1）

lkn1r_ask

### props_myc:effection/common/syringe_lkn2r（1）

lkn2r_ask

### props_myc:effection/common/syringe_majo（3）

syringe_majo、syringe_majo_minus、syringe_majo_timeout

### props_myc:effection/common/syringe_shrink（3）

shrink_ask、shrink_minus、shrink_timeout

### props_myc:effection/common/ticl4（5）

ticl4_crush、ticl4_inground_test、ticl4_pool、ticl4_pool_effect、ticl4_used

### props_myc:effection/unique/ceremonial（3）

ceremonial_actived、ceremonial_minus、ceremonial_unlock

### props_myc:effection/unique/realgun（2）

mainhand、offhand

### props_myc:give/common/blue（5）

adrenaline、carbonized_birck、syringe_lkn、syringe_lkq、train_sword

### props_myc:give/common/gold（4）

detector、syringe_jjh、syringe_lkq、syringe_shrink

### props_myc:give/common/gold/357magnum（1）

357magnum

### props_myc:give/common/gold/electric_grenade（2）

electric_grenade、electric_grenade_warm

### props_myc:give/common/gold/nightmare_pendant（1）

nightmare_pendant

### props_myc:give/common/green（2）

candlestand、chisel

### props_myc:give/common/purple（7）

adrenaline_pro、eye_crystal、fireaxe、syringe_jlz、syringe_lkn、syringe_lkq、ticl4

### props_myc:give/common/red（1）

syringe_majo

### props_myc:give/common/white（3）

branch、flint、flowerpot

### props_myc:give/unique/ceremonial_sword（3）

cere_actived_give、ceremonial_give、ceremonial_give_macro

### props_myc:give/unique/real_gun（1）

realgun_give

### props_myc:regive/common/detector（4）

damage_operation、detector_failed_regive、detector_regive、failed_cast

### props_myc:regive/common/detector/regives（4）

failed_main、failed_off、used_main、used_off

### props_myc:regive/common/electric_grenade（2）

electric_grenade、electric_grenade_warm

### props_myc:regive/unique/ceremonial（3）

ceremonial_actived_regive、ceremonial_regive、ceremonial_regive_macro

### props_myc:regive/unique/realgun（6）

detect、mainhand、mainhand_delay、offhand、offhand_delay、test_mainhand

### props_myc:scoreboard（1）

scoreboard_init

## damage

### damage:（4）

damage_reset、damage_reset_general、dmg_every5t、stat_reset

### damage:advance（1）

blunt

### damage:damages/bleed_damage（10）

bleed_clear、bleed_main、bleed_mild、bleed_moderate、bleed_severe、bleed_test、bleeding、hemorrhagic_cure、hemorrhagic_degree、hemorrhagic_progress

### damage:damages/blunt_damage（9）

blunt_assign、blunt_clear、blunt_cycle、blunt_mild、blunt_moderate、blunt_seeground、blunt_severe、blunt_severe_clear、blunt_test

### damage:damages/burn_damage（8）

burn_clear、burn_degree、burn_mild、burn_moderate、burn_severe、burn_start、burn_test、burndmg_save

### damage:damages/drown_damage（8）

drown_clear、drown_degree、drown_mild、drown_moderate、drown_severe、drown_start、drown_test、drowndmg_save

### damage:damages/explode_damage（8）

explode_clear、explode_degree、explode_mild、explode_moderate、explode_severe、explode_start、explode_test、explodedmg_save

### damage:damages/fall_damage（8）

fall_clear、fall_degree、fall_mild、fall_moderate、fall_severe、fall_start、fall_test、falldmg_save

### damage:damages/freeze_damage（8）

freeze_clear、freeze_degree、freeze_mild、freeze_moderate、freeze_severe、freeze_start、freeze_test、freezedmg_save

### damage:damages/inwall_damage（8）

inwall_clear、inwall_degree、inwall_mild、inwall_moderate、inwall_severe、inwall_start、inwall_test、inwalldmg_save

### damage:damages/player_damage（3）

player_start、player_test、playerdmg_save

### damage:damages/projectile_damage（3）

projectile_start、projectile_test、projectiledmg_save

### damage:damages/shock_damage（8）

shock_clear、shock_degree、shock_mild、shock_moderate、shock_severe、shock_start、shock_test、shockdmg_save

### damage:damages/total_test（3）

otherdmg_save、total_delay、total_test

### damage:regens（4）

drown_regen、inwall_regen、regen_debuff_test、regen_test

### damage:regens/debuffs（3）

regen_mild、regen_moderate、regen_severe

### damage:scoreboard（1）

scoreboard_init

## props_mtiao

### props_mtiao:（3）

break_test、props_tick、reset

### props_mtiao:break_give（7）

chivalrous1、chivalrous2、chivalrous3、chivalrous4、lzya、rebar_break、vampire

### props_mtiao:dead_test（1）

prop_dead_test

### props_mtiao:effection/art（4）

art、art_check_attack、art_check_hurt、art_remove

### props_mtiao:effection/beauty（12）

art、art_remove、beethoven、beethoven_remove、master、master_remove、music、music_remove、paint、paint_remove、picasso、picasso_remove

### props_mtiao:effection/dart/fear（8）

arrow_fly、arrow_kill、clue_replace、fear_check、fear_remove、fear_tick、summon_dart、target

### props_mtiao:effection/eject_button（1）

eject

### props_mtiao:effection/magent_bomb（6）

attain、bomb_tick、explode、kill、ready、used

### props_mtiao:effection/tablet（1）

consume

### props_mtiao:effection/thrown_object/fire（6）

burning_tick、circle、clue_summon、on_landing_armor_stand、remove_burning、summon_fire

### props_mtiao:effection/thrown_object/ice（6）

circle、clue_summon、frozen_tick、on_landing_armor_stand、remove_freezze、summon_snow

### props_mtiao:effection/vampire（6）

crystallization、fire、health、hurt、particle、vampire_tick

### props_mtiao:give/common/blue（5）

beethoven、bottled_fire、bottled_ice、fear_dart、picasso

### props_mtiao:give/common/green（1）

art

### props_mtiao:give/common/orange（1）

magent_bomb

### props_mtiao:give/common/purple（3）

eject_button、master、steel

### props_mtiao:give/common/white（2）

clay、railing

### props_mtiao:give/unique/lyza（4）

check、lyza、particle、ready

### props_mtiao:give/unique/tablet（1）

tablet

### props_mtiao:give/unique/vampire（2）

blood_crystallization、vampire

### props_mtiao:regive/common（8）

beethoven_mainhand、beethoven_offhand、master_mainhand、master_offhand、picasso_mainhand、picasso_offhand、tablet_mainhand、tablet_offhand

### props_mtiao:scoreboard（1）

scoreboard_init

## plugins

### plugins:（4）

plugin_sec、plugin_tick、plugins_reset、scoreboard_init

### plugins:asks/arisa（1）

arisa_check_condition

### plugins:asks/kurobe（2）

kurobe_attacked、kurobe_give_hairband

### plugins:asks/maago（1）

maago_attack_check

### plugins:dead_test（1）

plugin_dead_test

### plugins:effect/anan（4）

anan_check、anan_effect、anan_end、anan_start

### plugins:effect/arisa（2）

arisa_fire、shoot_fire

### plugins:effect/ema（2）

ema_check_arround、ema_remove_witch

### plugins:effect/hanna（2）

hanna_give_effect、hanna_remove_effect

### plugins:effect/hiro（2）

hiro_add_witch、hiro_remove_witch

### plugins:effect/koko（5）

koko_bossbar_init、koko_bossbar_invisible、koko_bossbar_value、koko_effect、koko_init

### plugins:effect/kurobe（1）

kurobe_protect

### plugins:effect/linkage/ema_meruru（2）

ema_meruru_check、ema_meruru_effect

### plugins:effect/linkage/hanna_sherii（5）

hanna_sherii_check、hanna_sherii_effect、hanna_sherii_kill、hanna_sherii_marriage、hanna_sherii_remove

### plugins:effect/linkage/hiro_ema（2）

hiro_ema_check、hiro_ema_effect

### plugins:effect/linkage/hiro_noa（1）

hiro_noa_effect

### plugins:effect/linkage/hiro_yuki_ema（1）

hiro_yuki_ema_effect

### plugins:effect/linkage/kurobes（3）

kurobes_check、kurobes_effect、kurobes_work

### plugins:effect/linkage/maago_meruru（2）

maago_meruru_check、maago_meruru_effect

### plugins:effect/linkage/miria_anan（2）

miria_anan_check、miria_anan_effect

### plugins:effect/linkage/noa_anan（4）

noa_anan_effect、noa_anan_magic、noa_anan_magic_effect、noa_anan_remove

### plugins:effect/linkage/yuki_ema（2）

yuki_ema_check、yuki_ema_effect

### plugins:effect/linkage/yuki_meruru_warden（1）

yuki_meruru_warden_effect

### plugins:effect/maago（1）

maago_recover

### plugins:effect/meruru（2）

meruru_check、meruru_recover

### plugins:effect/miria（2）

miria_check、miria_effect

### plugins:effect/nanoka（2）

nanoka_check_arround、nanoka_remove_witch

### plugins:effect/noa（2）

noa_check、noa_effect

### plugins:effect/reia（2）

reia_check、reia_looking

### plugins:effect/sherii（2）

sherii_give_effect、sherii_remove_effect

### plugins:effect/warden（4）

warden_effect、warden_give_effect、warden_remove_effect、warden_work

### plugins:effect/yuki（1）

yuki_add_witch

### plugins:give_plugins/green（4）

give_plugin_arisa、give_plugin_maago、give_plugin_sherii、give_plugin_yuki

### plugins:give_plugins/orange（4）

give_plugin_hiro、give_plugin_kurobe、give_plugin_meruru、give_plugin_miria

### plugins:give_plugins/pink（4）

give_plugin_anan、give_plugin_ema、give_plugin_reia、give_plugin_warden

### plugins:give_plugins/yellow（4）

give_plugin_hanna、give_plugin_koko、give_plugin_nanoka、give_plugin_noa

### plugins:message/yuki（1）

yuki_get

## props_songbing

### props_songbing:（4）

break_test、load、props_tick、reset

### props_songbing:asks/common（3）

eastern_off、eastern_on、gungnir

### props_songbing:break_give（3）

gungnir_break、highlighter_break、pike_break

### props_songbing:dead_test（1）

prop_dead_test

### props_songbing:effection（1）

lightdust

### props_songbing:effection/eastern（2）

eastern_clear、eastern_give

### props_songbing:effection/gungnir（4）

get_damage、gungnir_tp、on_landing、onground

### props_songbing:effection/highlight（10）

dye_blue、dye_purple、dye_red、dye_yellow、highlighter、highlighter_end、palette、palette_end、purple、purple_shoot

### props_songbing:effection/highlight/painter_skill（6）

blue、purple、purple_shoot、purple_tag_clear、red、yellow

### props_songbing:effection/ice（2）

glacies、normal

### props_songbing:effection/ice/particle（1）

fr_charge

### props_songbing:effection/ice/target（4）

fr_delay、fr_main、gl_main、judge

### props_songbing:effection/nine（2）

nine、nine_check

### props_songbing:effection/sucker（3）

on_landing、onground、summon_tp

### props_songbing:effection/three（2）

three、three_check

### props_songbing:give/common/blue（1）

pike

### props_songbing:give/common/green（5）

lightdust、nine、sucker、three、twine

### props_songbing:give/common/green/dye（4）

blue_dye、purple_dye、red_dye、yellow_dye

### props_songbing:give/common/green/highlighter（2）

highlighter、palette

### props_songbing:give/common/purple（1）

gungnir

### props_songbing:give/common/purple/eastern_master（2）

eastern_master_off、eastern_master_on

### props_songbing:give/common/red（1）

ice

### props_songbing:give/common/white（1）

ring

### props_songbing:regive/common/gungnir（3）

give_gungnir、gungnir、regive_gungnir

### props_songbing:regive/common/highlighter（4）

highlighter_mainhand、highlighter_offhand、palette_mainhand、palette_offhand

### props_songbing:regive/common/master（3）

damage_mainhand、damage_offhand、eastern_damage

### props_songbing:regive/common/master/off（4）

give_mainhand、give_offhand、master_mainhand、master_offhand

### props_songbing:regive/common/master/on（4）

give_mainhand、give_offhand、master_mainhand、master_offhand

### props_songbing:scoreboard（1）

scoreboard_init

## api

### api:camera_shaking（3）

camera_shaking_core、camera_shaking_macro、scoreboard_init

### api:explosion_motion（9）

absolute_end_crystal_spawn、absolute_explosion_step、absolute_motion_core、local_end_crystal_spawn、local_explosion_step、local_motion_core、newton_sqrt_iteration、parameter_calculation、scoreboard_init

### api:explosion_motion/check（4）

data_get、detect、start、tellraw

### api:forbid_hotbar（2）

enter、exit

### api:forbid_hotbar/slot_detect（1）

start

### api:gas（5）

gas_core、gas_expand、gas_marker_spawn、gas_tick、scoreboard_init

### api:hitbox（2）

start、use_example

### api:oob（3）

detect、enter、exit

### api:oob/enter（2）

item_transfer、mark

### api:oob/exit（4）

damage、mannequin、search、tp

### api:oob/interupt（5）

be_attacked、interupt_effect、mannequin、player、search

### api:oob/sound（4）

block_data、hurt_data、hurt_detect、player_detect

### api:oob/sound/playsound（2）

hurt、step

### api:projection（4）

projectile_motion_modify、projectile_spawn、projection_core、scoreboard_init

## props_anan

### props_anan:（4）

break_test、load、props_tick、reset

### props_anan:asks/common（3）

echo_use、gun_use、mem_use

### props_anan:break_give（1）

stun_gun_break

### props_anan:dead_test（1）

prop_dead_test

### props_anan:effection/echo_anchor（3）

anchor_test、anchor_tick、anchor_update

### props_anan:effection/echo_anchor/anchor_finish（7）

anchor_evidence、anchor_finish、id_get、name_append、name_store、num_get、test

### props_anan:effection/echo_anchor/spread_ring（2）

spread_ring、tick

### props_anan:effection/echo_anchor/summon（1）

summon

### props_anan:effection/judge_anan（2）

caster、kill_target

### props_anan:effection/judge_anan/particle（4）

jd_charge、jd_strike、th_charge、th_strike

### props_anan:effection/judge_anan/target（5）

jd_delay、jd_main、main、th_delay、th_main

### props_anan:effection/stun_gun（6）

stun_hit、stun_init、stun_interact、stun_paralyze、stun_tick、stun_weather

### props_anan:give/common/blue（2）

echo、mem

### props_anan:give/common/orange（1）

stun_gun

### props_anan:give/common/red（1）

judge

### props_anan:scoreboard（1）

scoreboard_init

## supplies

### supplies:（1）

supplies_tick

### supplies:scoreboard（1）

scoreboard_init

### supplies:supply_frame（5）

supply_activatied、supply_detect、supply_give、supply_reset、supply_reward

### supplies:supply_frame/chest（1）

container_reset

### supplies:supply_frame/searching_chest/monitor/check（3）

check_macro、check_start、restore

### supplies:supply_frame/searching_chest/monitor/click（5）

activate、append、repeat_check、search、start

### supplies:supply_frame/searching_chest/test（1）

summon_example

### supplies:supply_frame/searching_chest/update（5）

countdown、detect、finish、time_init、unlock

### supplies:supply_frame/summon_chest（3）

init、random_macro、transmit

### supplies:supply_frame/supply_count（1）

count_update

### supplies:supply_frame/supply_test（2）

give_test、supply_start

### supplies:type/10_noah_studio（1）

random

### supplies:type/11_infirmary（1）

random

### supplies:type/12_museum（1）

random

### supplies:type/1_dining_table（1）

random

### supplies:type/2_storage_room（1）

random

### supplies:type/3_outside（1）

random

### supplies:type/4_atrium（1）

random

### supplies:type/5_shower_room（1）

random

### supplies:type/6_libaray（1）

random

### supplies:type/7_play_room（1）

random

### supplies:type/8_lobby_table（1）

random

### supplies:type/9_burn_room（1）

random

### supplies:type/special（2）

dandelion_mark、dandelion_summon

## general_props

### general_props:give/blue（1）

blue1

### general_props:give/blue/potion（8）

potion1、potion2、potion3、potion4、potion5、potion6、potion7、potion8

### general_props:give/green（7）

green1、green2、green3、green4、green5、green6、green7

### general_props:give/orange（8）

orange1、orange2、orange3、orange4、orange5、orange6、orange7、orange8

### general_props:give/purple（7）

purple1、purple2、purple3、purple4、purple5、purple6、purple7

### general_props:give/red（2）

red1、red2

### general_props:give/white（2）

white1、white2

### general_props:random/green（2）

green_give、random

### general_props:random/potion（2）

potion_give、random

### general_props:scoreboard（1）

scoreboard_init

## lobby

### lobby:（1）

lobby_reset

### lobby:game_start（2）

minus_progress、minus_start

### lobby:game_start/sounds（5）

pitch1、pitch2、pitch3、pitch4、pitch5

### lobby:scoreboard（1）

score_init

### lobby:trigger_items（4）

inv_test_progress、item_kill、lobby_inv、lobby_inv_effect

### lobby:trigger_items/effection（9）

minigame、permission_check、ready、ready_fail_max、spectator、start、tutorial1、unready、unstart

### lobby:trigger_items/item（6）

ready、spectator、start、tutorial1、unready、unstart

### lobby:tutorials（1）

offline_exit_test

### lobby:tutorials/tutorial_1（9）

back_hub、cam1_warden_said、cam2_warden_said、cam3_warden_said、cam4_warden_said、cam5_warden_said、tutorial1_end_title、tutorial1_progress、tutorial1_start

## magic

### magic:（3）

magic_properties、player_reset、score_init

### magic:api/ask/magic_a（4）

info_cast、magic_a、magic_cost、mp_insufficient

### magic:api/ask/magic_b（4）

info_cast、magic_a、magic_cost、mp_insufficient

### magic:api/cd/decrement（1）

cd_minus_loop

### magic:api/cd/decrement/cd1（3）

cd1_execute、cd1_minus、cd1_ping

### magic:api/cd/decrement/cd2（3）

cd2_execute、cd2_minus、cd2_ping

### magic:api/cd/decrement/cd3（3）

cd3_execute、cd3_minus、cd3_ping

### magic:api/cd/decrement/mcd1（3）

mcd1_execute、mcd1_minus、mcd1_ping

### magic:api/cd/decrement/mcd2（3）

mcd2_execute、mcd2_minus、mcd2_ping

### magic:api/cd/display（1）

cd1_display

### magic:api/mp/change（4）

dmp_check、mp_change_loop、mp_minus、mp_plus

### magic:effection/1/a（1）

magic1a_main

### magic:give/1（3）

magic1a、magic1b、magic1c

## destructible

### destructible:light（3）

light_break、light_check、light_init

### destructible:light/light1（7）

light1_break、light1_break_effect、light1_check_projectile、light1_clear、light1_fall、light1_fill、light1_init

### destructible:light/light2（7）

light2_break、light2_break_effect、light2_check_projectile、light2_clear、light2_fall、light2_fill、light2_init

### destructible:light/light3（9）

light3_break、light3_break_effect、light3_check_projectile、light3_clear、light3_fall、light3_fill、light3_fill_top、light3_init、light3_top

### destructible:main（3）

destructible_init、destructible_tick、scoreboard_init

### destructible:public（2）

check_projectile、clear_area

## props_rain

### props_rain:（3）

break_test、props_tick、reset

### props_rain:effection/compass（7）

compass、compass_change、compass_end、mainhand_track、modify、offhand_track、tracking

### props_rain:effection/killer_tracker（4）

end、killer_check、killer_locate、killer_tracker

### props_rain:effection/parry（7）

parry、parry_bonus、parry_break、parry_fail、parry_knockoff、parry_success、parry_tick

### props_rain:give/common/purple（3）

compass、killer_tracker、parry

### props_rain:regive/common（6）

compass_mainhand、compass_offhand、killer_tracker_mainhand、killer_tracker_offhand、parry_mainhand、parry_offhand

### props_rain:scoreboard（1）

scoreboard_init

## clues

### clues:（2）

clue_reset、score_init

### clues:advance（1）

sharp

### clues:api（1）

autopsy_report

### clues:api/blood/splash（4）

blood_splash_assign、splash5、splash6、splash7

### clues:api/bloody_body（3）

bloodstain、bloody_body_progress、bloodylvl_plus

### clues:api/broken_item（4）

broken_replace、broken_replace_offhand、broken_summon、broken_test

### clues:api/broken_item/multiple_lines（1）

broken_summon

### clues:api/common（4）

common_get、common_summon、extra_get、lore_append

### clues:blood/drop（4）

blood_dropping、blood_inwater、blood_onground、blood_summon

### clues:show_clue（3）

custom_name_append、show_clue、show_clue_macro

## appearance

### appearance:（1）

reset

### appearance:appearance_frame（5）

appearance_detect、appearance_give、appearance_remove、appearance_wear、appearcnce_give

### appearance:appearance_frame/appearance_data（2）

hat_assign、private_assign

### appearance:appearance_frame/appearance_reset（4）

cursor、head、mainhand、offhand

### appearance:cat_ear（4）

cat_ear_assign、gold_cat_ear、purple_cat_ear、white_cat_ear

### appearance:hat（2）

hat_assign、televison_hat

### appearance:private（7）

chenlin_hat、jingua_hat、lyza_hat、mu_cat_ear、private_assign、sprake_hat、tiroaw_hat

### appearance:scoreboard（1）

scoreboard_init

## wreckage

### wreckage:（5）

scoreboard_init、turn_to_wreckage、wreckage_reset、wreckage_sec、wreckage_tick

### wreckage:debug（3）

r_w、remove_wreckage、start

### wreckage:effect（3）

wreckage_add、wreckage_effect、wreckage_remove

### wreckage:object（2）

summon、transit

### wreckage:player（2）

control、transit

### wreckage:player/move（7）

backward、forward、get_motion、get_motion2、jump、left、right

## enchantment_skadi

### enchantment_skadi:（2）

sharp_attacker、sharp_victim

## 文件位置

- `datapacks/manosaba/data/*/function/`
