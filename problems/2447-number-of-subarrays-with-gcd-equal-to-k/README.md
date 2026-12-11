# 2447. Number of Subarrays With GCD Equal to K

[LeetCode](https://leetcode.com/problems/number-of-subarrays-with-gcd-equal-to-k/)

## 思路

固定左端点向右扩展时，区间 gcd 单调不增且最多变化 O(log V) 次，n ≤ 1000 直接双重循环即可。

内层一旦 gcd 小于 `k` 立刻退出；等于 `k` 时计数。

## 复杂度

- 时间：O(n² )
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
