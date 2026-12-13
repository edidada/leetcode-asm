# 437. Path Sum III

双递归。countDown(node, remain) 统计「以该结点为起点、向下累加等于 remain」的路径数；pathSum437 对每个结点调用一次 countDown，再递归左右子树。

- 进入 countDown 时先用 emain - node->val 判断当前前缀是否命中，再带着新的 emain 下探孩子。
- TreeNode 布局：al 偏移 0，left 偏移 8，ight 偏移 16。
- 递归层数 = 树高，最坏 O(n)；总时间 O(n²)（链状树），空间 O(h)。
- 命名加题号后缀 pathSum437，避免与 113 的 pathSum 冲突。