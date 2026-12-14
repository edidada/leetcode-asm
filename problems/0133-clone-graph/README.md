# 133. Clone Graph

用 BFS 复制整张图，避免递归深度风险：

- `map[val]` 是一张值到副本指针的静态表（题目保证 `1 <= val <= 100`），每次调用先 `memset` 清零；
- 先把根节点复制一份入队；队列里存的是**原图节点**；
- 每弹出一个原节点，先扫它所有邻居：没建副本的当场 `calloc` 建好、登记 `map` 并压入队列；
- 邻居副本齐了以后，再 `malloc` 一块指针数组，按 `map` 把邻居副本地址填进去，最后补上 `numNeighbors`。

这样「建节点」和「接线」分两趟，即使图里有环也不会漏建。整体 `O(V + E)`。

注意本题在仓库里用 `struct GraphNode` 定义（`val / numNeighbors / neighbors`），以区别于头文件里已有的 `struct Node`（左右指针版本）。
