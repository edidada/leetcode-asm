# 1626. Best Team With No Conflicts（GAS 版）

[LeetCode](https://leetcode.com/problems/best-team-with-no-conflicts/)

## 思路

把球员按 `(年龄, 分数)` 升序排序，这样"年龄大的分数不能更小"就退化成"选取的分数序列非递减"。于是对分数做带权最长不降子序列：`dp[i] = score[i] + max(dp[j], j < i 且 score[j] <= score[i])`，答案取最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
