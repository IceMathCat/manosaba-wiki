# 全局记录调用须知
1. 全局记录会自动按顺序记录，无需手动操作
2. 范例可以看  manosaba:framework/players/witchprog/debuff/trans_killer
    (这是完整记录某玩家转变为杀意魔女的过程，文本请勿使用score、selector等动态组件，请先 storage 成静态数据)
3. 时间获取的格式请直接复制范例里的
    (即先storage时间数据day,taskC,taskT，再用宏填入text组件，最后append到game:logs/msg键的末尾)

    
