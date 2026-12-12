# 3129. Find All Possible Stable Binary Arrays I

[LeetCode](https://leetcode.com/problems/find-all-possible-stable-binary-arrays-i/)

## 思路

二维 DP。dp0[z][o] 表示用 z 个 0、o 个 1 且以 0 结尾的方案数，dp1 同理以 1 结尾。稳定条件等价于每一段连续相同数字长度不超过 limit，于是 dp0[z][o] = sum_{t=1..limit} dp1[z-t][o]，dp1 对称。边界：只有一种数字时长度为 1..limit 才有 1 种方案。答案取两个 DP 之和，全程对 1e9+7 取模。

## 复杂度

- 时间：O(zero*one*limit)
- 空间：O(zero*one)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
