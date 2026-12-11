# 1626. Best Team With No Conflicts

[LeetCode](https://leetcode.com/problems/best-team-with-no-conflicts/)

## 思路

把球员按 `(年龄, 分数)` 升序排序，这样"年龄大的分数不能更小"就退化成"选取的分数序列非递减"。于是对分数做带权最长不降子序列：`dp[i] = score[i] + max(dp[j], j < i 且 score[j] <= score[i])`，答案取最大值。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
