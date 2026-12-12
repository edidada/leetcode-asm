# 2513. Minimize the Maximum of Two Arrays（GAS 版）

[LeetCode](https://leetcode.com/problems/minimize-the-maximum-of-two-arrays/)

## 思路

二分答案 `x`（即两数组中出现过的最大值上限）。前 `x` 个正整数里：

- 能放进 arr1（不被 `d1` 整除）的有 `x - x/d1` 个；
- 能放进 arr2（不被 `d2` 整除）的有 `x - x/d2` 个；
- 两个数组都能用的共 `x - x/lcm(d1,d2)` 个，必须至少够 `c1 + c2` 个。

三个条件同时满足即 `x` 可行，取最小可行值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log 2e9)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
