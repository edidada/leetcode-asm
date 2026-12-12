# 845. Longest Mountain in Array（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-mountain-in-array/)

## 思路

遍历每个位置，若它严格大于左右邻居就是山顶；再向左右扩展严格递增/递减的坡，取最长山。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²) 最坏
- 空间：O(1)

