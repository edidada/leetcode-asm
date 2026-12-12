# 2924. Find Champion II

[LeetCode](https://leetcode.com/problems/find-champion-ii/)

## 思路

冠军是入度为 0 的队：没有任何更强的队指向它。统计每条边终点的入度，入度为 0 的队恰好一个时就是答案，否则 -1。

## 复杂度

- 时间：O(n + m)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
