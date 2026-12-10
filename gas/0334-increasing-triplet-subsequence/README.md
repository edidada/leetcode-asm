# 334. Increasing Triplet Subsequence（GAS 版）

[LeetCode](https://leetcode.com/problems/increasing-triplet-subsequence/)

## 思路

维护两个最小值，出现比两者都大的元素即存在三元组。

## GAS 要点

- 两个哨兵都用 2147483647，比较用有符号 jle。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
