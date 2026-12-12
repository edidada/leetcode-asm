# 3151. Special Array I（GAS 版）

[LeetCode](https://leetcode.com/problems/special-array-i/)

## 思路

遍历相邻元素，比较它们的奇偶性是否不同；只要有一对相同就返回 false。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

