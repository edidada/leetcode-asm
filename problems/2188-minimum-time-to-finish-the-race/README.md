# 2188. Minimum Time to Finish the Race

[LeetCode](https://leetcode.com/problems/minimum-time-to-finish-the-race/)

## 思路

先用一条轮胎连续跑 k 圈的最短时间预处理 `best[k]`（`k` 只需到 18，因为 `r ≥ 2` 时再长必然不如换胎）。之后做完全背包式的 DP：

`dp[l] = min over k of ( dp[l-k] + changeTime + best[k] )`，其中 `k == l` 表示不换胎，不加 `changeTime`。

## 复杂度

- 时间：O(T·18 + numLaps·18)
- 空间：O(numLaps)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
