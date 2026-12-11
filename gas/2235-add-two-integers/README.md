# 2235. Add Two Integers（GAS 版）

[LeetCode](https://leetcode.com/problems/add-two-integers/)

## 思路

直接把两个参数相加返回。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

