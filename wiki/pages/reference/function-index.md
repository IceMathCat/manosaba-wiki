# 函数索引

本页列出主数据包 `manosaba` 的全部函数，按命名空间和目录分组。合并音乐包 `skadi_nbs_combined.zip` 的 `skadi_nbs` 函数不在此列。

| 命名空间 | 函数数 |
|---|---|
| manosaba | 1050 |
| magic | 754 |
| props_skadi | 263 |
| props_tiroaw | 218 |
| minigames | 202 |
| props | 184 |
| tasks | 174 |
| props_myc | 139 |
| talent | 139 |
| plugins | 130 |
| api | 119 |
| damage | 106 |
| enchantment_skadi | 86 |
| props_songbing | 84 |
| props_mtiao | 81 |
| supplies | 50 |
| destructible | 48 |
| props_anan | 43 |
| general_props | 40 |
| lobby | 39 |
| clues | 38 |
| magic_book | 32 |
| props_rain | 31 |
| appearance | 26 |
| props_xlan | 25 |
| wreckage | 22 |
| food | 18 |
| enchantment_lamiris | 17 |
| enchantment_myc | 7 |
| props_wyy | 5 |
| 合计 | 4170 |

## manosaba

### manosaba:（3）

always_run_5t、player_regis、teamload

### manosaba:api/dead_reason（1）

total_reason_properties

### manosaba:api/dead_reason/common（4）

dead_reason_api、dead_reason_get、dead_reason_main、dead_reason_properties

### manosaba:api/dead_reason/murder（4）

murder_reason_api、murder_reason_get、murder_reason_main、murder_reason_properties

### manosaba:cue（4）

condition_test、cooldown_decrement、reset、score_init

### manosaba:cue/tips（10）

bloodstain、clue_item、corpse、firstdayguide、firstdaytask、food、magnify_text、regen_debuff、tribunal_tip、weapon

### manosaba:debug（18）

all_ready、book_reset、cam_place、cd_init、exsta、minigame_reload、playing_status、reload、rotate_test、see_magic、see_player、see_role、shenmi_summon、show_item、task_msg_sent、vote_skip、warden_clear、warden_summon

### manosaba:framework（3）

load_report、menumusic、reset_report

### manosaba:framework/bossbar（1）

bossbar_init

### manosaba:framework/corpse（9）

corpse_check、corpse_check_macro、corpse_discovered、corpse_discovered_again、corpse_discovered_operate、corpse_discovered_overdate、corpse_display、survey_progress、survey_start

### manosaba:framework/corpse/relic（6）

cast_relic_macro、corpse_edit_status、delayfunc_main、recast_relic_macro、relic_abs、relic_main

### manosaba:framework/corpse/relic/leave_range（3）

leave_clear、leave_test、select_cycle

### manosaba:framework/corpse/waypoint（3）

color_assign、flash_red、flash_white

### manosaba:framework/dead（8）

corpse_numget、corpse_rename、data_synchronize、dead_condition、dead_effect、scale_synchronize、synchronize_choose、synchronize_delay

### manosaba:framework/dead/chest（5）

drop、init、item_test、store_macro、transmit

### manosaba:framework/dead/chest/chest_monitor（3）

check_corpse_icon、report_corpse_icon、second

### manosaba:framework/dead/chest/interaction/corpse_check（3）

clear、detect、give

### manosaba:framework/dead/chest/interaction/report（2）

clear、detect

### manosaba:framework/dead/dead_broadcast（7）

change_uuidtscore、dead_broadcast、dead_message、dead_reason、dead_reason_append、dead_statuscast、murder_reason

### manosaba:framework/dead/dead_broadcast/name_get（4）

dead_name、dead_name_append、murder_name、murder_name_append

### manosaba:framework/large_storage_init（4）

core、magic、props、reset_report

### manosaba:framework/players（1）

killed_player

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

### manosaba:framework/players/identity（1）

identity_assign

### manosaba:framework/players/identity/blood_type（1）

assign

### manosaba:framework/players/inventory（8）

break_test、damage_0_check、inv_ask、inv_lobby、inv_main、inv_noplaying、inv_refresh、main_drops

### manosaba:framework/players/inventory/inv_clue（1）

inv_clue_macro

### manosaba:framework/players/inventory/inv_hotbar（21）

cast_inv、inv1、inv10、inv11、inv12、inv13、inv14、inv15、inv16、inv17、inv18、inv19、inv2、inv20、inv3、inv4、inv5、inv6、inv7、inv8、inv9

### manosaba:framework/players/inventory/inv_hotbar_function（1）

hotbar_function_switch

### manosaba:framework/players/inventory/inv_plugin（1）

inv_plugin_macro

### manosaba:framework/players/inventory/place_detect（2）

main、warn

### manosaba:framework/players/inventory/slot_limit（3）

item_kill、item_test、replace_hotbar

### manosaba:framework/players/inventory/slot_limit/item_drop（32）

item_drop10、item_drop11、item_drop12、item_drop13、item_drop14、item_drop15、item_drop16、item_drop17、item_drop18、item_drop19、item_drop20、item_drop21、item_drop22、item_drop23、item_drop24、item_drop25、item_drop26、item_drop27、item_drop28、item_drop29、item_drop30、item_drop31、item_drop32、item_drop33、item_drop34、item_drop35、item_drop4、item_drop5、item_drop6、item_drop7、item_drop8、item_drop9

### manosaba:framework/players/magic（8）

magic_a_give_macro、magic_a_regive、magic_b_give_macro、magic_b_regive、magic_c_give_macro、magic_c_regive、magic_props_give、magic_props_give_macro

### manosaba:framework/players/map（4）

map1f、map2f、map_display、mapb1f

### manosaba:framework/players/mp（2）

regeneration、regeneration_eff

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

### manosaba:framework/players/witchprog/ultra_check/test（2）

start、test

### manosaba:framework/players/witchprog/ultra_check/trans_killer（4）

trans_killer、trans_killer_data、trans_log、weapon_point

### manosaba:framework/reset（16）

data_reset、entity_reset、hp_init、hp_init_delay、player_clear_delay、player_pos、player_reset、player_reset_playing、player_scale_cast、player_start、ready_prop_delay、reset、scale_debug、scale_random、scale_random_1、schedule_reset

### manosaba:framework/survey（1）

magnify_used

### manosaba:framework/survey/magnify_ray（3）

check、ray_cast_test、survey

### manosaba:framework/tribunal（11）

nametag_invisible、nametag_visible、tribunal_bossbar_init、tribunal_end、tribunal_nomove、tribunal_reset、tribunal_shutdown、tribunal_start、tribunal_tele、tribunal_title、tribunal_warden_said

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

### manosaba:framework/tribunal/guilty（4）

guilty_ask_loop、guilty_loop、guilty_msg、guilty_start

### manosaba:framework/tribunal/logs（2）

tribunal_log、tribunal_log_append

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

### manosaba:game/exitprog（1）

exitprog_display_start

### manosaba:game/game_end（9）

game_end_1、game_end_2、game_end_3、game_end_4、game_end_detect、game_end_detect_force、game_end_detect_local、game_end_detect_mod、game_reset

### manosaba:game/inventory（2）

assign_eff、inventory_assign_loop

### manosaba:game/logs（5）

log_check、log_record、log_record_macro、log_report、msg_send

### manosaba:game/logs/role_log（1）

load_in_endchest

### manosaba:game/logs/role_log/head_cast（3）

cast_head、cast_head_macro、head_macro

### manosaba:game/logs/role_log/name_record（3）

name_macro、num_get、store

### manosaba:game/logs/role_log/report（4）

append、macro、report、start

### manosaba:game/logs/test（2）

cin、cout

### manosaba:game/mod/cele_1th/game（2）

game_start_display、mode1_start

### manosaba:game/mod/cele_1th/game/bgm（1）

bgm_random_loop

### manosaba:game/mod/cele_1th/game/debug（1）

pumpkin_spawn

### manosaba:game/mod/cele_1th/game/ending（1）

game_end_detect

### manosaba:game/mod/cele_1th/game/ending/endings（4）

draw_end、happy_end、killer_win、pumpkin_win

### manosaba:game/mod/cele_1th/game/frame/bossbar（4）

blasting_progress_visible、bossbar_reset、bossbar_visible、init

### manosaba:game/mod/cele_1th/game/frame/cauldron（3）

assign、init、summon

### manosaba:game/mod/cele_1th/game/frame/cauldron/escape_point（3）

activate、click_detect、detect

### manosaba:game/mod/cele_1th/game/frame/cauldron/exitprog（3）

down、up、update

### manosaba:game/mod/cele_1th/game/frame/cauldron/interaction（2）

add_exitprog、click_detect

### manosaba:game/mod/cele_1th/game/frame/corpse（1）

