# 2729. Check if The Number is Fascinating（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-the-number-is-fascinating/)

## 思路

分别取出 `n`、`2n`、`3n` 的每一位，用计数数组统计数字 1..9。若出现 0、某位重复，或最终有数字缺失，则不是 fascinating 数；否则所有条件满足。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

