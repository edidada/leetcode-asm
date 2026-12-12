# 3180. Maximum Total Reward Using Operations I

[LeetCode](https://leetcode.com/problems/maximum-total-reward-using-operations-i/)

## 思路

能继续选的下一个奖励必须严格大于当前总和，所以按升序排序后做布尔背包：只有当前总和 s < v 时才能把 v 加上去。答案就是所有可达总和中的最大值。

## 复杂度

- 时间：O(n * maxV)
- 空间：O(maxV)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
