# 1637. Widest Vertical Area Between Two Points Containing No Points

[LeetCode](https://leetcode.com/problems/widest-vertical-area-between-two-points-containing-no-points/)

## 思路

竖直线段的宽度只取决于 x 坐标：把所有 x 排序后，相邻 x 的最大差值就是答案（y 完全不影响）。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
