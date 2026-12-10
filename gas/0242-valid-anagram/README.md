# 242. Valid Anagram（GAS 版）

[LeetCode](https://leetcode.com/problems/valid-anagram/)

## 思路

26 字母计数：s 累加、t 抵消，并要求计数全为 0 且长度相同。

## GAS 要点

- infl/decl 直接作用于 (base,index,4) 内存操作数。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
