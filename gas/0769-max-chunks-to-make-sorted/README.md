# 769. Max Chunks To Make Sorted（GAS 版）

[LeetCode](https://leetcode.com/problems/max-chunks-to-make-sorted/)

## 思路

`arr` 是 `0..n-1` 的排列，所以只需要扫一遍维护前缀最大值：只要当前最大值等于下标 `i`，前 `i+1` 个元素就刚好是 `0..i` 的一个排列，可以切分，计数加一。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