discover_limit_msg

### manosaba:game/mod/cele_1th/game/frame/dead（1）

dead_operation

### manosaba:game/mod/cele_1th/game/frame/firstday_task（3）

frist_task_finish、gather_detect、task_minus_over

### manosaba:game/mod/cele_1th/game/frame/firstday_task/warden_says（3）

part2-1、part2-2、part3

### manosaba:game/mod/cele_1th/game/frame/gateway（5）

blasting、escape_detect、gateway_powered、highlight、update

### manosaba:game/mod/cele_1th/game/frame/goal（5）

escape_trigger、killer_escape_failed、mode1_killed_player、role1n_kill、role4_kill

### manosaba:game/mod/cele_1th/game/frame/pumpkin（1）

pumpkin_loop_5t

### manosaba:game/mod/cele_1th/game/frame/pumpkin/atk（3）

jump_atk_tip、role1n_attack_detect、weapon_regive

### manosaba:game/mod/cele_1th/game/frame/pumpkin/cloth（3）

pumpkin_chestplate、pumpkin_head、pumpkin_head_powered

### manosaba:game/mod/cele_1th/game/frame/pumpkin/heart_beat（2）

heartbeat_eff、heartbeat_main

### manosaba:game/mod/cele_1th/game/frame/pumpkin/holdback（5）

escape_success、holdbacking、report、sector_detect、sector_detect_loop

### manosaba:game/mod/cele_1th/game/frame/pumpkin/init（1）

pumpkin_init

### manosaba:game/mod/cele_1th/game/frame/pumpkin/jump_limit（1）

pumpkin_jump_limit

### manosaba:game/mod/cele_1th/game/frame/pumpkin/listen（2）

detect、listen_eff

### manosaba:game/mod/cele_1th/game/frame/pumpkin/target（3）

blind、target_detect、unblind

### manosaba:game/mod/cele_1th/game/frame/pumpkin/tele（2）

pumpkin_spawn、pumpkin_warden

### manosaba:game/mod/cele_1th/game/loop（5）

mode1_loop_1sec、mode1_loop_1t、mode1_loop_5sec、mode1_loop_5t、mode1_loop_start

### manosaba:game/mod/cele_1th/game/score（2）

reset_total、score_init

### manosaba:game/mod/cele_1th/game/score/reset（4）

entity_reset、player_reset、schedule_reset、score_reset

### manosaba:game/mod/cele_1th/game/start（7）

matches1、matches19、matches4、matches7、matches8、matches9、tip_msg

### manosaba:game/mod/cele_1th/game/weapon_cost（2）

weaponcost_add、weaponcost_loop

### manosaba:game/mod/cele_1th/props/active/identity_crystal（1）

eff_main

### manosaba:game/mod/cele_1th/props/blue（6）

cauldron、charcoal、copper_model、iron_bar、sifei、solid_alcohol

### manosaba:game/mod/cele_1th/props/gold（4）

emerald、gold_bar、identity_crystal、wooden_warden

### manosaba:game/mod/cele_1th/props/green（3）

brush、bush、dry_grass

### manosaba:game/mod/cele_1th/props/purple（2）

coal、spyglass

### manosaba:game/mod/cele_1th/props/red（3）

euro_diamond、ice、secret_profile

### manosaba:game/mod/cele_1th/props/white（4）

book、branch、cloth、cotton

### manosaba:game/mod/cele_1th/role_assign（5）

assign_complete、pumpkin_operation、role_assign、role_msg1、role_msg2

### manosaba:game/mod/cele_1th/role_assign/killer（1）

killer_assign

### manosaba:game/mod/cele_1th/role_assign/pumpkin_ghost（4）

pumpkin_assign、pumpkin_check、pumpkin_fallback、pumpkin_retry

### manosaba:game/offline_reset（4）

judging_pass_agree、offline_judging_monitor、offline_restart、offline_test

### manosaba:game/offline_reset/calc（2）

calc_offlinegap、gamesec_same

### manosaba:game/offline_reset/reset（4）

judging、kick、long_gap、short_gap

### manosaba:game/offline_reset/reset/log（2）

kick_log、log_macro

### manosaba:game/offline_reset/restart/magic（2）

magic_loop_restart、restart_macro

### manosaba:game/operation（1）

num_assign

### manosaba:game/operation/magic（5）

access_msg、magic_assign、sort_random、sort_random_macro、temp_magic_assign

### manosaba:game/start_display（7）

matches1、matches18、matches19、matches4、matches7、matches8、matches9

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

### manosaba:interaction/corpse/discover（3）

detect、replace、start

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

### manosaba:interactive_props/effection（11）

disable_speech、enable_interrupt、enable_speech、map_change、skip_act、skip_cancel、skip_check、skip_condition、skip_condition_calc、skip_reset、skip_vote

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

### manosaba:map/1（1）

map_init

### manosaba:map/2（1）

map_init

### manosaba:map/clear（1）

map_area_clear

### manosaba:random_event/score（1）

scoreboard_init

### manosaba:scoreboard（3）

datakeeper_spawn、scoreboard_init、scoreboard_rmv

### manosaba:scoreboard/decrements（19）

debate、derivate、detitle、discover、discuss、dstitle、execute、executing、infer、jetitle、jstitle、judge、judge2、organize、refute、retitle、rstitle、tribunal、vote

### manosaba:server/display（1）

text_entity

### manosaba:server/lobby（1）

lobby_loop_start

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

### manosaba:weapon/main/assign（4）

assign_macro、assign_macro_iteration、assign_main、assign_weapon_id

### manosaba:weapon/main/summon（1）

weapon_all

### manosaba:weapon/main/summon/baseball_bat（10）

baseball_bat1、baseball_bat2、baseball_bat3、baseball_bat4、baseball_bat5、baseball_bat6、baseball_bat7、baseball_bat8、baseball_bat_all、baseball_bat_random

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

### manosaba:weapon/main/summon/copper_dagger（6）

copper_dagger1、copper_dagger2、copper_dagger3、copper_dagger4、copper_dagger_all、copper_dagger_random

### manosaba:weapon/main/summon/crossbow（2）

crossbow1、crossbow_all

### manosaba:weapon/main/summon/cue（10）

cue1、cue2、cue3、cue4、cue5、cue6、cue7、cue8、cue_all、cue_random

### manosaba:weapon/main/summon/dagger（9）

dagger1、dagger2、dagger3、dagger4、dagger5、dagger6、dagger7、dagger_all、dagger_random

### manosaba:weapon/main/summon/electric_guitar（7）

electric_guitar1、electric_guitar2、electric_guitar3、electric_guitar4、electric_guitar5、electric_guitar_all、electric_guitar_random

### manosaba:weapon/main/summon/eternal_night（4）

eternal_night1、eternal_night2、eternal_night_all、eternal_night_random

### manosaba:weapon/main/summon/fire_spear（3）

fire_spear1、fire_spear_all、fire_spear_random

### manosaba:weapon/main/summon/fireaxe（13）

fireaxe1、fireaxe10、fireaxe11、fireaxe2、fireaxe3、fireaxe4、fireaxe5、fireaxe6、fireaxe7、fireaxe8、fireaxe9、fireaxe_all、fireaxe_random

### manosaba:weapon/main/summon/foil（6）

foil1、foil2、foil3、foil4、foil_all、foil_random

### manosaba:weapon/main/summon/katana（4）

katana1、katana2、katana_all、katana_random

### manosaba:weapon/main/summon/kikai_no_tsubasa（5）

kikai_no_tsubasa1、kikai_no_tsubasa2、kikai_no_tsubasa3、kikai_no_tsubasa_all、kikai_no_tsubasa_random

### manosaba:weapon/main/summon/kitchen_knife（9）

kitchen_knife1、kitchen_knife2、kitchen_knife3、kitchen_knife4、kitchen_knife5、kitchen_knife6、kitchen_knife7、kitchen_knife_all、kitchen_knife_random

### manosaba:weapon/main/summon/knuckles（5）

knuckles1、knuckles2、knuckles3、knuckles_all、knuckles_random

### manosaba:weapon/main/summon/lance（6）

lance1、lance2、lance3、lance4、lance_all、lance_random

### manosaba:weapon/main/summon/nnk_rifle（6）

nnk_rifle1、nnk_rifle2、nnk_rifle3、nnk_rifle4、nnk_rifle_all、nnk_rifle_random

### manosaba:weapon/main/summon/rapier（5）

rapier1、rapier2、rapier3、rapier_all、rapier_random

### manosaba:weapon/main/summon/revolver（9）

revolver1、revolver2、revolver3、revolver4、revolver5、revolver6、revolver7、revolver_all、revolver_random

### manosaba:weapon/main/summon/shadow_daggers（4）

