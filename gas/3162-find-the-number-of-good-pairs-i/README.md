# 3162. Find the Number of Good Pairs I（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-number-of-good-pairs-i/)

## 思路

枚举所有下标对 `(i, j)`，用取余判断 `nums1[i]` 是否能被 `nums2[j] * k` 整除，统计满足条件的对数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * m)
- 空间：O(1)

