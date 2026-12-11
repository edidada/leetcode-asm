# 2265. Count Nodes Equal to Average of Subtree（GAS 版）

[LeetCode](https://leetcode.com/problems/count-nodes-equal-to-average-of-subtree/)

## 思路

对树做后序遍历。递归函数同时返回两个值：子树所有节点值之和、子树节点个数。回到当前节点后，判断

```text
floor(sum / count) == node->val
```

是否成立。为了避免整数除法，用等价的乘法判断：

```text
val * count <= sum && sum - val * count < count
```

满足条件就把答案加一。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h)，h 为树高（递归栈）

