# 771. Jewels and Stones（GAS 版）

[LeetCode](https://leetcode.com/problems/jewels-and-stones/)

## 思路

对每个石头字符扫描 jewels 判断是否为宝石。

## GAS 要点

- 内层用 rcx 复扫 jewels，命中即计数。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n*m)
- 空间：O(1)
