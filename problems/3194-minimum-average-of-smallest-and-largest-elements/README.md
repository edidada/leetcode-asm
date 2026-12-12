# 3194. Minimum Average of Smallest and Largest Elements

[LeetCode](https://leetcode.com/problems/minimum-average-of-smallest-and-largest-elements/)

## 思路

排序后每次取当前最小与最大配对，平均值 (a[i]+a[n-1-i])/2，全部配对里取最小。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