shadow_daggers1、shadow_daggers2、shadow_daggers_all、shadow_daggers_random

### manosaba:weapon/main/summon/shortspear（11）

shortspear1、shortspear2、shortspear3、shortspear4、shortspear5、shortspear6、shortspear7、shortspear8、shortspear9、shortspear_all、shortspear_random

### manosaba:weapon/main/summon/shovel（9）

shovel1、shovel2、shovel3、shovel4、shovel5、shovel6、shovel7、shovel_all、shovel_random

### manosaba:weapon/main/summon/starless_night（5）

starless_night1、starless_night2、starless_night3、starless_night_all、starless_night_random

### manosaba:weapon/main/summon/stone（7）

stone1、stone2、stone3、stone4、stone5、stone_all、stone_random

### manosaba:weapon/main/summon/testify（3）

testify1、testify_all、testify_random

### manosaba:weapon/main/summon/trainsword（11）

trainsword1、trainsword2、trainsword3、trainsword4、trainsword5、trainsword6、trainsword7、trainsword8、trainsword9、trainsword_all、trainsword_random

### manosaba:weapon/main/use_limit（3）

attack_test、drop_item_summon、weapon_drop

## magic

### magic:（5）

magic_properties、magic_reset、player_reset、score_init、tribunal_operation

### magic:api/ask/magic_a（5）

cd_running、info_cast、magic_a、magic_cost、mp_insufficient

### magic:api/ask/magic_b（5）

cd_running、info_cast、magic_b、magic_cost、mp_insufficient

### magic:api/ask/magic_c（5）

cd_running、info_cast、magic_c、magic_cost、mp_insufficient

### magic:api/ask/magic_unlock（5）

info_cast、magic_unlock、unlock_check、unlock_success、witchprog_insufficient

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

### magic:api/cd/display（3）

cd1_display、cd2_display、cd3_display

### magic:api/chant（5）

chant_failed、chant_failed_macro、chant_failed_macro2、magic_chant_api、magic_chant_loop

### magic:api/chant/anim（3）

anim_eff、chanting_anim、chanting_anim_loop

### magic:api/chant/trigger（2）

magic_trigger、magic_trigger_macro

### magic:api/dead_reason（2）

dead_reason_propereties、murder_reason_propereties

### magic:api/mp/change（4）

dmp_check、mp_change_loop、mp_minus、mp_plus

### magic:api/mp/return（3）

mp_return_api、return_back、return_macro

### magic:api/pointer（3）

magica_pointer_assign、magicb_pointer_assign、magicc_pointer_assign

### magic:api/pointer/1（2）

magica_pointer、magicc_pointer

### magic:api/pointer/10（3）

magicb_pointer、magicc_pointer、magicc_pointer_subtitle

### magic:api/pointer/10000（1）

magicb_pointer

### magic:api/pointer/10001（1）

magicb_pointer

### magic:api/pointer/11（2）

a_select_ptc、magica_pointer

### magic:api/pointer/12（3）

magica_pointer、magicc_pointer、magicc_title

### magic:api/pointer/13（3）

magica_pointer、magicb_pointer、magicc_pointer

### magic:api/pointer/15（1）

magica_pointer

### magic:api/pointer/15/a（2）

c0_pointer、c1_pointer

### magic:api/pointer/2（1）

magicc_pointer

### magic:api/pointer/6（3）

magica_pointer、magicb_pointer、magicc_pointer

### magic:api/pointer/7（4）

m7_polarity_display、magica_pointer、magicb_pointer、magicc_pointer

### magic:api/pointer/7/sneaking（2）

magica_sneaking、magicc_sneaking

### magic:api/pointer/8（3）

magicb_pointer、magicc_pointer、pointer_particle

### magic:api/pointer/9（3）

magica_pointer、magicc_pointer、show_kindness

### magic:api/use_magic（1）

use_magic_trigger

### magic:api/warn_area（1）

radius_warn_api

### magic:effection/1/a（6）

count_insufficient、flower_crush、flower_eff_loop、flower_summon、magic_a_eff、magic_a_main

### magic:effection/1/a/stack（1）

stack_main

### magic:effection/1/b（7）

magic_b_clear、magic_b_dmg、magic_b_eff、magic_b_loop、magic_b_main、magic_b_onground、magic_b_spawn

### magic:effection/1/c（5）

magic_c_calc、magic_c_calc2、magic_c_eff、magic_c_main、magic_c_return

### magic:effection/1/loop（3）

magic_loop_start、passive_loop_1sec、passive_loop_5tick

### magic:effection/1/passive（5）

coldvalue、freeze_loop、freeze_off、freeze_start、stun_macro

### magic:effection/1/passive/coldvalue_effects（5）

coldvalue_effect_assign、cve_clear、cve_mild、cve_moderate、cve_severe

### magic:effection/10/a（5）

magic_a_chantover、magic_a_main、message、particle、store

### magic:effection/10/b（9）

absorb_start、effect、effect_tick、kill、locate、magic_b_chantover、magic_b_main、return_mp、tellraw

### magic:effection/10/c（3）

magic_c_main、remain_detect、return_mp

### magic:effection/10/c/bullet（5）

attack、remove、summon、tick、tp

### magic:effection/10/c/bullet/effect（2）

heal、judge

### magic:effection/10/c/bullet/effect/type/1（1）

apply

### magic:effection/10/c/bullet/effect/type/2（2）

apply、clear

### magic:effection/10/c/bullet/effect/type/3（1）

apply

### magic:effection/10/c/bullet/effect/type/4（3）

apply、detect、tick

### magic:effection/10/c/change_type（4）

finish、macro、return_mp、start

### magic:effection/10/loop（2）

init、magic_loop_start

### magic:effection/10/passive（6）

add、blood_ball_summon、detect、end、init、update

### magic:effection/10/passive/regeneration（4）

be_attack、detect、effect、random_remove

### magic:effection/10000/a（3）

hit_eff、magic_a_chantover、magic_a_main

### magic:effection/10000/b（2）

flash_main、magic_b_main

### magic:effection/10000/c（1）

magic_c_main

### magic:effection/10000/loop（1）

magic_loop_start

### magic:effection/10001/a（5）

listen_loop、magic_a_chantover、magic_a_main、move_monitor、title

### magic:effection/10001/b（2）

flash_main、magic_b_main

### magic:effection/10001/c（4）

anchor_place、magic_c_chantover、magic_c_main、teleport_failed

### magic:effection/10001/loop（2）

magic_loop_start、passive_loop_5sec

### magic:effection/11/a（9）

a_select_assign、check_corpse、check_player、corpse_name_cast、corpse_name_cast_txt、dead_reason、magic_a_chantover、magic_a_main、select_failed

### magic:effection/11/b（6）

m11_clue_ptc、magic_b_chantover、magic_b_main、searching_end、searching_loop、searching_ptc

### magic:effection/11/b/record（5）

attack_record、clue_get、magic_record、step_track_eff、step_track_start

### magic:effection/11/b/record/tx（3）

attack_info、magic_info、step_info

### magic:effection/11/c（4）

failed_tribunal、failed_voting、magic_c_main、tribunal_end_insert

### magic:effection/11/c/list（6）

choose_cast、choose_cast_loop、choose_cast_macro、choose_loop、choose_overtime、select_list

### magic:effection/11/loop（4）

m11_clue_live、magic_loop_start、passive_loop_1sec、passive_loop_5sec

### magic:effection/11/passive（4）

clue_detect、detect_notice、injury_calc、rc_insert

### magic:effection/12/a（7）

append、detect、fail、magic_a_chantover、magic_a_main、remove、return_mp

### magic:effection/12/b（4）

deliver_start、magic_b_main、tellraw、tellraw_uuid_get

### magic:effection/12/c（7）

anim、explore、fail、launch_macro、magic_c_main、test、tick

### magic:effection/12/c/launch_anim（3）

launch_start、summon_missle、tick

### magic:effection/12/loop（1）

magic_loop_start

### magic:effection/12/passive（4）

check_time、deliver、item_init、second

### magic:effection/12/passive/death_message（3）

delay_deliver、instant_deliver、start

### magic:effection/13/a（7）

bowsus_loop、bowsus_over、displacement_ptc、magic_a_main、onground_over、onground_ptc、onground_test

### magic:effection/13/b（4）

b_over、b_start、b_switch、magic_b_main

### magic:effection/13/b/eff/1（9）

arrow_crush、arrow_inground_test、damage_cast、enhanced_eff、loop、loop_eff、main、ptc、spread_macro

### magic:effection/13/b/eff/2（9）

alive_timer、angle_test、arrow_eff、blind_eff、block_test、block_test_multi、enhanced_eff、main、rotation_recover

### magic:effection/13/b/eff/3（3）

alive_timer、arrow_eff、main

