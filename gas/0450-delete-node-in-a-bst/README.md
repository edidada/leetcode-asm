# 450. Delete Node in a BST

BST 递归删除。按 key 与结点值比较决定走左/右子树；命中后分三种情况：

- 只有右孩子 → 用右孩子顶替；只有左孩子 → 用左孩子顶替。
- 两个孩子都有 → 找右子树最小结点，把它的值拷到当前结点，再从右子树摘除该最小结点（该结点必无左孩子，用其右孩子顶替；若它正是 oot->right 则要回写 oot->right）。
- TreeNode 布局：al 0、left 8、ight 16；摘除时用 parent/cur 双指针下探。
- 时间 O(h)，空间 O(h)；命名加题号后缀 deleteNode450，避免与 237 的 deleteNode 冲突。