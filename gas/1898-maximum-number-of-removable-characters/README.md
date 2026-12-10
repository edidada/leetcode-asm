# 1898. Maximum Number of Removable Characters（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-removable-characters/)

## 思路

二分删除个数，每次把前 m 个待删下标打上时间戳标记，再判断 p 是否仍是 s 的子序列。

## GAS 要点

- 时间戳避免每次清空标记数组；子序列判断遇到被标记位置直接跳过。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n+m) log m)
- 空间：O(n)
