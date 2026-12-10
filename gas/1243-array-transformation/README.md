# 1243. Array Transformation（GAS 版）

[LeetCode](https://leetcode.com/problems/array-transformation/)

## 思路

每天同时更新：比相邻元素都小的加一、都大的减一，用两个缓冲区交替读写直到稳定。

## GAS 要点

- 两端元素不会变化直接复制；xchgq 交换读写缓冲区指针。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(d*n)
- 空间：O(n)
