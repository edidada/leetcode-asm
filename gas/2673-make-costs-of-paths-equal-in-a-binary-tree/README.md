# 2673. Make Costs of Paths Equal in a Binary Tree（GAS 版）

[LeetCode](https://leetcode.com/problems/make-costs-of-paths-equal-in-a-binary-tree/)

## 思路

完全二叉树从下往上处理每个内部结点：把左右孩子的代价补齐到较大者，差额累加进答案；然后父结点的代价加上补齐后的较大值。处理到根即可让所有根到叶子的路径和相等。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

