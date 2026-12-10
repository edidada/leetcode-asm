# 2098. Subsequence of Size K With the Largest Even Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/subsequence-of-size-k-with-the-largest-even-sum/)

## 思路

排序后取最大的 k 个，若和为奇数则做一次换入换出修正奇偶性，取两种方案的最优值。

## GAS 要点

- 维护前 k 个中最小的奇数/偶数与剩余中最大的奇数/偶数；无法修正时返回 -1。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)
