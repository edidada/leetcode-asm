# 1018. Binary Prefix Divisible By 5（GAS 版）

[LeetCode](https://leetcode.com/problems/binary-prefix-divisible-by-5/)

## 思路

滚动余数 rem = (rem*2 + bit) % 5，余数为 0 即该前缀可被 5 整除。

## GAS 要点

- 余数恒小于 10，用一次 sub 代替取模。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
