# 1954. Minimum Garden Perimeter to Collect Enough Apples（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-garden-perimeter-to-collect-enough-apples/)

## 思路

边长为 n 的正方形苹果总数为 2n(n+1)(2n+1)，单调递增，二分最小 n，答案为 8n。

## GAS 要点

- 上界取 1e6 已足够；三因子连乘用 64 位避免溢出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log 1e6)
- 空间：O(1)
