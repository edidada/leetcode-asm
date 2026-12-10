# 2057. Smallest Index With Equal Value（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-index-with-equal-value/)

## 思路

从左往右找第一个满足下标模 10 等于该元素的下标。

## GAS 要点

- 取模用 divl，命中即返回；找不到返回 -1。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
