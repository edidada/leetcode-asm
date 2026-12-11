# 2222. Number of Ways to Select Buildings

[LeetCode](https://leetcode.com/problems/number-of-ways-to-select-buildings/)

## 思路

选出的三个位置必须形如 `010` 或 `101`，枚举中间那个位置：

- 中间是 `0` 时，方案数为「左侧 `1` 的个数 × 右侧 `1` 的个数」；
- 中间是 `1` 时，方案数为「左侧 `0` 的个数 × 右侧 `0` 的个数」。

右侧个数由总数减去左侧与自身得到，结果用 64 位累加。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
