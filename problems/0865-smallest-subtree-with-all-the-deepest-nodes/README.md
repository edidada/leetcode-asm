# 865. Smallest Subtree with all the Deepest Nodes

递归返回 `(子树高度, 覆盖本子树全部最深节点的最小子树根)`。左右等高则答案就是当前节点，否则去更深的一侧。

- 时间 O(n)，空间 O(h)。