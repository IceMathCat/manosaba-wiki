##自调用组件 -由vote_start调用

#投票反馈常驻
execute if score manosaba:data voteT matches 1.. run function manosaba:framework/tribunal/vote/vote_repos/repo_distribution

#自调用
execute if score manosaba:data voteT matches 1.. run schedule function manosaba:framework/tribunal/vote/vote_feedback 1t