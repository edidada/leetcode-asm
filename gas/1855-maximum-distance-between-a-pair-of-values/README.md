# 1855. Maximum Distance Between a Pair of Values（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-distance-between-a-pair-of-values/)

## 思路

两个数组都非递增，双指针：nums1[i] 不大于 nums2[j] 时更新答案并右移 j，否则右移 i。

## GAS 要点

- 每个指针只单向移动，总复杂度线性。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m)
- 空间：O(1)
