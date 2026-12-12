# 3131. Find the Integer Added to Array I（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-integer-added-to-array-i/)

## 思路

两个数组的每个元素都加上同一个整数，因此答案等于 `min(nums2) - min(nums1)`，只需各遍历一次求最小值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m)
- 空间：O(1)

