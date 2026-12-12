# 3194. Minimum Average of Smallest and Largest Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-average-of-smallest-and-largest-elements/)

## 思路

排序后每次取当前最小与最大配对，平均值 (a[i]+a[n-1-i])/2，全部配对里取最小。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.

