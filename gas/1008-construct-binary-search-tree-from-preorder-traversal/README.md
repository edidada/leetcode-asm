# 1008. Construct Binary Search Tree from Preorder Traversal

先序遍历的第一个元素一定是根，后续元素按 BST 性质被「小于根 / 大于根」分成左右两段。用「上界」递归即可一次扫完：

- `build(pre, n, &pos, upper)`：若 `pos` 越界或 `pre[pos] >= upper`，返回空；
- 否则取 `pre[pos]` 建节点、`pos` 自增；
- 左子树递归时上界收紧为**本节点值**，右子树沿用传入的 `upper`。

因为每个元素只被访问一次，复杂度 `O(n)`。节点用 `calloc(1, 24)` 分配，`left` / `right` 偏移为 8 / 16。
