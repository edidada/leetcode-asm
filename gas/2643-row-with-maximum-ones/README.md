# 2643. Row With Maximum Ones（GAS 版）

[LeetCode](https://leetcode.com/problems/row-with-maximum-ones/)

## 思路

逐行统计 1 的个数，维护当前最大数量和对应行号。只有当某行的 1 数量严格大于当前最大值时才更新，因此数量相同时自然保留行号最小的行。返回静态数组 `[row, count]`。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m * n)
- 空间：O(1)

