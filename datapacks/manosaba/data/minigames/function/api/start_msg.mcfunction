##接收参数 $(name) -游戏名  $(color) -游戏名颜色  $(desc) -任务简述  $(target) -任务目标

$tellraw @a[scores={Playing=2}] [\
   {text:">>>",color:gold,bold:true},\
   {text:"本场小游戏信息",color:light_purple,bold:true},\
   {text:"<<<",color:gold,bold:true},\
   {text:"\n[",color:gold,bold:false},\
   {text:"游戏名",color:green,bold:false},\
   {text:"]:",color:gold,bold:false},\
   {text:"$(name)",color:"$(color)",bold:false},\
   {text:"\n[",color:gold,bold:false},\
   {text:"简述",color:blue,bold:false},\
   {text:"]:",color:gold,bold:false},\
   {text:"\n$(desc)",color:yellow,bold:false},\
   {text:"\n[",color:gold,bold:false},\
   {text:"目标",color:red,bold:false},\
   {text:"]:",color:gold,bold:false},\
   {text:"$(target)",color:green,bold:false},\
]

return 1

##example
function minigames:api/start_msg {\
    name:"",\
    color:"",\
    desc:"",\
    target:"",\
}