# 137. Single Number II（GAS 版）

[LeetCode](https://leetcode.com/problems/single-number-ii/)

## 思路

逐位统计 1 的个数后对 3 取模，余 1 的位组成答案。

## GAS 要点

- btl 测试位、btsl 置位；divl 求模。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(32n)
- 空间：O(1)
