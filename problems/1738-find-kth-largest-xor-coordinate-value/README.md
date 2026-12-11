# 1738. Find Kth Largest XOR Coordinate Value

[LeetCode](https://leetcode.com/problems/find-kth-largest-xor-coordinate-value/)

## 思路

先求二维前缀异或 `pre[i][j] = pre[i-1][j] ^ pre[i][j-1] ^ pre[i-1][j-1] ^ matrix[i][j]`，这正好等于每个坐标的异或值。值域小于 2²⁰，于是开一个 2²⁰ 的计数数组，从大到小累加计数定位第 `k` 大。

## 复杂度

- 时间：O(rows·cols + 2²⁰)
- 空间：O(rows·cols + 2²⁰)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