### magic:effection/13/b/eff/4（3）

damage_cast、enhanced_cast、main

### magic:effection/13/b/fail（2）

mp_insufficient、unbowing

### magic:effection/13/b/title（4）

1_ice_rain、2_flash、3_speed、4_boom

### magic:effection/13/c（5）

enchant_cast、levi_over、levi_sus_eff、magic_c_main、onground_test

### magic:effection/13/loop（2）

magic_loop_start、passive_loop_1sec

### magic:effection/13/passive（2）

arrowc_add、arrowcd_timer

### magic:effection/14/a（4）

explode_dmg、magic_a_main、trident_explode、trident_flying

### magic:effection/14/b（6）

eff、fail_no_pool、magic_b_chantover、magic_b_main、other_eff、self_eff

### magic:effection/14/c（7）

c_loop、c_over、c_result、magic_c_main、running、running_pool_summon、stun_other

### magic:effection/14/c/result_eff（4）

result_lvl1、result_lvl2、result_lvl3、result_lvl4

### magic:effection/14/loop（2）

magic_loop_start、passive_loop_10t

### magic:effection/14/passive（3）

other_eff、pool_effect、pool_summon

### magic:effection/15/a（10）

attachment_cast、bypass_clear、c0_eff、c1_eff、draw_eff、draw_loop、draw_over、magic_a_main、magic_a_sneaking、projectile_bypass

### magic:effection/15/a/bullet（4）

bullet_flying、bullet_inground、bullet_motion_act、flying_ptc

### magic:effection/15/a/bullet/summon（2）

bullet_motion_edit、bullet_summon

### magic:effection/15/b（2）

magic_b_chantover、magic_b_main

### magic:effection/15/b/active_effs（2）

nega_act、posi_act

### magic:effection/15/c（6）

hit_eff、magic_c_chantover、magic_c_main、ray_eff、ray_loop、ray_main

### magic:effection/15/c/ptc（1）

triangle_ptc

### magic:effection/15/loop（2）

magic_loop_start、passive_loop_1sec

### magic:effection/15/passive（4）

attachment_clear、attachment_timer、pn_true_dmg、ptc_visible

### magic:effection/15/passive/attachment（4）

cd_timer、clear_att、nega_att、posi_att

### magic:effection/15/passive/reaction（4）

nn_eff、np_eff、pn_eff、pp_eff

### magic:effection/15/passive/switch（1）

status_switch_check

### magic:effection/2/a（9）

craft_mistake、craft_mistake_schedule、magic_a_chantover、magic_a_enter、magic_a_leave、magic_a_leave_force、magic_a_main、photocraft_destroy、photocraft_noexist

### magic:effection/2/a/tele（2）

tele_enter、tele_leave

### magic:effection/2/b（4）

magic_b_chantover、magic_b_failed、magic_b_main、magic_b_title_back

### magic:effection/2/b/photocraft（8）

magic2b_corpse_cast、magic2b_corpse_summon、magic2b_mannequin、magic2b_numget、magic2b_photocraft、magic2b_player_cast、magic2b_rename、scale_synchronize

### magic:effection/2/c（7）

magic_c_backhp、magic_c_chantover、magic_c_dmg、magic_c_lookback、magic_c_main、no_object、object_dead

### magic:effection/2/c/warn（2）

magic2c_warn、warn_text

### magic:effection/2/loop（4）

in_photocraft、magic_loop_start、passive_loop_1sec、passive_loop_2sec

### magic:effection/2/loop/ptc（2）

other_player_ptc、self_ptc

### magic:effection/3/a（2）

magic_a_main、magic_a_speed_end

### magic:effection/3/b（2）

magic_b_chantover、magic_b_main

### magic:effection/3/c（11）

magic_c_chant_warn_loop、magic_c_chant_warn_loop_tick、magic_c_chantover、magic_c_clock_loop、magic_c_clock_loop_att、magic_c_clock_loop_att_reset、magic_c_clock_loop_particle、magic_c_clock_loop_tick、magic_c_clock_loop_tp_loop、magic_c_loop_tick_before、magic_c_main

### magic:effection/3/loop（1）

magic_loop_start

### magic:effection/3/passive（10）

magic3_ancher_loop、magic3_ancher_loop_tick、magic3_dodge、magic3_dodge_damage_taken、magic3_dodge_damage_taken_end、magic3_dodge_dmg、magic3_dodge_dmg_before、magic3_dodge_end、magic3_dodge_loop、magic3_dodge_loop_tick

### magic:effection/4/a（4）

magic_a_chantover、magic_a_main、trans_failed、trans_failed_multi

### magic:effection/4/a/color（6）

blue_trans、gold_trans、green_trans、purple_trans、red_trans、white_trans

### magic:effection/4/b（13）

alive_keep、broom_crush、broom_crush_ptc、broom_flying、broom_loop、broom_over、broom_ptc、crush_test、effect_other、effect_other_macro、effect_other_macro2、magic_b_broom、magic_b_main

### magic:effection/4/c（2）

magic_c_chantover、magic_c_main

### magic:effection/4/c/i（7）

bullet_crush、bullet_rotation、bullet_shot_loop、bullet_summon、loop_operation、stage1_loop、stage1_main

### magic:effection/4/c/ii（7）

bullet_crush、bullet_rotation、bullet_shot_loop、bullet_summon、loop_operation、stage2_loop、stage2_main

### magic:effection/4/c/iii（12）

marker_step、marker_step_over、marker_summon、ray_over、ray_ptc、ray_ptc_macro、ray_spawn_ptc、ray_sus_ptc、stage3_main、stage3_spawn_loop、stage3_sus_loop、stage3_sus_start

### magic:effection/4/c/iii/dmg（4）

spawn_dmg、spawn_dmg_macro、spawning_dmg、sus_dmg

### magic:effection/4/c/iv（12）

marker_step、marker_step_over、marker_summon、ray_over、ray_ptc、ray_ptc_macro、ray_spawn_ptc、ray_sus_ptc、stage4_main、stage4_spawn_loop、stage4_sus_loop、stage4_sus_start

### magic:effection/4/c/iv/dmg（4）

spawn_dmg、spawn_dmg_macro、spawning_dmg、sus_dmg

### magic:effection/4/loop（2）

magic_loop_start、passive_loop_1sec

### magic:effection/4/passive（7）

steal_cd_done、steal_cd_insufficient、steal_check、steal_failed_repo、steal_success_check、steal_success_check_macro、steal_success_repo

### magic:effection/4/passive/steal（4）

steal_main、stolen_check、stolen_eff、stolen_offhand

### magic:effection/5/a（5）

magic_a_end、magic_a_main、magic_a_second、magic_a_tick、on_ground

### magic:effection/5/b（3）

debug、magic_b_chantover、magic_b_main

### magic:effection/5/b/gather_effect（3）

core、gather_anim、gather_weapon

### magic:effection/5/b/shoot（5）

apply_effect、init、init_core、land、tick

### magic:effection/5/c（3）

create、magic_c_chantover、magic_c_main

### magic:effection/5/c/in_domain（5）

detect、domain_end、leave、main、tick

### magic:effection/5/c/test（1）

main

### magic:effection/5/loop（1）

magic_loop_start

### magic:effection/5/passive（1）

fall_distance

### magic:effection/5/passive/chaos（4）

apply、random_moving、remove、tick

### magic:effection/6/a（4）

connect_ask、connect_check、magic_a_main、magic_a_return

### magic:effection/6/a/ask（3）

connect_accept、connect_assign、connect_deny

### magic:effection/6/b（7）

cantabile_repo、cantabile_repo1、connect_mp_regen、magic_b_chantover、magic_b_main、portamento_repo、portamento_repo1

### magic:effection/6/b/arias（8）

bravura、bravura_plus、cantabile、cantabile_plus、parlante、parlante_plus、portamento、portamento_plus

### magic:effection/6/c（4）

eff_macro、magic_c_chantover、magic_c_main、magic_c_return

### magic:effection/6/loop（2）

magic_loop_start、passive_loop_1sec

### magic:effection/6/passive（2）

m6_disconnect、m6_mp_share

### magic:effection/7/a（2）

anchor_assign、magic_a_main

### magic:effection/7/a/sneaking（3）

anchor_recycle、anchor_recycle_player、sneaking_eff

### magic:effection/7/b（4）

bullet_loop、fire_ptc、magic_b_main、magic_b_main_sneaking

### magic:effection/7/b/witchprog（2）

anchor_summon、anchor_summon_sneaking

### magic:effection/7/c（13）

anchor_eff、magic_c_main、main0_select、main_cancel、main_stage0、main_stage1、player_eff、player_eff_delay、player_eff_delay1、player_eff_delay2、select_failed、self_eff、temp_active_ptc

### magic:effection/7/loop（2）

