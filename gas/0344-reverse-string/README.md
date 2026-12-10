# 344. Reverse String（GAS 版）

[LeetCode](https://leetcode.com/problems/reverse-string/)

## 思路

双指针从两端向中间交换字符。

## GAS 要点

- movb 读写单字节，incl/decl 双指针。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
