# 275. H-Index（GAS 版）

[LeetCode](https://leetcode.com/problems/h-index/)

## 思路

思路同 274，计数数组 + 从高到低累加。

## GAS 要点

- 先清零 0..n 共 n+1 个槽位，再统计并扫描。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
