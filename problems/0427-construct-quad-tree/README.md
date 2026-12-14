# 427. Construct Quad Tree

`n x n` 矩阵递归四等分：若子块内所有元素相同，就是叶子（`isLeaf = 1`，`val` 为该值）；否则建内部节点，递归构造 `topLeft / topRight / bottomLeft / bottomRight` 四棵子树。

复杂度 `O(n^2)`（每个格子只在判定叶子时被访问一次，递归总宽度为 `n^2`）。实现要点：`grid` 是 `int **`，取值必须 `[base+row*8]` 拿到行指针再 `[row+col*4]`，不能按扁平数组读。
