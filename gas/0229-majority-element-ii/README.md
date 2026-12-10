# 229. Majority Element II（GAS 版）

[LeetCode](https://leetcode.com/problems/majority-element-ii/)

## 思路

双候选投票（超过 n/3 的最多两个）+ 复核计数。

## GAS 要点

- divl 求 n/3 作为票数阈值，结果数组最多两个元素。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
