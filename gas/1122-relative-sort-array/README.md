# 1122. Relative Sort Array（GAS 版）

[LeetCode](https://leetcode.com/problems/relative-sort-array/)

## 思路

先统计 arr1 各值次数，按 arr2 顺序输出，剩余值按升序输出。

## GAS 要点

- 计数表按值直接下标，输出指针与值指针分离。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n + V)
- 空间：O(V)
