# 1891. Cutting Ribbons（GAS 版）

[LeetCode](https://leetcode.com/problems/cutting-ribbons/)

## 思路

二分答案长度，统计每条丝带能切出的段数，总数不少于 k 则可行。

## GAS 要点

- 段数累加用 64 位，超过 k 立即提前结束；全部不可行时返回 0。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log V)
- 空间：O(1)
