# 1460. Make Two Arrays Equal by Reversing Subarrays（GAS 版）

[LeetCode](https://leetcode.com/problems/make-two-arrays-equal-by-reversing-subarrays/)

## 思路

只需两个数组各值的出现次数一致，用 1..1000 的计数数组做差即可判断。

## GAS 要点

- 一个数组加计数、另一个减计数，最后检查计数表是否全零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V)
- 空间：O(V)