magic_loop_start、passive_loop_2sec

### magic:effection/7/passive（5）

attack_shock、polarity_switch、polarity_switch_passive、switch_n、switch_p

### magic:effection/7/passive/electromagnetic_anchor（4）

nega_init、negative_summon、posi_init、positive_summon

### magic:effection/7/passive/magnetic（13）

anchor_active、anchor_active_crush、anchor_active_crush_test、anchor_active_loop、anchor_eff、magnetic_main、motion_minus、motion_plus、motion_scale、orin_active、player_eff、player_eff_macro、pos_get

### magic:effection/8/a（3）

magic_a_chantover、magic_a_main、player_effect

### magic:effection/8/b（5）

magic_b_main、nightmare_entity_killed、nightmare_entity_target、nightmare_entity_tick、nightmare_summon

### magic:effection/8/c（8）

heartbeat_1、heartbeat_1.5、heartbeat_1.5_2、magic_c_chantover、magic_c_main、nightmare_realm_return、nightmare_realm_return_macro、wreckage_shadow_stun

### magic:effection/8/loop（6）

magic_loop_start、nightmare_entity_1t、nightmare_realm_1t、nightmare_realm_20t、nightmare_realm_40t、temp_witch_prog_200t

### magic:effection/8/passive（1）

m8_attribute_macro

### magic:effection/9/a（5）

magic_a_chantover、magic_a_main、player_effect、regeneration_macro、witchprog_glimpse

### magic:effection/9/b（6）

heal、magic_b_chantover、magic_b_main、magic_circle_judge、magic_circle_pulse、regeneration_macro

### magic:effection/9/c（2）

magic_c_main、magic_circle_vicious

### magic:effection/9/loop（4）

kindness_600t、magic_circle_1t、magic_circle_40t、magic_loop_start

### magic:effection/template/a（1）

magic_a_main

### magic:effection/template/b（1）

magic_b_main

### magic:effection/template/c（1）

magic_c_main

### magic:effection/template/loop（1）

magic_loop_start

### magic:give/1（3）

magic_a、magic_b、magic_c

### magic:give/10（3）

magic_a、magic_b、magic_c

### magic:give/10000（3）

magic_a、magic_b、magic_c

### magic:give/10001（3）

magic_a、magic_b、magic_c

### magic:give/11（3）

magic_a、magic_b、magic_c

### magic:give/12（3）

magic_a、magic_b、magic_c

### magic:give/13（3）

magic_a、magic_b、magic_c

### magic:give/13/arrow（2）

arrow_cast、arrowc_get

### magic:give/13/bow（3）

bow_cast、bow_give、sustime_get

### magic:give/14（3）

magic_a、magic_b、magic_c

### magic:give/15（3）

magic_a、magic_b、magic_c

### magic:give/16（3）

magic_a、magic_b、magic_c

### magic:give/2（3）

magic_a、magic_b、magic_c

### magic:give/3（3）

magic_a、magic_b、magic_c

### magic:give/4（3）

magic_a、magic_b、magic_c

### magic:give/5（3）

magic_a、magic_b、magic_c

### magic:give/6（3）

magic_a、magic_b、magic_c

### magic:give/7（3）

magic_a、magic_b、magic_c

### magic:give/8（4）

magic_a、magic_b、magic_c、shadow_wreckage

### magic:give/9（3）

magic_a、magic_b、magic_c

### magic:give/unlock（1）

magic_unlock_prop

### magic:magic_loop_start（3）

magic_loop_total、magic_loop_total_loop、magic_loop_total_macro

## props_skadi

### props_skadi:（3）

break_test、props_reset、props_tick

### props_skadi:break_give（1）

destructive_ai_break

### props_skadi:effection/common/angle_grinder（6）

angle_grinder_hold、angle_grinder_used、mainhand、offhand、probability_calculate、probability_calculate_iteration

### props_skadi:effection/common/candle（1）

candle_used

### props_skadi:effection/common/contagious_crystal（3）

contagious_crystal_used、mainhand、offhand

### props_skadi:effection/common/creative_ai（6）

creative_ai_destroy、creative_ai_evil、creative_ai_kill、creative_ai_regular、creative_ai_used、creative_ai_warn

### props_skadi:effection/common/crossbow（2）

crossbow_use、crossbow_victim

### props_skadi:effection/common/duplicator（3）

duplicator_used、mainhand、offhand

### props_skadi:effection/common/dynamic_auxiliary_device（2）

dynamic_auxiliary_device_tick、dynamic_auxiliary_device_used

### props_skadi:effection/common/empty_matchbox（1）

empty_matchbox_used

### props_skadi:effection/common/ethanol（4）

ethanol_cloud_replace、ethanol_cloud_tick、ethanol_loop_1t、ethanol_used

### props_skadi:effection/common/extended_handle（3）

extended_handle_used、mainhand、offhand

### props_skadi:effection/common/gasoline（3）

gasoline_used、mainhand、offhand

### props_skadi:effection/common/grindstone（6）

grindstone_hold、grindstone_used、mainhand、offhand、probability_calculate、probability_calculate_iteration

### props_skadi:effection/common/infinite_book（6）

infinite_book_regular、infinite_book_special、infinite_book_special_20t、infinite_book_special_tick、infinite_book_used、infinite_book_used_2t

### props_skadi:effection/common/infinite_book/overwhelm（51）

1、10、11、12、13、14、15、16、17、18、19、2、20、21、22、23、24、25、26、27、28、29、3、30、31、32、33、34、35、36、37、38、39、4、40、41、42、43、44、45、46、47、48、49、5、50、6、7、8、9、formula_macro

### props_skadi:effection/common/match（3）

match_marker_loop_1t、match_marker_tick、match_used

### props_skadi:effection/common/matchbox（1）

matchbox_used

### props_skadi:effection/common/mirror_shard（3）

mirror_shard_additional_sharp、mirror_shard_damage_check、mirror_shard_used

### props_skadi:effection/common/painkiller（2）

painkiller_addiction_tick、painkiller_used

### props_skadi:effection/common/projector（3）

mainhand、offhand、projector_used

### props_skadi:effection/common/rapier（7）

rapier_block_success、rapier_block_tick、rapier_hold_charge、rapier_hold_shift、rapier_hold_tick、rapier_lunge_hit、rapier_used

### props_skadi:effection/common/sandpaper（6）

mainhand、offhand、probability_calculate、probability_calculate_iteration、sandpaper_hold、sandpaper_used

### props_skadi:effection/common/shadow_dye（3）

mainhand、offhand、shadow_dye_used

### props_skadi:effection/common/simple_explosive（3）

simple_explosive_loop_1t、simple_explosive_tick、simple_explosive_used

### props_skadi:effection/common/simple_molotov（3）

simple_molotov_cloud_replace、simple_molotov_loop_1t、simple_molotov_used

### props_skadi:effection/common/wind_charge（3）

mainhand、offhand、wind_charge_used

### props_skadi:effection/unique/incorporeity（3）

incorporeity_damage、incorporeity_tick、incorporeity_used

### props_skadi:effection/unique/nnk_rifle（11）

nnk_fire、nnk_fire_deplete、nnk_rifie_fire_macro、nnk_rifle_bullet_damage、nnk_rifle_bullet_damage_macro、nnk_rifle_bullet_flying、nnk_rifle_bullet_recursion、nnk_rifle_headshot、nnk_rifle_hitbox_check、nnk_rifle_hold_tick、nnk_rifle_used

### props_skadi:effection/unique/pharmacy_encyclopedia（3）

mainhand、offhand、pharmacy_encyclopedia_used

### props_skadi:give/common/blue（14）

copper_dagger、crossbow、empty_matchbox、kitchen_knife、knuckles、match、matchbox、painkiller、prussian_blue、red_phosphorus、sandpaper、shovel、simple_molotov、torch

### props_skadi:give/common/gold（11）

angle_grinder、black_shard、dagger、dynamic_auxiliary_device、eternal_night、fire_spear、gasoline、lance、shadow_dye、steel、wind_charge

### props_skadi:give/common/green（5）

baseball_bat、burning_candle、candle、ethanol、flint

### props_skadi:give/common/purple（14）

burn_stick、creative_ai、crude_potassium_cyanide、electric_guitar、extended_handle、foil、grindstone、infinite_book、mirror_shard、projector、shadow_daggers、simple_explosive、simple_short_spear、sus_prussian_blue

### props_skadi:give/common/red（8）

contagious_crystal、dark_art、destructive_ai、duplicator、kikai_no_tsubasa、rapier、starless_night、testify

### props_skadi:give/common/white/trash（20）

black_pearl、book、bottle、broken_gauge、broken_plate、burnt_paper、chainmail_armor、chessboard、cloth、comic、diamond、expired_glue、failed_sculpture、grass、new_syringe、photo、ruler、strange_paper、toothpaste、tore_paper

