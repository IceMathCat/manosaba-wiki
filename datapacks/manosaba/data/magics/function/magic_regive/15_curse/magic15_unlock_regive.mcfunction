item replace entity @a[tag=regive_unlock15] hotbar.7 with coal\
    [item_model="magics:magicb_unlock",\
    custom_name={text:"未解锁",color:red,bold:true,italic:false},\
    lore=\
        [\
            {text:""},\
            {text:"???",color:white},\
            {text:"解锁条件:",color:yellow,bold:false,italic:false},\
            {text:"压力值大于 60 后右键即可解锁",color:red,bold:false,italic:false}\
        ],\
    consumable={animation:bow,consume_seconds:0,sound:intentionally_empty,has_consume_particles:false},\
    use_cooldown={seconds:3,cooldown_group:"manosaba:magicb_unlock"},\
    custom_data={"MagicSort":15,"noDrop":1b}]

tag @a remove regive_unlock15
