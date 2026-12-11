# 2869. Minimum Operations to Collect Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-collect-elements/)

## 思路

每次操作只能取走数组末尾的元素，所以从后往前扫描，用一个标记数组记录 `1..k` 中哪些数字已经出现。当 `1..k` 全部出现时，当前已经取走的元素个数就是最少操作次数。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + k)
- 空间：O(k)

