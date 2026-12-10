# 1946. Largest Number After Mutating Substring（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-number-after-mutating-substring/)

## 思路

从左找到第一个变更后更大的位置作为起点，之后只要不变小就继续替换，一旦变小立即停止。

## GAS 要点

- 原地修改并返回原指针；替换区间必须连续。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
