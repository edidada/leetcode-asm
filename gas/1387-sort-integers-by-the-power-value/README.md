# 1387. Sort Integers by The Power Value（GAS 版）

[LeetCode](https://leetcode.com/problems/sort-integers-by-the-power-value/)

## 思路

对区间内每个数计算 Collatz 步数，再按（步数，数值）排序返回第 k 小。

## GAS 要点

- 3x+1 用 leal 1(rax,rax,2) 一条指令完成；选择排序只做 k 轮。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)
