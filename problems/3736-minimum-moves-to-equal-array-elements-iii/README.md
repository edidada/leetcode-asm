# 3736. Minimum Moves to Equal Array Elements III

[LeetCode](https://leetcode.com/problems/minimum-moves-to-equal-array-elements-iii/)

## 思路

只能把元素变大，所以最终都要变成当前最大值。答案是 sum(max - nums[i])。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