### props_skadi:give/unique/egg（1）

egg

### props_skadi:give/unique/incorporeity（1）

incorporeity

### props_skadi:give/unique/nnk_rifle（1）

nnk_rifle

### props_skadi:give/unique/pharmacy_encyclopedia（1）

pharmacy_encyclopedia

### props_skadi:regive/common/angle_grinder（5）

angle_grinder_mainhand、angle_grinder_offhand、regive_mainhand、regive_offhand、uncharged_angle_grinder

### props_skadi:regive/common/creative_ai（2）

mainhand、offhand

### props_skadi:regive/common/dark_art（2）

mainhand、offhand

### props_skadi:regive/common/destructive_ai（2）

mainhand、offhand

### props_skadi:regive/common/dynamic_auxiliary_device（2）

mainhand、offhand

### props_skadi:regive/common/grindstone（4）

grindstone_mainhand、grindstone_offhand、regive_mainhand、regive_offhand

### props_skadi:regive/common/rapier（4）

data_recover_mainhand、data_recover_offhand、mainhand、offhand

### props_skadi:regive/common/sandpaper（4）

regive_mainhand、regive_offhand、sandpaper_mainhand、sandpaper_offhand

### props_skadi:regive/unique/nnk_rifle（4）

data_recover_mainhand、data_recover_offhand、mainhand、offhand

### props_skadi:regive/unique/pharmacy_encyclopedia（2）

mainhand、offhand

### props_skadi:scoreboard（1）

scoreboard_init

## props_tiroaw

### props_tiroaw:（4）

break_test、init、props_tick、reset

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

### props_tiroaw:asks/common/defensive_matrix（4）

attribute、be_attack、search、using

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

damage、detect、detect_macro、stop、tp、weapon_damage

### props_tiroaw:effection/deny（1）

wooden_prison_warden

### props_tiroaw:effection/energy_crystal（2）

mainhand、offhand

### props_tiroaw:effection/general_effection（2）

dust_effect、fire_effect

### props_tiroaw:effection/lancet（4）

attack、interaction、search、use

### props_tiroaw:effection/lancet/type（5）

1、2、3、4、5

### props_tiroaw:effection/luminol（2）

effect、remove_detect

### props_tiroaw:effection/medical_props（4）

bandage、hyacinth、medical_kit、tourniquet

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

### props_tiroaw:give/common/blue（8）

burn_stick、cue、grilled_orange、lancet、luminol、orange、placeholder、simple_short_spear

### props_tiroaw:give/common/green（6）

antidote、bandage、energy_crystal、ink、sewing_kit、stone

### props_tiroaw:give/common/orange（2）

dagger、life_crtstal

### props_tiroaw:give/common/orange/standing（2）

scarecrow、standing

### props_tiroaw:give/common/purple（4）

hyacinth、medical_kit、repair_agent、tourniquet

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

### minigames:mini6/interaction_props/crossbow（12）

725_use、ak47_use、aug_use、m1014_use、m14_use、m4a1s_use、mk47_use、mp9_use、s12k_use、sawoff_use、uzi_use、vector_use

### minigames:mini6/interaction_props/give/crossbow/blue（2）

m1014、uzi

### minigames:mini6/interaction_props/give/crossbow/gold（4）

m14、mk47、scarh、vector

### minigames:mini6/interaction_props/give/crossbow/purple（7）

725、ak47、aug、m4a1、mp9、s12k、sawoff

### minigames:mini6/interaction_props/give/magazine（2）

ak、ar

### minigames:mini6/interaction_props/magazine（6）

12gauge_use、45_use、9x19_use、ak_use、ar_use、m62_use

### minigames:mini6/main（2）

eliminate、game_process

### minigames:mini6/main/game_end（3）

g5_end1、g5_end2、g5game_end

## props

### props:（5）

break_test、check_hand、props_reset、props_sec、props_tick

### props:asks/common（26）

activated_scroll、bleed_katana_ask、broom、check_move、conch、crystalball、damage_potion、deathbook、doll、enable_move、lantern_off、lantern_on、last_rope、main_broom、mirror、off_broom、pendant、rope、rope_sound、scroll、sculpture、sparklingwater、tarot、treatment_potion、unknown_potion、written_book

### props:asks/common/medicine（1）

burn_ointment_ask

### props:asks/unique（4）

13、simple_spear、xixi、xixixi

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

### props:effection/common/bleed_katana（2）

bleed_katana_modifier、bleed_katana_modifier_off

### props:effection/common/landmine（2）

landmine_boom、summon_landmine

### props:effection/common/notebook（5）

book_particle、booksaving、delete_book、give_motion、save_book

### props:effection/common/notebook/written_book（5）

book_giver、book_test、give_written_book、modify_book、random_book

### props:effection/common/potion（7）

potion1、potion2、potion3、potion4、potion4_tick、potion5、potion6

### props:effection/common/scroll（17）

activated_scroll_effect、break_scroll、check_color、check_note_color、game_color_check、game_player_check、give_activated_scroll、give_motion、round_init、round_start、round_win、scroll_escape、scroll_particle、scroll_use_check、show_notecolor、summon_portal、transport_scroll

### props:effection/common/tarot（2）

get_damage、tarot

### props:effection/common/tarot/tarot_effection（9）

tarot1、tarot2、tarot3、tarot4、tarot5、tarot6、tarot7、tarot8、tarot_effect

### props:effection/common/unknown_potion（1）

potion_random

### props:give/common/bleed_katana（1）

bleed_katana

### props:give/common/broom（1）

broom

### props:give/common/brush（1）

brush

### props:give/common/burn_ointment（1）

burn_ointment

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

### props:give/common/notebook（2）

book、written_book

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

### props:give/common/unknown_potion（1）

unknown_potion

### props:give/common/unknown_potion/potion/broken（1）

potion

### props:give/common/unknown_potion/potion/clear（6）

potion1、potion2、potion3、potion4、potion5、potion6

### props:give/unique/13（1）

13

### props:give/unique/crossbow（3）

arrow、arrow_13、crossbow

### props:give/unique/simple_spear（4）

broken_simple_spear、hairband、scabbard、simple_spear

### props:regive/common/broom（5）

broom、broom_fall_apart、give_broom、main_broom、off_broom

### props:regive/common/crystalball（2）

crystalball、regive_crystalball

### props:regive/common/deathbook（4）

book_kill、clear_deathbook、dead_stat_set、deathbook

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

### tasks:task_frame/exitprog（5）

add、exitprog_down、exitprog_up、set、update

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

### tasks:task_frame/weapon_point（1）

reward

## props_myc

### props_myc:（3）

break_test、props_reset、props_tick

### props_myc:asks/common（2）

38magnum、detector

### props_myc:asks/unique（2）

ceremonial、realgun

### props_myc:break_give（8）

branch_break、candlestand_break、carbonized_brick_break、chisel_break、fireaxe_break、flowerpot_break、syringe_use、train_sword_break

### props_myc:effection/common/38magnum（2）

mainhand、offhand

### props_myc:effection/common/cloth_bundle（4）

cloth_bundle_main、common_assign、spec_assign、worn_assign

### props_myc:effection/common/detector（6）

damage_effect_main、damage_effect_off、detector_check、report、report_empty、ringing

### props_myc:effection/common/electric_grenade（9）

grenade_act、grenade_boom、grenade_boom_cycle、grenade_minus、grenade_minus_warm、grenade_ready_boom、grenade_sound_minus、grenade_warm、grenade_warm_sound_minus

### props_myc:effection/common/eye_crystal（1）

eye_crystal

### props_myc:effection/common/hemostatic_cotton（4）

cotton_regive、hemostatic_failed、hemostatic_main、hemostatic_no_scar

### props_myc:effection/common/machine_splint（1）

splint_main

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

### props_myc:give/1th/gold（3）

gazhi、strider_jiao、trap_mine

### props_myc:give/common/blue（6）

adrenaline、carbonized_brick、medical_bundle、medicine_wart、syringe_lkn、syringe_lkq

### props_myc:give/common/gold（4）

detector、syringe_jjh、syringe_lkq、syringe_shrink

### props_myc:give/common/gold/38magnum（1）

38magnum

### props_myc:give/common/gold/electric_grenade（2）

electric_grenade、electric_grenade_warm

### props_myc:give/common/gold/nightmare_pendant（1）

nightmare_pendant

### props_myc:give/common/green（4）

apap、candlestand、chisel、hemostatic_cotton

### props_myc:give/common/green/cloth_bundle（1）

cloth_bundle

### props_myc:give/common/green/cloth_bundle/clothes/common（4）

common_boots、common_chestplate、common_helmet、common_leggings

### props_myc:give/common/green/cloth_bundle/clothes/spec/chest（4）

