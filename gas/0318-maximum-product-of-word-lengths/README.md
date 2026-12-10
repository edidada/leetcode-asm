# 318. Maximum Product of Word Lengths（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-product-of-word-lengths/)

## 思路

为每个单词建 26 位字母掩码，两两枚举无公共字母的组合取长度积最大。

## GAS 要点

- btsl %edx, %eax 置位；andl 判是否有公共字母。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)
