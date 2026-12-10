# 671. Second Minimum Node In a Binary Tree（GAS 版）

[LeetCode](https://leetcode.com/problems/second-minimum-node-in-a-binary-tree/)

## 思路

根是最小值，遍历所有结点找严格大于根值的最小值。

## GAS 要点

- 显式栈放在 .bss，0x7FFFFFFFFFFFFFFF 作未找到哨兵。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
