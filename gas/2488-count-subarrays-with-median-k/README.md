# 2488. Count Subarrays With Median K（GAS 版）

[LeetCode](https://leetcode.com/problems/count-subarrays-with-median-k/)

## 思路

把 `>k` 记为 `+1`、`<k` 记为 `-1`、`k` 记为 `0`。子数组中位数等于 `k` 等价于该区间内的和为零（比 k 大的个数等于比 k 小的个数）。

以 `k` 所在位置为中心向左右各扫一遍前缀和，左边用计数表统计每个前缀和出现次数，右边每得到一个前缀和 `s` 就去表中查 `-s` 的个数累加。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
