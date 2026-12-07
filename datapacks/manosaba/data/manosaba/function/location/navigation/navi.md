# 寻路组件

## 寻路标识实体

### 通常路径点
CustomName : WayPoint(通常) / <目的地名>
Tags : <*楼层> <*WayPoint> <Location>-目的地/<FSwitch>-楼层衔接处
attributes:
    scale : 0.1

### 楼层衔接路线预设

CustomName : WayLine(通常) / <目的地名>
Tags : <*Line1/2> 1:-1->1; 2:1->2 <*WayLine> <FSwitch>-楼层衔接处
attributes:
    scale : 0.1

## 寻路显示

### 通常算法
1F、2F - 闭合回环 -> 当前位置随机一侧遍历 -> 到终点比较步长(0、1个数比较) -> 选择步长短的路线
-1F - 导至中间后分配路线


### 楼层衔接预设路线




