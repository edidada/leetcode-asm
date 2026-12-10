# 386. Lexicographical Numbers（GAS 版）

[LeetCode](https://leetcode.com/problems/lexicographical-numbers/)

## 思路

前缀树先序遍历：1..9 为根，逐个接上 0..9 的子节点。

## GAS 要点

- 递归辅助例程接收 (k, n, 计数指针)，用 imull \ 拼接子前缀。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
