# 1745. Palindrome Partitioning IV（GAS 版）

[LeetCode](https://leetcode.com/problems/palindrome-partitioning-iv/)

## 思路

预处理所有子串是否回文，再枚举两个切分点判断三段是否都为回文。

## GAS 要点

- 二维表按行优先展平成一维下标 i*n+j；回文 DP 从右往左、内层从左往右填表。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n^2)
