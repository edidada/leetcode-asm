# 1870. Minimum Speed to Arrive on Time

[LeetCode](https://leetcode.com/problems/minimum-speed-to-arrive-on-time/)

## 思路

到达时间随速度单调不增，因此在 `[1, 10^7]` 上二分速度。判定时前 `n-1` 段要等整点才能发车（向上取整），最后一段取真实时长；`hour <= n-1` 时直接无解。

## 复杂度

- 时间：O(n log 10⁷)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
