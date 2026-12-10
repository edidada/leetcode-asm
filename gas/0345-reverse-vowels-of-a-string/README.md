# 345. Reverse Vowels of a String（GAS 版）

[LeetCode](https://leetcode.com/problems/reverse-vowels-of-a-string/)

## 思路

双指针从两端找到元音后交换。

## GAS 要点

- orb \ 统一转小写后用 ASCII 数值比较五个元音。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
