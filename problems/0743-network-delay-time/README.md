# 743. Network Delay Time

邻接矩阵存边，从源点做 O(n^2) 的朴素 Dijkstra，最后取最远距离；存在不可达点则返回 -1。

- 时间 O(n^2)，空间 O(n^2)。