# 3733. Minimum Time to Complete All Deliveries

[LeetCode](https://leetcode.com/problems/minimum-time-to-complete-all-deliveries/)

## 思路

二分答案 T：无人机 i 在 1..T 里能工作的时刻数是 T - T/r_i（r_i 的倍数要充电）。整体还要满足同一小时只能有一台无人机送货，所以两台可工作的时刻并集大小 T - T/lcm(r1,r2) 也不能小于 d1+d2。三个条件都满足时 T 可行，二分找最小 T。

## 复杂度

- 时间：O(log(d+r))
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
