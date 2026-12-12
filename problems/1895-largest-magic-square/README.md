# 1895. Largest Magic Square

[LeetCode](https://leetcode.com/problems/largest-magic-square/)

## 思路

题目只要求"所有行和、列和、两条对角线和相等"，不要求元素互不相同。边长 `k` 从 `min(rows, cols)` 递减枚举（`k=1` 必然满足），对每个左上角分别求和比较；命中即返回。

## 复杂度

- 时间：O(rows·cols·min²)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
