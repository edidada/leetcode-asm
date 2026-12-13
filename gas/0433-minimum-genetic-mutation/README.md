# 433. Minimum Genetic Mutation

BFS。把 startGene 与 ank 看成图，两条基因串汉明距离恰为 1 时连边，从起点搜索到 ndGene 的最短步数。

- 静态数组：genes[33]（起点 + bank）、dist[32]、queue[32]；ank 上限 10，容量留足。
- 辅助子程序 streq8（8 字符全等）与 hamming1（汉明距离是否为 1），都只比前 8 字节。
- 起点等于终点直接返回 0；队列耗尽仍未到达返回 -1。
- 复杂度：O(n²)，n ≤ 11。