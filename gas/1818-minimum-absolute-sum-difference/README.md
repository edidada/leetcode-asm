# 1818. Minimum Absolute Sum Difference（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-absolute-sum-difference/)

## 思路

先算原始绝对差之和并排序 nums1，对每个 nums2[i] 二分找最接近的值，取收益最大的一处替换。

## GAS 要点

- 二分找第一个不小于 b 的位置，再同时检查它与前一个位置；收益为原差值减新差值。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)
