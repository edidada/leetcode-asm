# 3043. Find the Length of the Longest Common Prefix（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-length-of-the-longest-common-prefix/)

## 思路

把 `arr1` 中每个数字的所有十进制前缀插入哈希集合，然后枚举 `arr2` 中每个数字的所有前缀去集合中查询，记录最长的匹配位数。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n + m) log V)
- 空间：O(n log V)

