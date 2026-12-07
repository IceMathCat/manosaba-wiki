##接收参数 $(name) $(color) $(desc) $(item_model)

$item replace entity @s weapon.mainhand with amethyst_shard[custom_name={text:"$(name)",color:"$(color)",bold:true,italic:false},\
                                                            lore=[{text:"线索",color:"#A9E5FE",italic:true,bold:false},\
                                                                    {text:"该道具掉落物状态可被调查",color:gold,italic:false,bold:true},\
                                                                    "",\
                                                                    ["",{"text":"⊱  ","italic":false,"color":"yellow"},$(desc)]\
                                                                ],\
                                                            item_model="$(item_model)",\
                                                            custom_data={surveyable:1b},\
                                                            !max_stack_size\
                                                        ]
#$playsound $(sound)
return 1

##example
function clues:api/broken_item/broken_replace {\
        name:"",\
        color:"",\
        desc:[{"text":"",color:"",italic:false,bold:false}],\
        item_model:"",\
    }
##多行文本描述请不要调用此api，按一下步骤操作
#复制本函数内容
#去除传参
#添加item_name="special_clue"
#添加max_damage=x(x为行数)