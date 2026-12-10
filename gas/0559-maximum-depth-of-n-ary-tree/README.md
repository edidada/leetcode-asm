# 559. Maximum Depth of N-ary Tree（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-depth-of-n-ary-tree/)

## 思路

递归所有子结点取最大深度后加一。

## GAS 要点

- NaryNode 布局：val 0、numChildren 4、children 8。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h)
