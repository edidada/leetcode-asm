# 728. Self Dividing Numbers（GAS 版）

[LeetCode](https://leetcode.com/problems/self-dividing-numbers/)

## 思路

逐个检查数字的每一位能否整除该数，收集所有自除数。

## GAS 要点

- divl 逐位取余，遇到 0 直接跳过。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O((right-left)*digits)
- 空间：O(n)
