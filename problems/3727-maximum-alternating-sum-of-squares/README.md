# 3727. Maximum Alternating Sum of Squares

[LeetCode](https://leetcode.com/problems/maximum-alternating-sum-of-squares/)

## 思路

平方之后元素的正负号就无关了，而加号位置的个数固定是 ceil(n/2)。要最大化“加号位置之和 - 减号位置之和”，就让最大的 ceil(n/2) 个平方值都放到加号位置，其余放减号位置。排序后直接算即可。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
