# 2909. Minimum Sum of Mountain Triplets II（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-sum-of-mountain-triplets-ii/)

## 思路

山头型三元组要求 `nums[i] < nums[j]` 且 `nums[k] < nums[j]`。对每个 j，只需要左边最小的元素和右边最小的元素：预处理前缀最小 `pre[i]`、后缀最小 `suf[i]`，遍历 j 取 `nums[j] + pre[j-1] + suf[j+1]` 的最小值（两侧都严格小于 nums[j] 才计入）。

无解返回 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
