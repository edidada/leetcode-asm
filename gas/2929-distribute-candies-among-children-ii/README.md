# 2929. Distribute Candies Among Children II（GAS 版）

[LeetCode](https://leetcode.com/problems/distribute-candies-among-children-ii/)

## 思路

计数问题用容斥：三个非负整数和为 n 的方案数是 `g(n) = (n+1)(n+2)/2`。要求每个都不超过 limit，令 y = x - (limit+1)，得到

`ans = g(n) - 3*g(n-limit-1) + 3*g(n-2*(limit+1)) - g(n-3*(limit+1))`，

其中 g(m) 在 m < 0 时取 0。全程 64 位。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
