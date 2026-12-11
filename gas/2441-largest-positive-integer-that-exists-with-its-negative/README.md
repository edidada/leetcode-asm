# 2441. Largest Positive Integer That Exists With Its Negative（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-positive-integer-that-exists-with-its-negative/)

## 思路

用两个布尔标记数组分别记录出现过的正整数及其绝对值对应的负整数。由于值域为 0..1000，从 1000 向下扫描，第一个同时出现在两个数组中的 `k` 就是答案；都不存在则返回 -1。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V)，V = 1001
- 空间：O(V)

