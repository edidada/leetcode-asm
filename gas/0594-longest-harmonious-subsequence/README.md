# 594. Longest Harmonious Subsequence（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-harmonious-subsequence/)

## 思路

升序排序后统计每段相同值长度，相邻两段值差为 1 时长度和即候选答案。

## GAS 要点

- 用 0x7fffffff 作为无前一段时的哨兵值。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)
