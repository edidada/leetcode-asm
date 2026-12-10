# 392. Is Subsequence（GAS 版）

[LeetCode](https://leetcode.com/problems/is-subsequence/)

## 思路

双指针在 t 中按顺序匹配 s 的每个字符。

## GAS 要点

- 内层 scan 循环跳过不匹配字符，匹配后同时前进。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n+m)
- 空间：O(1)
