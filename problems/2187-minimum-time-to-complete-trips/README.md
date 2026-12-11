# 2187. Minimum Time to Complete Trips

[LeetCode](https://leetcode.com/problems/minimum-time-to-complete-trips/)

## 思路

二分答案 `t`：在 `t` 分钟内第 `i` 辆车能跑 `t / time[i]` 趟，总趟数求和后与 `totalTrips` 比较。

下界 1，上界 `min(time) * totalTrips`（只用最快的车也够），全部用 64 位计算。

## 复杂度

- 时间：O(n log(min(time)·trips))
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
