# 1936. Add Minimum Number of Rungs（GAS 版）

[LeetCode](https://leetcode.com/problems/add-minimum-number-of-rungs/)

## 思路

相邻横档间距超过 dist 时需要补 (gap-1)/dist 个横档。

## GAS 要点

- 从 0 出发处理第一段；差值用 64 位避免溢出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
