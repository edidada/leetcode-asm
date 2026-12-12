# 2913. Subarrays Distinct Element Sum of Squares I

[LeetCode](https://leetcode.com/problems/subarrays-distinct-element-sum-of-squares-i/)

## 思路

数据规模很小，直接枚举左端点并向右扩展：用计数数组维护窗口内的不同值个数 d，每扩展一格就把 `d * d` 累加进答案。

每个左端点开始时清空计数数组。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
