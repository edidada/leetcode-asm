# 863. All Nodes Distance K in Binary Tree

先 DFS 一次把树转成带父指针的下标表，再从 target 出发按 左孩子 / 右孩子 / 父节点 三个方向 BFS，收集距离恰为 k 的节点。

- 时间 O(n)，空间 O(n)。