emma、hanna、hiro、sherry

### props_myc:give/common/green/cloth_bundle/clothes/worn（4）

worn_boots、worn_chestplate、worn_helmet、worn_leggings

### props_myc:give/common/purple（9）

adrenaline_pro、eye_crystal、fireaxe、machine_splint、syringe_jlz、syringe_lkn、syringe_lkq、ticl4、train_sword

### props_myc:give/common/red（1）

syringe_majo

### props_myc:give/common/white（2）

branch、flowerpot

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

### props_myc:special_sound（1）

player_be_attack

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

### talent:effection/13_ability_soul_bond（11）

bind_logic、death_check、do_bind、give、on_death、on_death_check、on_task、reset、reward_helper、show_list、tick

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

## plugins

### plugins:（4）

plugin_sec、plugin_tick、plugins_reset、scoreboard_init

### plugins:asks/arisa（1）

arisa_check_condition

### plugins:asks/kurobe（2）

kurobe_attacked、kurobe_give_hairband

### plugins:asks/maago（1）

maago_attack_check

### plugins:asks/meruru（2）

meruru_hurt_check、meruru_random

### plugins:asks/witch_killer（3）

witch_killer_add、witch_killer_effect、witch_killer_effect_copy

### plugins:dead_test（1）

plugin_dead_test

### plugins:effect/anan（6）

anan_add、anan_check、anan_effect、anan_end、anan_remove、anan_start

### plugins:effect/arisa（3）

arisa_add、arisa_fire、shoot_fire

### plugins:effect/ema（3）

ema_check_arround、ema_effect、ema_remove_witch

### plugins:effect/hanna（2）

hanna_give_effect、hanna_remove_effect

### plugins:effect/hiro（4）

_hiro_add_witch、_hiro_remove_witch、hiro_add、hiro_remove

### plugins:effect/koko（6）

koko_bossbar_init、koko_bossbar_invisible、koko_bossbar_value、koko_count、koko_effect、koko_init

### plugins:effect/kurobe（3）

kurobe_add、kurobe_protect、kurobe_remove

### plugins:effect/linkage/_ema_meruru（2）

_ema_meruru_check、_ema_meruru_effect

### plugins:effect/linkage/ema_sherii_hanna（2）

ema_sherii_hanna_add、ema_sherii_hanna_remove

### plugins:effect/linkage/ema_sherii_hanna_meruru（2）

ema_sherii_hanna_meruru_add、ema_sherii_hanna_meruru_remove

### plugins:effect/linkage/hanna_sherii（5）

hanna_sherii_check、hanna_sherii_effect、hanna_sherii_kill、hanna_sherii_marriage、hanna_sherii_remove

### plugins:effect/linkage/hiro_ema（2）

_hiro_ema_check、hiro_ema_effect

### plugins:effect/linkage/hiro_noa（1）

hiro_noa_effect

### plugins:effect/linkage/hiro_yuki（2）

hiro_yuki_add、hiro_yuki_remove

### plugins:effect/linkage/hiro_yuki_ema（1）

hiro_yuki_ema_effect

### plugins:effect/linkage/kurobe_warden（2）

kurobe_warden_add、kurobe_warden_remove

### plugins:effect/linkage/kurobes（3）

kurobes_check、kurobes_effect、kurobes_work

### plugins:effect/linkage/maago_meruru（5）

maago_meruru_check、maago_meruru_damage、maago_meruru_effect、maago_meruru_recover、maago_meruru_remove

### plugins:effect/linkage/miria_anan（2）

miria_anan_check、miria_anan_effect

### plugins:effect/linkage/noa_anan（5）

_noa_anan_effect、_noa_anan_magic、_noa_anan_magic_effect、_noa_anan_remove、na_direct

### plugins:effect/linkage/yuki_ema（2）

yuki_ema_check、yuki_ema_effect

### plugins:effect/linkage/yuki_meruru_warden（1）

yuki_meruru_warden_effect

### plugins:effect/maago（1）

maago_recover

### plugins:effect/meruru（2）

meruru_check、meruru_dwitchprog

### plugins:effect/miria（2）

miria_check、miria_effect

### plugins:effect/nanoka（5）

_nanoka_trigger、nanoka_add、nanoka_check_arround、nanoka_effect、nanoka_remove

### plugins:effect/noa（13）

_noa_check、_noa_effect、noa_add、noa_direct、noa_effect、noa_entity、noa_entity09、noa_health、noa_item、noa_mark、noa_random、noa_remove、noa_summon

### plugins:effect/reia（2）

reia_check、reia_looking

### plugins:effect/sherii（2）

sherii_give_effect、sherii_remove_effect

### plugins:effect/warden（4）

warden_effect、warden_give_effect、warden_remove_effect、warden_work

### plugins:effect/yuki（4）

yuki_add_witch、yuki_effect_add、yuki_effect_remove、yuki_give_effect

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

## api

### api:camera_shaking（3）

camera_shaking_core、camera_shaking_macro、scoreboard_init

### api:constant（1）

assign

### api:control_effect（2）

reset、score_init

### api:control_effect/base/blindness（2）

blindness_api、blindness_loop

### api:control_effect/base/fbd_atk（2）

fbd_atk_api、fbd_atk_loop

### api:control_effect/base/fbd_clear（1）

fbd_clear_api

### api:control_effect/base/fbd_move（2）

fbd_move_api、fbd_move_loop

### api:control_effect/base/fbd_skill（2）

fbd_skill_api、fbd_skill_clear

### api:control_effect/bypass_control（4）

bypass_control_api、bypass_control_eff、bypass_control_loop、bypass_control_ptc

### api:control_effect/clear（1）

clear_api

### api:control_effect/silence（3）

silence_api、silence_clear、silence_loop

### api:control_effect/stun（3）

stun_api、stun_clear、stun_loop

### api:control_effect/stun_block（1）

stun_blockchant_api

### api:control_effect/stun_shock（3）

shake_loop、shake_start、stun_shock_api

### api:creaive_fly（7）

fly_start、judge、jump、land、normal、set_gravity、sneck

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

### api:math（1）

score_init

### api:math/sqrt（5）

math_sqrt_api、math_sqrt_iteration、math_sqrt_iteration_start、math_sqrt_list、math_sqrt_scale

### api:nerf_vanilla_strength_weakness（4）

player_attack_correction_macro、player_tick、score_init、tick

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

### api:particle_ball（1）

core

### api:particle_gather_effect（2）

core、summon

### api:particle_ring（4）

core、core_init、macro、transmit

### api:particle_ring/execute（2）

core、macro

### api:particle_ring/motion_execute（2）

core、macro

### api:particle_shock_wave（6）

core、core_init、macro_p_n、macro_p_p、macro_q、summon_init

### api:particle_shock_wave/execute（2）

core、macro

### api:particle_shock_wave/set_ring_num（2）

core、core_init

### api:player_action（1）

use_item_monitor

### api:projection（4）

projectile_motion_modify、projectile_spawn、projection_core、scoreboard_init

### api:ptc_myc/random_cycle_dot（1）

ptc_api

### api:save_offhand（2）

data_save、tick

## damage

### damage:（4）

damage_reset、damage_reset_general、dmg_every5t、stat_reset

### damage:advance（1）

blunt

### damage:damages/bleed_damage（11）

bleed_clear、bleed_degree_check、bleed_main、bleed_mild、bleed_moderate、bleed_severe、bleed_test、bleeding、hemorrhagic_cure、hemorrhagic_degree、hemorrhagic_progress

### damage:damages/blunt_damage（9）

blunt_assign、blunt_clear、blunt_cycle、blunt_mild、blunt_moderate、blunt_seeground、blunt_severe、blunt_severe_clear、blunt_test

### damage:damages/burn_damage（8）

burn_clear、burn_degree、burn_mild、burn_moderate、burn_severe、burn_start、burn_test、burndmg_save

### damage:damages/crush_damage（8）

crush_clear、crush_degree、crush_mild、crush_moderate、crush_severe、crush_start、crush_test、crushdmg_save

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

## enchantment_skadi

### enchantment_skadi:（4）

enchantment_description、reset、score_init、tick

### enchantment_skadi:ablaze（11）

ablaze_attacker、ablaze_damage、ablaze_damage_calculate、ablaze_description、ablaze_get、ablaze_go_off、ablaze_level_effect、ablaze_loop_20t、ablaze_scald、ablaze_tick、ablaze_victim

### enchantment_skadi:ablaze_old（5）

ablaze_attacker、ablaze_cooldown_tick、ablaze_damage、ablaze_level_effect、ablaze_victim

### enchantment_skadi:apocalypse（4）

apocalypse_attacker、apocalypse_description、apocalypse_hold、apocalypse_victim

