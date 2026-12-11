# 2357. Make Array Zero by Subtracting Equal Amounts（GAS 版）

[LeetCode](https://leetcode.com/problems/make-array-zero-by-subtracting-equal-amounts/)

## 思路

每次选一个正数 `x` 并把所有正数减去 `x`。排序后依次消除不同的正数即可，因此最少操作次数等于数组中不同正数的个数。用 101 字节的标记数组去重计数。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V)，V 为值域大小（101）
- 空间：O(V)

