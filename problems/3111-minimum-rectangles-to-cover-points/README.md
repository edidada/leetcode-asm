# 3111. Minimum Rectangles to Cover Points

[LeetCode](https://leetcode.com/problems/minimum-rectangles-to-cover-points/)

## 思路

所有点的 y 坐标不影响答案，只有 x 重要。把 x 升序排序后贪心：从最小的未覆盖 x 开始放一个宽 w 的矩形，右边界为 x+w，连续跳过所有不超过该边界的点，矩形数加一。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
