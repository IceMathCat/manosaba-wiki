##接收参数 $(name) $(color) $(desc) $(item_model) $(lines)

$summon item ~ ~ ~ {Item:{id:amethyst_shard,components:{custom_name:{text:"$(name)",color:"$(color)",bold:true,italic:false},\
                    lore:[{text:"线索",color:"#A9E5FE",italic:true,bold:false},\
                                                                    {text:"该道具掉落物状态可被调查",color:gold,italic:false,bold:true},\
                                                                    "",\
                                                                    ["",{"text":"⊱  ","italic":false,"color":"yellow"},$(desc)]\
                                                                ],\
                    item_model:"$(item_model)",\
                    item_name="special_clue",\
                    custom_data:{surveyable:1b},\
                    max_stack_size:1}},\
                    PickupDelay:32767,\
                    Tags:["clue_tip"],\
                    max_damage=$(lines),\
                    }
return 1

##example
function clues:api/broken_item/broken_summon {\
        name:"",\
        color:"",\
        desc:[{"text":"",color:"",italic:false,bold:false}],\
        item_model:"",\
        lines:1,\
    }
##多行文本描述请不要调用此api，按一下步骤操作
#复制本函数内容
#去除传参
#添加item_name="special_clue"
#添加max_damage=x(x为行数)


