
# 武器场景部分

## 展示实体

1. 首先拿一个武器道具，左alt创建展示实体
2. 调校位置、大小后，右键白色小方块
3. **Coppy Summon Command**，写入 weapon 文件夹下 main/summon/<物品名>/<物品名>N.mcfunction *N∈[1,+∞]* 中
   在实体组件中加入 Tags:["weapon_display","<你的物品名>"] 和 data:{"cost":<消耗任务点数>}
   *消耗任务点数与物品稀有度挂钩，从白色开始到红色为1、2、3、4、5、6*
4. **Copy Coordinates** 复制位置坐标，替换原 ~ ~ ~
5. 删除展示实体的物品组件，替换为宏占位，将物品组件写入该物品的all函数中以传参调用所有位置的展示实体生成

## 武器要求

1. 武器的 **item_name** 数据值必须为 "weapon"



# 武器分配部分

## 结构
random -> all -> <weapon>N

all中存储了该武器映射进展示实体的物品组件存储值，见实例

## 简述
all用于生成所有点位的武器，random随机选取一定数量的武器加上启用tag *(weapon_active)* 随后清除所有无 weapon_active 标签的实体

*记得把all函数放进summon根中的weapon_all函数里方便调试*