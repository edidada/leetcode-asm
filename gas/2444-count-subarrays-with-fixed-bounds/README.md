# 2444. Count Subarrays With Fixed Bounds（GAS 版）

[LeetCode](https://leetcode.com/problems/count-subarrays-with-fixed-bounds/)

## 思路

所有元素必须落在 `[minK, maxK]` 内，且窗口同时出现过 `minK` 与 `maxK`。

维护三个下标：最近一次越界位置 `bad`、最近一次出现 `minK` 的位置、最近一次出现 `maxK` 的位置。以 `i` 结尾的合法子数组，起点可以在 `(bad, min(lastMin,lastMax)]` 之间取，于是贡献 `min(lastMin,lastMax) - bad`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
