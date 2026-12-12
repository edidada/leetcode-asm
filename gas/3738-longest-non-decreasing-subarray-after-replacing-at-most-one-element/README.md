# 3738. Longest Non-Decreasing Subarray After Replacing At Most One Element（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-non-decreasing-subarray-after-replacing-at-most-one-element/)

## 思路

先算 L[i]（以 i 结尾的最长非降段）和 R[i]（以 i 开头的最长非降段）。枚举被替换的位置 i：如果 nums[i-1] <= nums[i+1]，替换后可以把左右两段接起来，长度 L[i-1]+1+R[i+1]；否则只能是 L[i-1]+1 或 1+R[i+1]。取最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
