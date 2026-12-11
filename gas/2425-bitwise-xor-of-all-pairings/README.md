# 2425. Bitwise XOR of All Pairings（GAS 版）

[LeetCode](https://leetcode.com/problems/bitwise-xor-of-all-pairings/)

## 思路

`nums1[i]` 会与 `nums2` 的每个元素配对，共出现 `nums2Size` 次；`nums2[j]` 同理出现 `nums1Size` 次。异或只关心出现次数的奇偶性，因此根据两个数组长度的奇偶性组合两个数组的整体异或和即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m)
- 空间：O(1)

