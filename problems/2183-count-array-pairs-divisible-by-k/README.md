# 2183. Count Array Pairs Divisible by K

[LeetCode](https://leetcode.com/problems/count-array-pairs-divisible-by-k/)

## 思路

`a·b ≡ 0 (mod k)` 等价于 `b` 是 `k / gcd(a, k)` 的倍数。

先统计每个数值出现的次数，再用筛法求出 `mul[d]`＝值域内是 `d` 的倍数的元素个数。遍历每个 `a` 累加 `mul[k/gcd(a,k)]`，这样得到的是有序对（含自身配对），减去满足 `a*a % k == 0` 的自身配对后再除以 2。

## 复杂度

- 时间：O(V log V + n log k)
- 空间：O(V)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
