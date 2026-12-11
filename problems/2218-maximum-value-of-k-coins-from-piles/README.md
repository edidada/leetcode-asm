# 2218. Maximum Value of K Coins From Piles

[LeetCode](https://leetcode.com/problems/maximum-value-of-k-coins-from-piles/)

## 思路

分组背包。`dp[j]` 表示用 `j` 枚硬币能取得的最大价值，逐堆更新：对当前堆求前缀和 `pre[t]`，枚举从这堆取 `t` 枚，转移到 `dp[j-t] + pre[t]`。

每堆只能从顶部取，所以前缀和天然表达了「取 t 枚」的取值。

## 复杂度

- 时间：O(Σlen·k)
- 空间：O(k)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
