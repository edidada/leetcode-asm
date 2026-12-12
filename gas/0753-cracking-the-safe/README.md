# 753. Cracking the Safe（GAS 版）

[LeetCode](https://leetcode.com/problems/cracking-the-safe/)

## 思路

把 n-1 位数字当结点、n 位窗口当边，题目就是一串 de Bruijn 序列。用迭代版 Hierholzer 求欧拉回路：每个窗口只走一次，回溯时把入口数字记下来，最后反转即得回路的边序列，前面补 n 个 0。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(k^n)
- 空间：O(k^n)

