#计时循环
schedule clear manosaba:framework/players/mp/regeneration
schedule clear manosaba:framework/players/cd1/minus
schedule clear manosaba:framework/players/cd2/minus
schedule clear manosaba:framework/players/always_title/wcp_operate

#地点显示循环
schedule clear manosaba:location/location_titles/area_test/area_test_ask

#审判庭开庭前调查
schedule clear manosaba:framework/corpse/survey_progress
schedule clear manosaba:framework/tribunal/tribunal_start
schedule clear manosaba:framework/tribunal/vote/vote_start

schedule clear manosaba:game/game_start_display
schedule clear manosaba:framework/corpse/survey_progress

#压力值检测
schedule clear manosaba:framework/players/witchprog/witchprog_check

schedule clear manosaba:game/game_end/game_end_detect

#
schedule clear manosaba:framework/tribunal/discuss/discuss_start

#审判环节
schedule clear manosaba:framework/tribunal/first_judge/judge_start

#投票面板调用
schedule clear manosaba:framework/tribunal/vote/vote_action_msg

#自由辩论
schedule clear manosaba:framework/tribunal/debate/debate_start

#regive发言道具
schedule clear manosaba:interactive_props/give/speech