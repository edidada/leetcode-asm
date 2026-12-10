# 482. License Key Formatting（GAS 版）

[LeetCode](https://leetcode.com/problems/license-key-formatting/)

## 思路

先统计字母数字个数得到首组长度，再逐字符大写写入并按组插入连字符。

## GAS 要点

- 首组长度用 divl 求 cnt % k，整除时取 k。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
