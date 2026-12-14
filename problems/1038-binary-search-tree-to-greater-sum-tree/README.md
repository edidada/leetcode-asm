# 1038. Binary Search Tree to Greater Sum Tree

BST 的中序是升序，因此「反向中序」（右 → 根 → 左）就是降序遍历。边遍历边累加一个 `acc`：

- 先递归右子树；
- 回到当前节点时 `acc += node->val`，再把 `acc` 写回 `node->val`（此时 `acc` 正是所有 `>= node->val` 的元素之和）；
- 再递归左子树。

每个节点访问一次，`O(n)`、递归深度等于树高。累加量用 `int` 足够（节点数 ≤ 10⁴、值 ≤ 10⁴）。节点字段偏移：`val` 0、`left` 8、`right` 16。
