# 97. Interleaving String（GAS 版）

[LeetCode](https://leetcode.com/problems/interleaving-string/)

## 思路

二维布尔 DP，判断 s3 每个前缀能否由 s1/s2 前缀交替组成。

## GAS 要点

- leaq (%r8,%rax), %rbx 定位第 i 行，负位移读上一行与左一格。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(m*n)
