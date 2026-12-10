# 1160. Find Words That Can Be Formed by Characters（GAS 版）

[LeetCode](https://leetcode.com/problems/find-words-that-can-be-formed-by-characters/)

## 思路

统计 chars 字母频次，每个单词单独计数，全程不超限则累加长度。

## GAS 要点

- 栈上 64 字节分两块各 26 字节计数表。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(total chars)
- 空间：O(1)
