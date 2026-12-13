# 889. Construct Binary Tree from Preorder and Postorder Traversal

前序首元素是根，前序第二个元素一定是左子树的根。在后序段中定位它，其下标加一就是左子树
结点数，剩下的部分（除根以外）属于右子树。

- 递归函数直接传段起点指针和段长，避免反复算偏移。
- 时间 `O(n²)`（每层线性找根），空间 `O(h)` 递归栈。