# 2055. Plates Between Candles（GAS 版）

[LeetCode](https://leetcode.com/problems/plates-between-candles/)

## 思路

预处理盘子前缀和与每个位置左右最近的蜡烛，之后每个查询常数时间回答。

## GAS 要点

- 左右蜡烛下标夹住区间时，用前缀和相减得到中间盘子数；查询右端用左蜡烛加一作起点。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + q)
- 空间：O(n)
