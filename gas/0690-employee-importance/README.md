# 690. Employee Importance

先在员工数组里线性查出起始员工的数组下标，再对该员工做深度优先遍历：把自身 `importance` 累加，然后对 `subordinates` 里每个下属 id 递归处理。

下属 id 同样线性查找定位，规模很小（员工数 ≤ 2000）足够。函数末尾用 `eax` 返回累加和。