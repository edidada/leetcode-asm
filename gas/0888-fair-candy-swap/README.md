# 888. Fair Candy Swap（GAS 版）

[LeetCode](https://leetcode.com/problems/fair-candy-swap/)

## 思路

两堆总和之差的一半即需要交换的差值，枚举 alice 的每块糖在 bob 中查找。

## GAS 要点

- 总和用 64 位累加，sarq \ 求半差。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n*m)
- 空间：O(1)
