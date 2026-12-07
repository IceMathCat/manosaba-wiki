##接收参数 $(murder_name)

#tail
$data modify storage player:dead msg append value [{text:"$(murder_name)",bold:false,color:red},{text:"  杀害了",bold:false,color:yellow}]