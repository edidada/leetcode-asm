# 2826. Sorting Three Groups

[LeetCode](https://leetcode.com/problems/sorting-three-groups/)

## 思路

元素只有 1/2/3，删除后留下的必须非降。等价于求最长非降子序列（值域只有 3），答案 = `n - LNDS`。

用长度为 4 的 DP 数组：`dp[v]` 表示以值 `v` 结尾的最长非降长度，遍历每个元素 `x` 时取 `dp[1..x]` 的最大值加 1。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
