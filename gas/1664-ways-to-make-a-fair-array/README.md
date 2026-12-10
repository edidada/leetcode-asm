# 1664. Ways to Make a Fair Array（GAS 版）

[LeetCode](https://leetcode.com/problems/ways-to-make-a-fair-array/)

## 思路

删除元素后右侧下标奇偶翻转，用总和与左右前缀和逐位置判断。

## GAS 要点

- 右侧和等于总和减左侧和再减当前元素；比较新偶数位和与新奇数位和。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
