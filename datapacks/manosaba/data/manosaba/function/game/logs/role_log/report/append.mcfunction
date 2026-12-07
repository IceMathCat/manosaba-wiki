##接受参数 $(role) $(name)
$scoreboard players set manosaba:data role $(role)
$execute if score manosaba:data role matches 1 run return run data modify storage game:logs_role role1 append value {"text":"$(name),",bold:true,color:"#65a5ff"}
$execute if score manosaba:data role matches 2 run return run data modify storage game:logs_role role2 append value {"text":"$(name),",bold:true,color:"#EE9650"}
$execute if score manosaba:data role matches 3 run return run data modify storage game:logs_role role3 append value {"text":"$(name),",bold:true,color:"#FFD2E9"}
$execute if score manosaba:data role matches 4 run return run data modify storage game:logs_role role4 append value {"text":"$(name),",bold:true,color:"dark_red"}