### enchantment_skadi:backstabbing（7）

backstabbing_attacker、backstabbing_damage、backstabbing_damage_calculate、backstabbing_description、backstabbing_level_effect、backstabbing_tick、backstabbing_victim

### enchantment_skadi:crystallise（6）

crystallise_attacker、crystallise_attribute_macro、crystallise_counter_tick20、crystallise_description、crystallise_hold、crystallise_victim

### enchantment_skadi:dead_reason（2）

dead_reason_properties、murder_reason_properties

### enchantment_skadi:dual_wield（5）

dual_wield_attack、dual_wield_description、dual_wield_effect、dual_wield_item_exchange_macro、dual_wield_player_tick

### enchantment_skadi:durability_correction（1）

durability_correction_attacker

### enchantment_skadi:fragile（3）

fragile_attacker、fragile_description、fragile_victim

### enchantment_skadi:gift（2）

gift_description、gift_hold

### enchantment_skadi:heavy（6）

heavy_attacker、heavy_description、heavy_effect、heavy_inventory_effect、heavy_tick、heavy_victim

### enchantment_skadi:heavy/slot（5）

hotbar.0、hotbar.1、hotbar.2、hotbar.3、offhand

### enchantment_skadi:knockdown（6）

knockdown_attacker、knockdown_description、knockdown_fail_attacker、knockdown_hold、knockdown_success_attacker、knockdown_victim

### enchantment_skadi:lengthen（1）

lengthen_description

### enchantment_skadi:lunge（3）

lunge_attacker、lunge_description、lunge_level_effect

### enchantment_skadi:mirror_curse（1）

mirror_curse_description

### enchantment_skadi:nihil（4）

nihil_attacker、nihil_description、nihil_level_effect、nihil_victim

### enchantment_skadi:shadow（4）

shadow_attacker、shadow_description、shadow_hold、shadow_victim

### enchantment_skadi:sharp（3）

sharp_attacker、sharp_description、sharp_victim

### enchantment_skadi:vulnerable（3）

vulnerable_attacker、vulnerable_description、vulnerable_macro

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

### props_mtiao:effection/tablet（1）

consume

### props_mtiao:effection/thrown_object/fire（6）

burning_tick、circle、clue_summon、on_landing_armor_stand、remove_burning、summon_fire

### props_mtiao:effection/thrown_object/ice（6）

circle、clue_summon、frozen_tick、on_landing_armor_stand、remove_freezze、summon_snow

### props_mtiao:effection/vampire（6）

crystallization、fire、health、hurt、particle、vampire_tick

### props_mtiao:give/common/green（1）

art

### props_mtiao:give/common/purple（7）

beethoven、bottled_fire、bottled_ice、eject_button、fear_dart、master、picasso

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

## supplies

### supplies:（1）

supplies_tick

### supplies:scoreboard（1）

scoreboard_init

### supplies:supply_frame（4）

summon_example、supply_activatied、supply_detect、supply_reset

### supplies:supply_frame/chest（1）

container_reset

### supplies:supply_frame/remove_chest（1）

detect

### supplies:supply_frame/searching_chest/monitor/check（3）

check_macro、check_start、restore

### supplies:supply_frame/searching_chest/monitor/click（5）

activate、append、repeat_check、search、start

### supplies:supply_frame/searching_chest/monitor/delay_load（4）

data_get、init、load、load_macro

### supplies:supply_frame/searching_chest/update（7）

countdown、detect_content、finish、refill、reveal、time_init、unlock

### supplies:supply_frame/searching_chest/update/color（9）

blue、color_get、dark_gray、dark_purple、gold、gray、green、red、white

### supplies:supply_frame/searching_chest/update/sound（5）

core、high、low、normal、searching_sfx

### supplies:supply_frame/summon_chest（5）

init、mode_set、random、store_macro、transmit

### supplies:supply_frame/supply_count（1）

count_update

### supplies:supply_frame/supply_test（3）

debug、summon_chest、supply_start

## destructible

### destructible:grabbable（6）

carry_detect、carry_effect、carry_effect_tp、grab、putdown、target_get

### destructible:grabbable/gastank（1）

test

### destructible:light（7）

checking、falling、light_break、light_check、light_fall、light_init、light_recover

### destructible:light/light1（6）

light1_break、light1_break_effect、light1_clear、light1_fall、light1_fill、light1_init

### destructible:light/light2（6）

light2_break、light2_break_effect、light2_clear、light2_fall、light2_fill、light2_init

### destructible:light/light3（6）

light3_break、light3_break_effect、light3_clear、light3_fall、light3_fill、light3_init

### destructible:light/light4（6）

light4_break、light4_break_effect、light4_clear、light4_fall、light4_fill、light4_init

### destructible:light/summon（2）

light_summon、summon_init

### destructible:main（3）

destructible_init、destructible_sec、scoreboard_init

### destructible:public（2）

check_projectile、clear_area

### destructible:windpipe（3）

windpipe_check、windpipe_transport、wp_transport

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

### props_anan:effection/echo_anchor/anchor_finish（6）

anchor_evidence、anchor_finish、id_get、name_append、name_store、test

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

### lobby:（2）

lobby_reset、readme_give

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

### clues:blood/drop（6）

blood_data_transmit、blood_dropping、blood_inwater、blood_onground、blood_stack、blood_stack_trans

### clues:blood/summon（2）

blood_summon、drip

### clues:inspect（3）

inspect_reset、inspect_tick、test

### clues:inspect/reset（2）

inspect_player_reset、inspect_summon

### clues:inspect/tick（2）

inspect_player_tick、inspect_transport

### clues:show_clue（3）

custom_name_append、show_clue、show_clue_macro

## magic_book

### magic_book:（3）

paper_reset、player_reset、score_init

### magic_book:api/display（1）

display

### magic_book:api/give（4）

illeagal_operation_main、illeagal_operation_off、return_mainhand、return_offhand

### magic_book:api/load（4）

clear、data_get、main、warn

### magic_book:api/use（1）

detect

### magic_book:api/use/change_select（4）

add_select_tag、main、message、remove_select_tag

### magic_book:api/use/using_magic（5）

damage、magic_cost、main、mp_insufficient、remove_magic

### magic_book:magic_books/1（1）

give

### magic_book:magic_books/test（1）

give

### magic_book:paper/1（1）

give

### magic_book:paper/1/effection（2）

effect、main

### magic_book:paper/2（1）

give

### magic_book:paper/2/effection（4）

anchor、loop、main、ray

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

## props_xlan

### props_xlan:（2）

props_reset、props_tick

### props_xlan:asks/common（4）

compass、diary、interferer_majo、mop

### props_xlan:effection/common（1）

mop

### props_xlan:effection/common/compass（6）

area_append、build_lore、cast、choose、give_evidence、params_get

### props_xlan:effection/common/diary（1）

read

### props_xlan:effection/common/interferer_majo（5）

interferer_majo、interferer_majo_eff、interferer_majo_explode、interferer_majo_loop、interferer_majo_minus

### props_xlan:give/common/gold（2）

compass、interferer_majo

### props_xlan:give/common/green（1）

mop

### props_xlan:give/common/purple（1）

diary

### props_xlan:regive/common（1）

diary

### props_xlan:scoreboard（1）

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

## food

### food:give/blue（4）

give_bacon、give_bread、give_brittlegill、give_marshmallow

### food:give/gold（2）

give_gold_apple、give_pie

### food:give/green（2）

give_apple、give_candy_peppermint

### food:give/purple（1）

give_steak

### food:give/red（3）

give、give_cake、give_enchanted_golden_apple

### food:give/white（6）

give_bread、give_cookie、give_kumquat、give_lichen、give_potato、give_sugar

## enchantment_lamiris

### enchantment_lamiris:（4）

enchantment_reset、enchantment_sec、enchantment_tick、scoreboard_init

### enchantment_lamiris:api（1）

blood_feast_refresh

### enchantment_lamiris:blood_feast（8）

bleed_damage、bleed_settleup、bleed_summon、blood_feast_consume、blood_feast_description、blood_feast_levelup、blood_feast_sharp、blood_feast_tag

### enchantment_lamiris:blood_feast/blood（4）

blood_dropping、blood_inwater、blood_onground、blood_summon

## enchantment_myc

### enchantment_myc:m13（5）

basic_victim_effect、enchant_eff_assign、levi_shot_motion、multishot_clear、spectral_eff_clear

### enchantment_myc:m13/track_ptc（2）

basic_ptc、basic_ptc_loop

## props_wyy

### props_wyy:（2）

props_reset、props_tick

### props_wyy:give/common/green（1）

halloween_candy

### props_wyy:regive/common（1）

diary

### props_wyy:scoreboard（1）

scoreboard_init

## 文件位置

- `datapacks/manosaba/data/*/function/`
